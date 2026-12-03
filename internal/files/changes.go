package files

import (
	"context"
	"database/sql"
	"time"
)

const MaxChangePageSize = 5000

type Change struct {
	Seq      int64      `json:"seq"`
	Type     ChangeType `json:"type"`
	Path     string     `json:"path"`
	FromPath string     `json:"fromPath,omitempty"`
	FileID   int64      `json:"fileId,omitempty" doc:"For a delete, the id the file or directory had; 0 when it was not known"`
	Entry    *Entry     `json:"entry" required:"false" doc:"The entry after the change; null for a delete, or when a later change superseded it"`
}

type ChangePage struct {
	Changes []Change `json:"changes"`
	Cursor  int64    `json:"cursor"`
	HasMore bool     `json:"hasMore"`
}

// Upserts are only reported while they are the entry's latest revision. Deletes and moves are always
// reported, because a client needs them to know a path went away even when a later change superseded them.
const changeFeedQuery = `SELECT c.id, c.change_type, c.path, c.from_path, c.file_id, ` + entryColumns + `
	FROM changes c
	LEFT JOIN files f ON f.user_id = c.user_id AND f.path_key = c.path_key AND f.rev = c.id
	WHERE c.user_id = $1 AND c.id > $2
	ORDER BY c.id
	LIMIT $3`

func (s *Service) Changes(ctx context.Context, userID, cursor int64, limit int) (ChangePage, error) {
	if cursor < 0 {
		var latest sql.NullInt64
		err := s.db.QueryRowContext(ctx, `SELECT MAX(id) FROM changes WHERE user_id = $1`, userID).Scan(&latest)
		return ChangePage{Changes: []Change{}, Cursor: latest.Int64}, err
	}
	limit = min(max(limit, 1), MaxChangePageSize)
	rows, err := s.db.QueryContext(ctx, changeFeedQuery, userID, cursor, limit+1)
	if err != nil {
		return ChangePage{}, err
	}
	defer rows.Close()

	page := ChangePage{Changes: []Change{}, Cursor: cursor}
	scanned := 0
	for rows.Next() {
		scanned++
		if scanned > limit {
			page.HasMore = true
			break
		}
		change, current, err := scanChangeRow(rows)
		if err != nil {
			return ChangePage{}, err
		}
		page.Cursor = change.Seq
		if current {
			page.Changes = append(page.Changes, change)
		}
	}
	return page, rows.Err()
}

func scanChangeRow(rows *sql.Rows) (Change, bool, error) {
	var change Change
	var fileID, id, userID, size, mtimeNanos, rev sql.NullInt64
	var fromPath, filePath, name, hash, mime, metaJSON, previewState, textState, previewID sql.NullString
	var isDir sql.NullBool
	err := rows.Scan(&change.Seq, &change.Type, &change.Path, &fromPath, &fileID,
		&id, &userID, &filePath, &name, &isDir, &size, &mtimeNanos, &hash, &rev, &mime, &metaJSON, &previewState, &textState, &previewID)
	if err != nil {
		return Change{}, false, err
	}
	change.FromPath = fromPath.String
	if change.Type == changeDelete {
		change.FileID = fileID.Int64
		return change, true, nil
	}
	if !id.Valid {
		return change, change.Type == changeMove, nil
	}
	entry := Entry{
		ID: id.Int64, UserID: userID.Int64, Path: filePath.String, Name: name.String, IsDir: isDir.Bool,
		Size: size.Int64, Mtime: time.Unix(0, mtimeNanos.Int64).UTC(), Hash: hash.String, Rev: rev.Int64,
		Mime: mime.String, PreviewState: PreviewState(previewState.String), TextState: TextState(textState.String), Meta: decodeMeta(metaJSON.String),
		PreviewID: previewID.String,
	}
	change.Entry = &entry
	return change, true, nil
}
