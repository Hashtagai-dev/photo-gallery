# features/

| Folder | Routes | Owns |
|---|---|---|
| `timeline/` | `/photos` | All photos by date |
| `viewer/` | `/photos/:id` | Full-screen viewer |
| `albums/` | `/albums`, `/albums/:id` | Albums and shared albums |
| `people/` | `/people`, `/people/:id` | Faces grouped by person |
| `places/` | `/map` | Photos on a map |
| `search/` | `/search` | Content, people, places, filters |
| `explore/` | `/explore` | Memories, people, places, things |
| `trash/` | `/trash`, `/archive` | Deleted and archived |
| `settings/` | `/settings/*` | Account, backup, partner sharing |
| `admin/` | `/admin/*` | Users, jobs, storage, ML settings |

Each feature has:
- `<feature>.routes.ts`;
- `pages/` (routed screens: data + four states);
- `components/` (presentational);
- `<feature>.service.ts`.

A feature never imports another feature.
