# people module

**Owns:** `people`, `asset_faces`. See `decisions/003-machine-learning.md`.

- **Merge:** move the faces, keep the target's name, delete the source.
- **Reassign a face:** `source = manual` (never changed by the clustering again).
- **Feature disabled for a user:** delete their faces and people; skip the jobs.
