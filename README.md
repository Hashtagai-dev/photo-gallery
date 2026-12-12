# Blueprint: photo-gallery

A private photo library that replaces Google Photos or iCloud:
- **mobile backup:** the phone app uploads new photos and videos in the background, **never
  twice**;
- a **timeline** of everything by date, smooth even with 200,000 items, with a scrubber to
  jump to any year;
- **albums** (shared with others, who can add photos), **favourites**, **archive**, **trash**
  (30 days);
- **map** of photos with GPS;
- **search by content** ("dog on the beach", "receipt") with CLIP embeddings, and by **people**
  (face recognition, named by the user), places, dates, camera;
- **memories** ("on this day"), **duplicates** finder, **partner sharing**;
- **viewer** with zoom, live photos, video streaming, EXIF info, edits (rotate, crop).

> **You are the agent.** Read `start/how-to-work.md` once. It says how to read this Blueprint
> without wasting tokens, what you may decide alone and how to verify.

## Start here

| The request is… | Read, in this order |
|---|---|
| **A new photo library** | `start/questionnaire.md` (ask) → `start/spec-driven.md` → `start/stack.md` → `architecture/` → `skeleton/README.md` → `data/` → `api/` → `backend/` → `frontend/` |
| Uploads and phone backup | `architecture/decisions/001-ingest.md` → `backend/modules/assets/examples/upload-plan.ts` |
| Dates and time zones | `backend/modules/metadata/examples/taken-at.ts` |
| The timeline grid | `architecture/decisions/002-timeline.md` → `frontend/examples/justified-layout.ts` |
| Search, faces, ML | `architecture/decisions/003-machine-learning.md` |
| Albums, sharing, privacy | `architecture/security.md` |

Always read `architecture/overview.md` and `architecture/anti-patterns.md` first.

## Map

```
photo-gallery/
├── start/          how to work · questionnaire · stack choices · spec-driven process
├── architecture/   overview · anti-patterns · security · references · decisions/
├── data/           data model + PostgreSQL schema
├── api/            endpoints
├── backend/        module structure · one README per module · examples of the hard parts
├── frontend/       screens with their components and states · design
├── infra/          processes, environments, deploy
├── skeleton/       the folder tree of the project you will create, with a README per folder
├── guides/         shared engineering guides (UI states, queues, data fetching, components…)
├── skills/         tasks the agent can run (installed into .claude/skills)
└── workflows/      new project · launch checklist
```

## Non-negotiable rules

1. **Originals are never modified.** Edits are stored as instructions; thumbnails and previews are derived files that can be regenerated.
2. **A file is identified by its checksum per owner;** uploading the same file again is a no-op.
3. **Sort by the real instant, show the local time where it was taken** (`taken-at.ts`).
4. **Processing is a pipeline of idempotent jobs** (metadata → thumbnails → video transcode → ML); each can be re-run for one asset or all.
5. **The timeline never loads everything:** month buckets with counts first, then the assets of visible months; thumbnails sized for the screen.
6. **Private by default:** face data and location stay on the server; sharing strips location unless chosen; no third-party services see the photos.
7. **Every screen has loading, empty, error and content states** (`guides/ui-states.md`).
8. **Componentize every screen and write human-readable code** (`guides/components.md`):
   - a page composes;
   - repeated items and named UI concepts are components;
   - full names, small functions, no clever one-liners.
9. **If no stack is requested**, use the defaults in `start/stack.md`.
