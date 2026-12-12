# 001: Uploads and phone backup

**Status:** accepted

1. **The phone computes SHA-1 checksums** of its new assets (cached by the device asset id +
   the modified date so it's computed once).
2. `POST /assets/bulk-upload-check { checksums }` → which exist → `planUpload`
   (`examples/upload-plan.ts`).
3. **Upload:**
   - small files in one request;
   - large ones in 8 MB chunks with `Upload-Offset` (tus protocol or the same idea);
   - the server reports the received chunks for the resume (`missingChunks`).
4. **The server** recomputes the checksum when the upload completes, verifies it, and creates
   the asset. The unique `(owner_id, checksum)` makes concurrent duplicates fail safely → the
   response is "duplicate" with the existing id.
5. **Background backup:**
   - Android WorkManager (constraints: Wi-Fi, charging — the settings);
   - iOS background fetch + processing tasks (limited time: upload in small batches, resume
     next time).
6. **Live photos:** upload the photo and the video, link them by the content identifier.
7. **Albums on the phone** can map to server albums (optional sync).

**Storage layout:**
- originals: `library/<userId>/<yyyy>/<yyyy-mm-dd>/<filename>` (the storage template, a
  setting);
- derived: `thumbs/<userId>/<id[0:2]>/<id>-preview.webp`.
