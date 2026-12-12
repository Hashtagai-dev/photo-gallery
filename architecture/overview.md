# Overview

```
 phone/web ──► upload (checksum check → chunks) ──► originals storage ──► asset row
                                                                         │ jobs:
     metadata.extract ──► thumbnails ──► video.transcode ──► ml.clip ──► ml.faces ──► faces.cluster
     (taken-at, GPS,       (preview,       (streamable)        (vector)    (boxes +       (people)
      camera, size)         thumb, blurhash)                                vectors)
                                                                         ▼
 web/mobile: timeline buckets ─► assets per bucket ─► justified grid ─► viewer · search · map · albums
```

## Concepts

| Concept | Meaning |
|---|---|
| **Asset** | A photo or video: original file, checksum, type, `taken_at` (UTC + local + offset), size, owner, flags (favourite, archived, trashed) |
| **Derived files** | Preview (1440 px), thumbnail (250 px), blurhash, transcoded video — regenerable |
| **EXIF** | Camera, lens, exposure, GPS, orientation, dimensions, description |
| **Album** | A named set of assets; owner + shared users (viewer/editor) |
| **Shared link** | A token for an album or a selection; options: allow download, show metadata, expiry, password |
| **Person** | A group of faces; name, cover face, hidden |
| **Face** | A box on an asset + an embedding; assigned to a person or unassigned |
| **Stack** | Assets grouped as one (RAW + JPEG, bursts) |
| **Live photo** | A photo linked to its short video |

## Processing

- **Each job:**
  - is idempotent;
  - records its completion on the asset (`asset_job_status`), so "re-run missing" is cheap.
- **Admin page:** per job type, counts (active, waiting, failed), "run for missing", "run for
  all", concurrency.
