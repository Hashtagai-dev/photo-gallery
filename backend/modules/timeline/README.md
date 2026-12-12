# timeline module

**Owns:** read queries for the grid. See `decisions/002-timeline.md`.

- **Buckets:** `timeline_buckets(owner)` + the filters (an album, a person, favourites, partners `in_timeline`).
- **Bucket contents:** the compact rows ordered by `taken_at_local DESC`, `aspectRatio` respecting the orientation.
- **Cache:** an ETag per bucket = `max(updated_at)` + count.
