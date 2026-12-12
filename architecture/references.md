# References

What was studied to write this Blueprint, and what was taken. No code was copied.

| Source | Taken |
|---|---|
| [immich-app/immich](https://github.com/immich-app/immich) | Checksum-based backup dedupe, timeline buckets + justified layout with estimated section heights, job queues per processing step, ML microservice (CLIP + InsightFace) with pgvector, storage templates, partner sharing, shared links with metadata stripping, trash, stacks, live photos |
| [PhotoPrism](https://github.com/photoprism/photoprism) | Time zone estimation from GPS, places from offline data, sidecar files |
| [LibrePhotos](https://github.com/LibrePhotos/librephotos) | Face clustering, event albums |
| Google Photos / Flickr justified layout write-ups | Row-filling algorithm, target row height |
| EXIF 2.32 (`OffsetTimeOriginal`), QuickTime `creation_time` | Date sources |
| OpenAI CLIP, InsightFace | Text-to-image search, face embeddings |
