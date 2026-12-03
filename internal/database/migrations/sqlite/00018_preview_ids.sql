-- +goose Up
CREATE TABLE previews (
    hash TEXT PRIMARY KEY,
    preview_id TEXT NOT NULL
);
INSERT INTO previews (hash, preview_id)
SELECT hash, lower(hex(randomblob(16))) FROM (
    SELECT hash FROM files WHERE preview_state = 'ready' AND hash <> ''
    UNION
    SELECT hash FROM trash WHERE preview_state = 'ready' AND hash <> ''
    UNION
    SELECT hash FROM file_versions WHERE hash <> ''
);

-- +goose Down
DROP TABLE previews;
