# <Product name>

<One sentence: whose photos this stores and where it runs.>

## Run locally

```bash
pnpm install
docker compose -f infra/docker-compose.yml up -d
pnpm db:migrate && pnpm db:seed
pnpm dev
```

## Map

| Folder | What it is |
|---|---|
| `apps/web` | Web app |
| `apps/mobile` | Phone app with backup |
| `apps/api` | REST API |
| `apps/worker` | Processing pipeline |
| `apps/ml` | Search and face models |
| `specs/` | What we build and why |

Each folder has its own README. Read it before changing that folder.

## Rules

- Originals never modified.
- Checksum per owner = no duplicates.
- Sort by UTC, show local time.
- Idempotent processing jobs.
- Timeline by month buckets.
- Pages compose components. Every screen has loading, empty, error and content states.
