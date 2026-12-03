package app_test

import (
	"net/http"
	"net/url"
	"strings"
	"testing"

	"polder-server/internal/config"
)

func TestContentAndPreviewsAskedForByVersionAreCachedForGood(t *testing.T) {
	server := startServer(t, config.DriverSQLite, "")
	alice := server.createUser(server.setupAdmin(), "alice", 0)
	hash := uploadWithPreview(t, alice, "/cat.png", encodedPNG(t, 400, 300))
	previewID := alice.stat("/cat.png").PreviewID

	cacheControl := func(path string) string {
		t.Helper()
		response := alice.request(http.MethodGet, path, nil, nil)
		readBody(t, response)
		if response.StatusCode != http.StatusOK {
			t.Fatalf("GET %s = %d", path, response.StatusCode)
		}
		return response.Header.Get("Cache-Control")
	}
	content := "/files/content?purpose=view&path=" + url.QueryEscape("/cat.png")
	preview := "/files/preview?path=" + url.QueryEscape("/cat.png")

	for path, want := range map[string]string{
		content:                     "no-cache",
		content + "&v=" + hash:      "immutable",
		content + "&v=outdated":     "no-cache",
		preview:                     "max-age=86400",
		preview + "&v=" + previewID: "immutable",
		preview + "&v=" + hash:      "max-age=86400",
		preview + "&v=outdated":     "max-age=86400",
	} {
		if got := cacheControl(path); !strings.Contains(got, want) {
			t.Errorf("GET %s: Cache-Control %q, want %q", path, got, want)
		}
	}
}
