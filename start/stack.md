# Stack: what can be used, and when

## Default: Angular + NestJS + PostgreSQL/pgvector + Python ML

| Part | Choice | Notes |
|---|---|---|
| Web | **Angular 20+**: standalone, zoneless, signals | Virtual scrolling with the justified layout |
| Mobile | **Flutter** (Immich's choice) or React Native | Background tasks: WorkManager (Android), BGTaskScheduler + PhotoKit (iOS) |
| API + worker | **NestJS** + **BullMQ** (Redis) or pg-boss | Many job types with concurrency per type |
| Metadata | **exiftool** (`exiftool-vendored`), **ffprobe** | Reads everything, including HEIC, RAW, videos |
| Images | **libvips** (`sharp`) | HEIC/RAW via libheif/libraw; thumbnails as WebP; **blurhash** placeholders |
| Video | **FFmpeg** (hardware acceleration: VAAPI, NVENC, QSV) | |
| ML | **Python FastAPI** with ONNX Runtime: CLIP (e.g. ViT-B-32 / multilingual), InsightFace (buffalo_l) | Runs on CPU; GPU optional |
| Vectors | **pgvector** (HNSW) | Search and face clustering |
| DB | **PostgreSQL 16** | |
| Storage | Local disk (with a storage template) or S3-compatible | |
| Reverse geocoding | **GeoNames** cities dataset loaded into Postgres (offline) | No external calls with users' coordinates |

## Track B: SvelteKit

What Immich's web uses. Same API.

## Not recommended

| Option | Why |
|---|---|
| Re-encoding originals to save space | Destroys quality and metadata |
| Third-party vision APIs | Sends private photos to others |
| Loading the full timeline JSON at once | Megabytes for large libraries |
| `<img>` of the original in the grid | Huge downloads; use thumbnails |
