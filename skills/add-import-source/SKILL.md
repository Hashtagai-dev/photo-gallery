---
name: add-import-source
description: Add an importer for an existing photo library (Google Takeout, iCloud export, Synology/folder with XMP sidecars, another self-hosted app) - reading files and sidecars for dates, GPS, descriptions, favourites and albums, deduplicating by checksum, and a resumable CLI.
---

# Add an import source

1. **Study the export format** with a real sample:
   - the folder structure;
   - the sidecar files (Takeout `*.json` with `photoTakenTime`, `geoData`; XMP;
     `AAE`);
   - the album folders;
   - the edited vs original copies.
2. **CLI importer** (`apps/cli import <source> <path>`):
   - walks the files;
   - computes the checksums;
   - **bulk-checks against the server** (`upload-plan.ts`);
   - uploads the new ones with metadata overrides from the sidecars.
3. **Dates:** the sidecar date beats the file date; feed it through `resolveTakenAt` (the
   Takeout timestamps are UTC).
4. **Albums:** create or reuse by name; add the assets (including the existing duplicates).
5. **Resumable:** a local state file of the processed paths; re-running skips them.
6. **Tests:**
   - a fixture export with 20 files (HEIC, MP4, live photo pair, an edited copy, a missing
     sidecar);
   - importing twice → no new assets;
   - dates and albums correct.
