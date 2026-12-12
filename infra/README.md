# infra/

General rules are in `guides/deploy.md`.

| Process | Notes |
|---|---|
| `web` | SPA |
| `api` | REST; streams originals and videos (Range) |
| `worker` | Jobs; FFmpeg with hardware acceleration if available |
| `ml` | Python; CPU or GPU; model cache volume |
| `redis` | Job queues |
| `postgres` | With pgvector |

- **Self-hosted:** one `docker compose` with all of the above; volumes for the `library`
  (originals), the `thumbs`, the `model-cache` and the database.
- **Storage:**
  - originals on a reliable disk (RAID or cloud);
  - thumbs can be rebuilt (exclude from the backups if space is short).
- **Backups:**
  - the database dump daily;
  - originals with versioning (restic/borg or bucket versioning);
  - **the 3-2-1 rule**;
  - a restore drill documented.
- **Resource sizing:** RAM 4 GB minimum (+2 GB for ML); the initial import of a large library
  takes hours to days (the job dashboard shows the progress).
- **Upgrades:** database migrations run before the new api/worker; ML models change only with
  a re-index job.
