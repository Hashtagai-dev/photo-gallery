# Workflow: new project from this Blueprint

1. **Questionnaire** (`start/questionnaire.md`). Record the answers in
   `specs/000-foundation/spec.md`.
2. **Foundation:**
   - Pick the stack (`start/stack.md`).
   - Scaffold with the official generators.
   - Copy the skeleton READMEs (skill `folder-readmes`).
   - Set up lint, format, tests, CI and docker compose.
3. **Data:** migrations from `data/schema.sql`, plus a seed with realistic sample data.
4. **Slices, in order.** Each one is a spec, then tasks, then verification (`start/spec-driven.md`):
   1. Web upload + metadata + thumbnails + timeline (month buckets + justified grid) + viewer.
   2. Albums, favourites, archive, trash.
   3. Mobile backup with checksum dedupe and chunked resumable uploads.
   4. Video: transcoding and streaming.
   5. Map (GPS) + place names (reverse geocoding, offline dataset).
   6. Content search (CLIP) + filters.
   7. Faces: detect, cluster, name people.
   8. Sharing: shared albums, links, partners; memories, duplicates.
5. **Verify each slice:**
   - lint, test, build;
   - open every screen in its four states;
   - test permissions with a second user.
6. Then `launch-checklist.md`.
