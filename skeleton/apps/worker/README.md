# apps/worker

The background job process (pg-boss by default). Same modules as the API, separate entrypoint.

**Jobs** (`src/jobs/`):
- `metadata.extract (exiftool / ffprobe)`
- `thumbnails.generate (preview 1440 px + thumb 250 px, WebP; blurhash)`
- `video.transcode (H.264/H.265 for streaming)`
- `ml.clip (embedding)`
- `ml.faces (detect + embed)`
- `faces.cluster (group into people)`
- `duplicates.detect`
- `memories.build (daily)`
- `trash.empty (after 30 days)`
- `storage.template (move files by date/album)`

**Rules** (`guides/async-work.md`):
- Jobs are idempotent and receive ids, not whole objects.
- Retries with backoff, then a dead-letter state.
- No personal data in payloads or logs.
