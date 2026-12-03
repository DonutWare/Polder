package files

import (
	"context"
	"database/sql"
	"errors"
	"fmt"
	"io/fs"
	"os"
	"path"
	"strconv"
	"strings"
	"sync"
	"time"
	"unicode/utf8"

	"polder-server/internal/apperr"
	"polder-server/internal/storage"
	"polder-server/internal/users"
)

const (
	BaseRevMustNotExist int64 = 0
	BaseRevAny          int64 = -1
)

type ContentChangedFunc func(userID int64, cleanPath string)

type Service struct {
	db             *sql.DB
	disk           *storage.Disk
	locks          userLocks
	paths          pathLocks
	scanLocks      userLocks
	trashInFlight  sync.Map
	trashWarned    sync.Map
	indexing       sync.Map
	contentChanged []ContentChangedFunc
	contentRemoved []func()
	observers      []MutationFunc

	versioningEnabled VersioningPolicy
	trashEnabled      TrashPolicy
	versionsChanged   []func()
	rescanned         []func()
}

func NewService(db *sql.DB, disk *storage.Disk) *Service {
	return &Service{db: db, disk: disk}
}

func (s *Service) OnContentChanged(callback ContentChangedFunc) {
	s.contentChanged = append(s.contentChanged, callback)
}

func (s *Service) OnRescanned(callback func()) {
	s.rescanned = append(s.rescanned, callback)
}

func (s *Service) OnContentRemoved(callback func()) {
	s.contentRemoved = append(s.contentRemoved, callback)
}

func (s *Service) onContentChanged(userID int64, cleanPath string) {
	for _, callback := range s.contentChanged {
		callback(userID, cleanPath)
	}
}

func (s *Service) onContentRemoved() {
	for _, callback := range s.contentRemoved {
		callback()
	}
}

func (s *Service) HashesInUse(ctx context.Context) (map[string]bool, error) {
	rows, err := s.db.QueryContext(ctx, `SELECT hash FROM files WHERE hash <> '' UNION SELECT hash FROM trash WHERE hash <> '' UNION SELECT hash FROM file_versions`)
	if err != nil {
		return nil, err
	}
	defer rows.Close()
	inUse := map[string]bool{}
	for rows.Next() {
		var hash string
		if err := rows.Scan(&hash); err != nil {
			return nil, err
		}
		inUse[hash] = true
	}
	return inUse, rows.Err()
}

func (s *Service) RemoveUnusedPreviewIDs(ctx context.Context) error {
	_, err := s.db.ExecContext(ctx, `DELETE FROM previews WHERE hash NOT IN
		(SELECT hash FROM files UNION SELECT hash FROM trash UNION SELECT hash FROM file_versions)`)
	return err
}

func (s *Service) Disk() *storage.Disk { return s.disk }

func (s *Service) inTransaction(ctx context.Context, work func(tx *sql.Tx) error) error {
	tx, err := s.db.BeginTx(ctx, nil)
	if err != nil {
		return err
	}
	if err := work(tx); err != nil {
		_ = tx.Rollback()
		return err
	}
	return tx.Commit()
}

func (s *Service) Stat(ctx context.Context, owner users.User, rawPath string) (Entry, error) {
	cleanPath, err := storage.CleanPath(rawPath)
	if err != nil {
		return Entry{}, err
	}
	if cleanPath == storage.RootPath {
		return newDirectoryEntry(owner.ID, storage.RootPath, time.Time{}), nil
	}
	return s.existingEntry(ctx, s.db, owner.ID, cleanPath)
}

func (s *Service) existingEntry(ctx context.Context, q querier, userID int64, cleanPath string) (Entry, error) {
	entry, found, err := findEntry(ctx, q, userID, cleanPath)
	if err != nil {
		return Entry{}, err
	}
	if !found {
		return Entry{}, apperr.NotFound("%s does not exist", cleanPath)
	}
	return entry, nil
}

func (s *Service) StatWithSize(ctx context.Context, owner users.User, rawPath string) (Entry, error) {
	entry, err := s.Stat(ctx, owner, rawPath)
	if err != nil || !entry.IsDir {
		return entry, err
	}
	prefix := descendantPrefix(entry.Path)
	err = s.db.QueryRowContext(ctx,
		`SELECT COALESCE(SUM(size), 0) FROM files WHERE user_id = $1 AND is_dir = FALSE AND SUBSTR(path, 1, $2) = $3`,
		owner.ID, utf8.RuneCountInString(prefix), prefix).Scan(&entry.Size)
	return entry, err
}

func (s *Service) List(ctx context.Context, owner users.User, rawPath string) (string, []Entry, error) {
	directory, err := s.Stat(ctx, owner, rawPath)
	if err != nil {
		return "", nil, err
	}
	if !directory.IsDir {
		return "", nil, apperr.Invalid("%s is not a directory", directory.Path)
	}
	entries, err := listChildren(ctx, s.db, owner.ID, directory.Path)
	return directory.Path, entries, err
}

func (s *Service) DescendantTextPaths(ctx context.Context, owner users.User, folder string) ([]string, error) {
	prefix := folder + "/"
	if folder == storage.RootPath {
		prefix = storage.RootPath
	}
	rows, err := s.db.QueryContext(ctx,
		`SELECT path, mime FROM files WHERE user_id = $1 AND is_dir = FALSE AND SUBSTR(path, 1, $2) = $3`,
		owner.ID, utf8.RuneCountInString(prefix), prefix)
	if err != nil {
		return nil, err
	}
	defer rows.Close()
	var paths []string
	for rows.Next() {
		var filePath, mimeType string
		if err := rows.Scan(&filePath, &mimeType); err != nil {
			return nil, err
		}
		if IsText(filePath, mimeType) {
			paths = append(paths, filePath)
		}
	}
	return paths, rows.Err()
}

func (s *Service) Open(ctx context.Context, owner users.User, rawPath string) (*os.File, Entry, error) {
	entry, err := s.Stat(ctx, owner, rawPath)
	if err != nil {
		return nil, Entry{}, err
	}
	if entry.IsDir {
		return nil, Entry{}, apperr.Invalid("%s is a directory", entry.Path)
	}
	absolute, err := s.disk.Resolve(owner.Username, entry.Path)
	if err != nil {
		return nil, Entry{}, err
	}
	file, err := os.Open(absolute)
	if errors.Is(err, fs.ErrNotExist) {
		return nil, Entry{}, apperr.NotFound("%s does not exist", entry.Path)
	}
	return file, entry, err
}

func (s *Service) Mkdir(ctx context.Context, owner users.User, rawPath string) (Entry, error) {
	cleanPath, err := nonRootPath(rawPath)
	if err != nil {
		return Entry{}, err
	}
	unlockPath := s.paths.lock(owner.ID, cleanPath)
	defer unlockPath()
	unlock := s.locks.lock(owner.ID)
	defer unlock()

	var created Entry
	err = s.inTransaction(ctx, func(tx *sql.Tx) error {
		if err := s.requireAbsent(ctx, tx, owner.ID, cleanPath); err != nil {
			return err
		}
		if err := s.ensureParentDirectories(ctx, tx, owner, cleanPath); err != nil {
			return err
		}
		absolute, err := s.disk.Resolve(owner.Username, cleanPath)
		if err != nil {
			return err
		}
		if err := storage.MakeDirs(absolute); err != nil {
			return fmt.Errorf("create directory: %w", err)
		}
		created, err = saveEntry(ctx, tx, newDirectoryEntry(owner.ID, cleanPath, modificationTime(absolute)))
		return err
	})
	if err == nil {
		s.notify(ctx, Mutation{Owner: owner, Kind: MutationMkdir, Path: created.Path, IsDir: true})
	}
	return created, err
}

func (s *Service) requireAbsent(ctx context.Context, q querier, userID int64, cleanPath string) error {
	existing, found, err := findEntry(ctx, q, userID, cleanPath)
	if err != nil {
		return err
	}
	if found {
		alreadyExists := apperr.AlreadyExists("%s already exists", cleanPath)
		alreadyExists.Current = existing
		return alreadyExists
	}
	return nil
}

func (s *Service) ensureParentDirectories(ctx context.Context, q querier, owner users.User, cleanPath string) error {
	for _, ancestor := range storage.Ancestors(cleanPath) {
		existing, found, err := findEntry(ctx, q, owner.ID, ancestor)
		if err != nil {
			return err
		}
		if found && !existing.IsDir {
			return apperr.Invalid("%s is a file, not a directory", ancestor)
		}
		if found {
			continue
		}
		absolute, err := s.disk.Resolve(owner.Username, ancestor)
		if err != nil {
			return err
		}
		if err := storage.MakeDirs(absolute); err != nil {
			return fmt.Errorf("create directory: %w", err)
		}
		if _, err := saveEntry(ctx, q, newDirectoryEntry(owner.ID, ancestor, modificationTime(absolute))); err != nil {
			return err
		}
	}
	return nil
}

func (s *Service) Delete(ctx context.Context, owner users.User, rawPath string, baseRev int64) error {
	cleanPath, err := nonRootPath(rawPath)
	if err != nil {
		return err
	}
	unlockPath := s.paths.lock(owner.ID, cleanPath)
	defer unlockPath()

	plan, err := s.planDelete(ctx, owner, cleanPath, baseRev)
	if err != nil {
		return err
	}
	ctx = context.WithoutCancel(ctx)
	trashID, err := s.trash(ctx, owner, plan)
	if err != nil {
		return err
	}
	unlockPath()
	var removed []int64
	if trashID != 0 && !s.keepsTrash(ctx, owner) {
		if removed, err = s.purgeTrashItem(ctx, owner, trashID); err != nil {
			return err
		}
	}
	s.onContentRemoved()
	s.notify(ctx, Mutation{Owner: owner, Kind: MutationDelete, Path: plan.entry.Path, IsDir: plan.entry.IsDir, Size: plan.entry.Size, RemovedFileIDs: removed})
	return nil
}

func (s *Service) planDelete(ctx context.Context, owner users.User, cleanPath string, baseRev int64) (trashPlan, error) {
	unlock := s.locks.lock(owner.ID)
	defer unlock()
	current, err := s.existingEntry(ctx, s.db, owner.ID, cleanPath)
	if err != nil {
		return trashPlan{}, err
	}
	if baseRev > 0 && current.Rev != baseRev {
		return trashPlan{}, apperr.Conflict(current, "%s was changed after you last loaded it", cleanPath)
	}
	return s.planTrash(ctx, s.db, owner, current)
}

func (s *Service) trash(ctx context.Context, owner users.User, plan trashPlan) (int64, error) {
	s.claimTrash(plan.storageID)
	defer s.releaseTrash(plan.storageID)
	onDisk, err := s.moveIntoTrash(owner, plan)
	if err != nil {
		return 0, err
	}
	unlock := s.locks.lock(owner.ID)
	defer unlock()
	var trashID int64
	err = s.inTransaction(ctx, func(tx *sql.Tx) error {
		if !onDisk {
			return s.removeTree(ctx, tx, owner, plan.entry.Path)
		}
		var err error
		trashID, err = s.recordTrash(ctx, tx, owner, plan)
		return err
	})
	if err != nil && onDisk {
		s.undoTrash(owner, plan)
	}
	return trashID, err
}

func (s *Service) Move(ctx context.Context, owner users.User, rawFrom, rawTo string, baseRev int64) (Entry, error) {
	from, err := nonRootPath(rawFrom)
	if err != nil {
		return Entry{}, err
	}
	to, err := nonRootPath(rawTo)
	if err != nil {
		return Entry{}, err
	}
	if storage.IsSameOrDescendant(to, from) {
		return Entry{}, apperr.Invalid("cannot move %s into itself", from)
	}
	unlockPaths := s.paths.lock(owner.ID, from, to)
	defer unlockPaths()

	if err := s.prepareMove(ctx, owner, from, to, baseRev); err != nil {
		return Entry{}, err
	}
	ctx = context.WithoutCancel(ctx)
	if err := s.renameOnDisk(owner, from, to); err != nil {
		return Entry{}, err
	}
	moved, err := s.indexMove(ctx, owner, from, to)
	if err != nil {
		if undoErr := s.renameOnDisk(owner, to, from); undoErr != nil {
			logger.Error("move back after failing to index the move", "user", owner.Username, "from", from, "to", to, "error", undoErr)
		}
		return Entry{}, err
	}
	unlockPaths()
	if !moved.IsDir {
		s.onContentChanged(owner.ID, moved.Path)
	}
	s.notify(ctx, Mutation{Owner: owner, Kind: MutationMove, Path: moved.Path, FromPath: from, IsDir: moved.IsDir, Size: moved.Size})
	return moved, nil
}

func (s *Service) prepareMove(ctx context.Context, owner users.User, from, to string, baseRev int64) error {
	unlock := s.locks.lock(owner.ID)
	defer unlock()
	return s.inTransaction(ctx, func(tx *sql.Tx) error {
		source, err := s.existingEntry(ctx, tx, owner.ID, from)
		if err != nil {
			return err
		}
		if baseRev > 0 && source.Rev != baseRev {
			return apperr.Conflict(source, "%s was changed after you last loaded it", from)
		}
		if err := s.requireAbsent(ctx, tx, owner.ID, to); err != nil {
			return err
		}
		return s.ensureParentDirectories(ctx, tx, owner, to)
	})
}

func (s *Service) indexMove(ctx context.Context, owner users.User, from, to string) (Entry, error) {
	unlock := s.locks.lock(owner.ID)
	defer unlock()
	var moved Entry
	err := s.inTransaction(ctx, func(tx *sql.Tx) error {
		var err error
		if moved, err = reindexMovedTree(ctx, tx, owner.ID, from, to); err != nil {
			return err
		}
		return s.relocateHistoriesOfTree(ctx, tx, owner, to)
	})
	return moved, err
}

func (s *Service) Copy(ctx context.Context, owner users.User, rawFrom, rawTo string) (Entry, error) {
	from, err := nonRootPath(rawFrom)
	if err != nil {
		return Entry{}, err
	}
	to, err := nonRootPath(rawTo)
	if err != nil {
		return Entry{}, err
	}
	if storage.IsSameOrDescendant(to, from) {
		return Entry{}, apperr.Invalid("cannot copy %s into itself", from)
	}
	if _, err := s.existingEntry(ctx, s.db, owner.ID, from); err != nil {
		return Entry{}, err
	}
	// Parents sort before their children, so every folder exists before what goes in it.
	tree, err := listTree(ctx, s.db, owner.ID, from)
	if err != nil {
		return Entry{}, err
	}
	var copied Entry
	for _, entry := range tree {
		target := to + strings.TrimPrefix(entry.Path, from)
		var created Entry
		if entry.IsDir {
			created, err = s.Mkdir(ctx, owner, target)
		} else {
			created, err = s.copyFile(ctx, owner, entry, target)
		}
		if err != nil {
			return copied, err
		}
		if target == to {
			copied = created
		}
	}
	return copied, nil
}

func (s *Service) copyFile(ctx context.Context, owner users.User, source Entry, target string) (Entry, error) {
	file, _, err := s.Open(ctx, owner, source.Path)
	if err != nil {
		return Entry{}, err
	}
	defer file.Close()
	return s.Write(ctx, owner, WriteRequest{
		Path:         target,
		BaseRev:      BaseRevMustNotExist,
		Mtime:        source.Mtime,
		ExpectedHash: source.Hash,
		Content:      file,
	})
}

func (s *Service) renameOnDisk(owner users.User, from, to string) error {
	absoluteFrom, err := s.disk.Resolve(owner.Username, from)
	if err != nil {
		return err
	}
	absoluteTo, err := s.disk.Resolve(owner.Username, to)
	if err != nil {
		return err
	}
	if err := keepLeftovers(storage.Move(absoluteFrom, absoluteTo), owner, from); err != nil {
		return fmt.Errorf("rename: %w", err)
	}
	return nil
}

func keepLeftovers(err error, owner users.User, cleanPath string) error {
	if !errors.Is(err, storage.ErrSourceLeftBehind) {
		return err
	}
	logger.Warn("moved across drives, but part of the old copy could not be removed", "user", owner.Username, "path", cleanPath, "error", err)
	return nil
}

func reindexMovedTree(ctx context.Context, q querier, userID int64, from, to string) (Entry, error) {
	tree, err := listTree(ctx, q, userID, from)
	if err != nil {
		return Entry{}, err
	}
	var movedRoot Entry
	for _, entry := range tree {
		saved, err := relocateEntry(ctx, q, entry, to+strings.TrimPrefix(entry.Path, from))
		if err != nil {
			return Entry{}, err
		}
		if saved.Path == to {
			movedRoot = saved
		}
	}
	return movedRoot, nil
}

func (s *Service) UpdateDerivedFields(ctx context.Context, userID int64, cleanPath, hash string, meta map[string]any, state PreviewState) error {
	return updateDerivedFields(ctx, s.db, userID, cleanPath, hash, meta, state)
}

func (s *Service) EntriesAwaitingPreview(ctx context.Context, limit int) ([]Entry, error) {
	return entriesWithPreviewState(ctx, s.db, PreviewPending, limit)
}

func (s *Service) MimesWithoutPreview(ctx context.Context) ([]string, error) {
	return mimesWithoutPreview(ctx, s.db)
}

func (s *Service) RequestPreviews(ctx context.Context, mimeType string) (int64, error) {
	return requestPreviews(ctx, s.db, mimeType)
}

func (s *Service) RequestAllPreviews(ctx context.Context) (int64, error) {
	return requestAllPreviews(ctx, s.db)
}

func (s *Service) UpdateTextState(ctx context.Context, userID int64, cleanPath, hash string, state TextState) error {
	return updateTextState(ctx, s.db, userID, cleanPath, hash, state)
}

func (s *Service) EntriesAwaitingText(ctx context.Context, limit int, excludedMimePatterns ...string) ([]Entry, error) {
	return entriesWithTextState(ctx, s.db, TextPending, limit, excludedMimePatterns)
}

func (s *Service) CountAwaitingText(ctx context.Context) (int, error) {
	var count int
	err := s.db.QueryRowContext(ctx, `SELECT COUNT(*) FROM files WHERE text_state = $1`, TextPending).Scan(&count)
	return count, err
}

func (s *Service) RequeueText(ctx context.Context, mimePatterns ...string) error {
	query := `UPDATE files SET text_state = $1 WHERE is_dir = FALSE AND text_state <> $1`
	args := []any{TextPending}
	if len(mimePatterns) > 0 {
		matches := make([]string, 0, len(mimePatterns))
		for _, pattern := range mimePatterns {
			args = append(args, pattern)
			matches = append(matches, `mime LIKE $`+strconv.Itoa(len(args)))
		}
		query += ` AND (` + strings.Join(matches, ` OR `) + `)`
	}
	_, err := s.db.ExecContext(ctx, query, args...)
	return err
}

func (s *Service) AllEntries(ctx context.Context, userID int64) ([]Entry, error) {
	return listAll(ctx, s.db, userID)
}

func (s *Service) EntriesByID(ctx context.Context, userID int64, ids []int64) (map[int64]Entry, error) {
	return entriesByID(ctx, s.db, userID, ids)
}

func (s *Service) EntryByID(ctx context.Context, userID, id int64) (Entry, error) {
	found, err := entriesByID(ctx, s.db, userID, []int64{id})
	if err != nil {
		return Entry{}, err
	}
	entry, ok := found[id]
	if !ok {
		return Entry{}, apperr.NotFound("no file with id %d", id)
	}
	return entry, nil
}

func (s *Service) LatestChangeSeq(ctx context.Context, userID int64) (int64, error) {
	var seq int64
	err := s.db.QueryRowContext(ctx, `SELECT COALESCE(MAX(id), 0) FROM changes WHERE user_id = $1`, userID).Scan(&seq)
	return seq, err
}

func nonRootPath(rawPath string) (string, error) {
	cleanPath, err := storage.CleanPath(rawPath)
	if err != nil {
		return "", err
	}
	if cleanPath == storage.RootPath {
		return "", apperr.Invalid("this operation is not allowed on the root directory")
	}
	return cleanPath, nil
}

func modificationTime(absolutePath string) time.Time {
	info, err := os.Stat(absolutePath)
	if err != nil {
		return time.Now().UTC()
	}
	return info.ModTime().UTC()
}

func isInternalName(name string) bool {
	base := path.Base(name)
	return storage.IsReservedName(base) || storage.IsSystemFile(base)
}
