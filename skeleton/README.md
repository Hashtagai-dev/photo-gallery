# skeleton/

The folder tree of the **project you will create**, with the README of each folder at the same
path (`skeleton/apps/api/README.md` → `apps/api/README.md`). `PROJECT_README.md` becomes the
root `README.md`. Skill: `folder-readmes`.

The default stack is shown. For other stacks, keep the same folders and rules
(`start/stack.md` maps them).

```
<project>/
├── README.md                    ← PROJECT_README.md
├── apps/
│   ├── web/                     Angular 20+
│   │   └── src/app/
│   │       ├── core/  layout/  shared/ui/
│   │       └── features/        auth, timeline, viewer, albums, people, places, search, explore, sharing, trash, settings, admin
│   ├── mobile/                  Flutter or React Native (background backup)
│   ├── api/                     NestJS
│   ├── worker/                  metadata, thumbnails, transcode, duplicates, memories
│   └── ml/                      Python (FastAPI): CLIP embeddings, face detection + embeddings
├── packages/
│   ├── shared/                  types, API client (OpenAPI)
│   └── db/
├── e2e/
├── infra/
└── specs/
```
