# assets module

**Owns:** `assets`, uploads, trash.

- **Bulk check:** the checksums vs `(owner_id, checksum)` → `planUpload` on the client (`examples/upload-plan.ts`).
- **Finish upload** (one transaction):
  1. Verify the checksum.
  2. Move into the storage path.
  3. Insert the asset (a conflict → return the existing id).
  4. Insert `asset_job_status`.
  5. Enqueue `metadata.extract`.
- **Permissions:** every read goes through `can_view_asset` or the shared-link check; return 404 rather than 403.
- **Quota:** the sum of `file_size` per owner vs `quota_bytes` before accepting an upload.
