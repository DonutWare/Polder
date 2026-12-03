-- +goose Up
CREATE TABLE previews (
    hash TEXT PRIMARY KEY,
    preview_id TEXT NOT NULL
);
INSERT INTO previews (hash, preview_id)
SELECT hash, md5(random()::text || hash) FROM (
    SELECT hash FROM files WHERE preview_state = 'ready' AND hash <> ''
    UNION
    SELECT hash FROM trash WHERE preview_state = 'ready' AND hash <> ''
    UNION
    SELECT hash FROM file_versions WHERE hash <> ''
) ready;

-- +goose Down
DROP TABLE previews;
