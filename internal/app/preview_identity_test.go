package app_test

import (
	"encoding/json"
	"net/http"
	"net/url"
	"strconv"
	"strings"
	"testing"
	"time"

	"polder-server/internal/config"
)

func TestRegeneratedPreviewsGetANewPreviewID(t *testing.T) {
	server := startServer(t, config.DriverSQLite, "")
	admin := server.setupAdmin()
	alice := server.createUser(admin, "alice", 0)
	uploadWithPreview(t, alice, "/cat.png", encodedPNG(t, 400, 300))
	first := alice.stat("/cat.png").PreviewID
	if first == "" {
		t.Fatal("a ready preview should have an id")
	}
	previewCacheControl := func(version string) string {
		response := alice.request(http.MethodGet, "/files/preview?path=%2Fcat.png&v="+version, nil, nil)
		readBody(t, response)
		return response.Header.Get("Cache-Control")
	}
	if got := previewCacheControl(first); !strings.Contains(got, "immutable") {
		t.Fatalf("the current preview id should be cached for good, got %q", got)
	}

	admin.mustJSON(http.MethodPost, "/admin/previews/regenerate", nil, http.StatusAccepted, nil)
	entry := alice.stat("/cat.png")
	for deadline := time.Now().Add(10 * time.Second); (entry.PreviewState != "ready" || entry.PreviewID == first) && time.Now().Before(deadline); entry = alice.stat("/cat.png") {
		time.Sleep(20 * time.Millisecond)
	}
	if entry.PreviewState != "ready" || entry.PreviewID == first || entry.PreviewID == "" {
		t.Fatalf("after regenerating, the preview is %s with id %q (was %q)", entry.PreviewState, entry.PreviewID, first)
	}
	if got := previewCacheControl(first); strings.Contains(got, "immutable") {
		t.Fatalf("an outdated preview id must not be cached for good, got %q", got)
	}
}

func TestImagesInsideALinkCanBeStatted(t *testing.T) {
	server := startServer(t, config.DriverSQLite, "")
	alice := server.createUser(server.setupAdmin(), "alice", 0)
	alice.put("/Notes/Gyoza.md", 0, []byte(gyozaNote), http.StatusOK, nil)
	alice.put("/Notes/attachments/gyoza.jpg", 0, []byte("gyoza"), http.StatusOK, nil)
	visitor := server.anonymous()
	stat := func(code, token, path string) (int, fileEntry, string) {
		response := visitor.request(http.MethodGet, "/public/links/"+code+"/stat?path="+url.QueryEscape(path), nil, visitor.withShareToken(token))
		body := readBody(t, response)
		var entry fileEntry
		if response.StatusCode == http.StatusOK {
			if err := json.Unmarshal(body, &entry); err != nil {
				t.Fatal(err)
			}
		}
		return response.StatusCode, entry, string(body)
	}
	want := alice.stat("/Notes/attachments/gyoza.jpg").Hash

	folder := alice.createLink(alice.stat("/Notes").ID, nil)
	folderToken := visitor.unlock(folder.Code, "", http.StatusOK).Token
	if status, entry, _ := stat(folder.Code, folderToken, "/attachments/gyoza.jpg"); status != http.StatusOK || entry.Hash != want || entry.Path != "/attachments/gyoza.jpg" {
		t.Fatalf("stat inside a folder link = %d %+v", status, entry)
	}

	note := alice.createLink(alice.stat("/Notes/Gyoza.md").ID, nil)
	noteToken := visitor.unlock(note.Code, "", http.StatusOK).Token
	readBody(t, visitor.request(http.MethodGet, "/public/links/"+note.Code+"/content?path=%2F", nil, visitor.withShareToken(noteToken)))
	status, entry, body := stat(note.Code, noteToken, "/embedded/1/gyoza.jpg")
	if status != http.StatusOK || entry.Hash != want || entry.Path != "/embedded/1/gyoza.jpg" {
		t.Fatalf("stat of an embedded image = %d %+v", status, entry)
	}
	if strings.Contains(body, "attachments") || strings.Contains(body, "/Notes") {
		t.Fatalf("stat of an embedded image shows the owner's path: %s", body)
	}
	if status, _, _ := stat(note.Code, noteToken, "/embedded/1/other.jpg"); status != http.StatusNotFound {
		t.Fatalf("stat of a name the note does not embed = %d", status)
	}
}

func TestOlderVersionsKeepTheirPreviewID(t *testing.T) {
	server := startServer(t, config.DriverSQLite, "")
	alice := server.createUser(server.setupAdmin(), "alice", 0)
	uploadWithPreview(t, alice, "/cat.png", encodedPNG(t, 400, 300))
	original := alice.stat("/cat.png")
	first := original.PreviewID
	alice.put("/cat.png", original.Rev, encodedPNG(t, 300, 400), http.StatusOK, nil)

	listing := alice.versions("/cat.png")
	for deadline := time.Now().Add(10 * time.Second); len(listing.Versions) == 0 && time.Now().Before(deadline); listing = alice.versions("/cat.png") {
		time.Sleep(20 * time.Millisecond)
	}
	if len(listing.Versions) != 1 {
		t.Fatalf("expected one older version, got %+v", listing.Versions)
	}
	version := listing.Versions[0]
	if !version.HasPreview || version.PreviewID != first {
		t.Fatalf("the older version shows preview %v with id %q, want %q", version.HasPreview, version.PreviewID, first)
	}
	response := alice.request(http.MethodGet, "/files/versions/"+strconv.FormatInt(version.ID, 10)+"/preview?v="+first, nil, nil)
	readBody(t, response)
	if response.StatusCode != http.StatusOK || !strings.Contains(response.Header.Get("Cache-Control"), "immutable") {
		t.Fatalf("version preview = %d %q", response.StatusCode, response.Header.Get("Cache-Control"))
	}
}
