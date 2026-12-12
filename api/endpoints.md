# Endpoints

All routes under `/api`, with a session or a device token (mobile), or a shared-link key
(`?key=`) where noted. An OpenAPI spec generates the web and mobile clients.

## Assets

| Method & path | Notes |
|---|---|
| `POST /assets/bulk-upload-check` | `{ assets: [{ id: deviceAssetId, checksum }] }` → `[{ id, action: 'accept'\|'reject', reason?: 'duplicate', assetId? }]` |
| `POST /assets` (multipart) · `POST /uploads` + `PATCH /uploads/:id` (chunks, `Upload-Offset`) · `HEAD /uploads/:id` (offset) | `deviceAssetId`, `deviceId`, `fileCreatedAt`, `fileModifiedAt`, `isFavorite`, `livePhotoVideoId?`; `201` or `200 { duplicate: true, id }` |
| `GET /assets/:id` | Info + EXIF (+ faces) — EXIF stripped for links without `show_metadata` |
| `GET /assets/:id/thumbnail?size=thumb\|preview` · `GET /assets/:id/original` · `GET /assets/:id/video/playback` (Range) | Permission checked; `Cache-Control: private, immutable` with a checksum in the URL |
| `PUT /assets` | Bulk: `{ ids, isFavorite?, isArchived?, dateTimeOriginal?, latitude?, longitude?, description? }` |
| `DELETE /assets` | `{ ids, force? }` → trash (or permanent with `force`) |
| `POST /trash/restore` · `POST /trash/empty` | |
| `POST /assets/:id/edits` | Non-destructive: rotate, crop (stored; previews regenerated) |

## Browse

| Method & path | Notes |
|---|---|
| `GET /timeline/buckets?size=MONTH&isArchived=&isFavorite=&albumId=&personId=&withPartners=` | `[{ month, count }]` |
| `GET /timeline/bucket?month=&…` | Compact assets for the grid |
| `POST /search/smart` | `{ query, filters, page }` (CLIP) |
| `POST /search/metadata` | `{ city?, make?, model?, takenAfter?, takenBefore?, type?, personIds?, … }` |
| `GET /map/markers?…` | `[{ id, lat, lon }]` (clustered on the client) |
| `GET /people` · `PUT /people/:id` (name, hidden, birth date) · `POST /people/:id/merge` · `PUT /faces/:id` (reassign) | |
| `GET /memories` | On this day, by year |

## Albums and sharing

| Method & path | Notes |
|---|---|
| `GET/POST /albums` · `GET/PATCH/DELETE /albums/:id` · `PUT/DELETE /albums/:id/assets` · `PUT/DELETE /albums/:id/users` | Editors add/remove only their own assets |
| `POST /shared-links` · `GET /shared-links/me?key=` · `DELETE /shared-links/:id` | Password → a cookie for the link session |
| `POST /partners/:userId` · `PUT /partners/:userId` (`inTimeline`) · `DELETE` | |

## Error codes the UI must handle

`DUPLICATE` (not an error for backup), `QUOTA_EXCEEDED`, `UNSUPPORTED_FORMAT`, `NOT_FOUND`
(also for no permission), `LINK_EXPIRED`, `LINK_PASSWORD_REQUIRED`.
