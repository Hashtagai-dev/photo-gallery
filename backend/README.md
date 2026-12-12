# backend/

**Read when:** building the API, the worker or the ML service.

```
apps/api/src/modules/
├── assets/        upload (bulk check, chunks), info, download, bulk update, trash, edits
├── timeline/      buckets, bucket contents
├── albums/  shared-links/  partners/
├── people/        people, faces, merge
├── search/        smart (calls ML for the text embedding), metadata
├── map/  memories/
└── jobs/          admin: queues, counts, run missing/all
apps/worker/src/jobs/
├── metadata/      exiftool + ffprobe → asset_exif, taken_at (examples/taken-at.ts), live photo linking
├── thumbnails/    sharp: preview + thumb + thumbhash; video frame
├── transcode/     ffmpeg (policy: only if not streamable; target codec)
├── clip/  faces/  cluster/
├── duplicates/    same checksum across owners is fine; near-duplicates by CLIP distance < 0.02
└── memories/  trash/  storage-template/
apps/ml/           FastAPI + ONNX models
```

## Examples (the hard parts; type-checked and tested)

| File | Shows |
|---|---|
| `modules/assets/examples/upload-plan.ts` | Checksum dedupe before upload; resumable chunks |
| `modules/metadata/examples/taken-at.ts` | The capture time from EXIF + offset, GPS time, video, file date |
| `../frontend/examples/justified-layout.ts` | The grid layout and section height estimates |
| `../data/schema.sql` | `can_view_asset`, `timeline_buckets`, pgvector indexes |
