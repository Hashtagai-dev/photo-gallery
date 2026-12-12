# search module

**Owns:** search endpoints.

- **Smart:**
  1. The ML text embedding (cached per query string).
  2. `ORDER BY embedding <=> $q` with the owner/partners/album filter.
  3. `LIMIT 100`, paged with the `ef_search` setting.
- **Metadata:** SQL filters on `assets` + `asset_exif` + `asset_faces`.
- Combine both: the filters narrow first, then the vector order.
