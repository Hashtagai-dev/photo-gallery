# Screens

Every screen lists its components (`guides/components.md`) and its states.

| Route | Components | Loading | Empty | Error |
|---|---|---|---|---|
| `/photos` | `TimelineHeader` (upload, select mode), `TimelineScrubber` (years/months at proportional positions, drag to jump), `VirtualTimeline` → `MonthSection` → `DaySection` (date label, select-day) → `JustifiedGrid` → `AssetThumbnail` (blurhash → image, video duration, favourite, stack count, selection check), `SelectionBar` (count, favourite, album, share, archive, delete, download) | Month sections at estimated heights with blurhash/grey tiles | `EmptyState` "Upload photos or set up the phone app" + QR code to the app | Per-section retry |
| `/photos/:id` | `AssetViewer` → `ViewerTopBar` (back, favourite, share, info, more), `ZoomableImage` (pinch/scroll zoom, preview → original on zoom) or `VideoPlayer` (streaming), `LivePhotoBadge`, `PrevNextNav` (keys ←/→), `InfoPanel` (date with zone, `MapPreview`, camera, `FaceChips`, albums, description edit) | Preview with blurhash first | — | "This file can't be shown" + download |
| `/albums` | `AlbumGrid` → `AlbumCard` (cover, name, count, shared icon), `NewAlbumButton` | Skeleton cards | "Create an album" | Region error |
| `/albums/:id` | `AlbumHeader` (name, description, members, share), timeline grid (album order), `AddPhotosPicker` | Same as the timeline | "Add photos to this album" | — |
| `/people` · `/people/:id` | `PeopleGrid` → `PersonCard` (face crop, name or "Add a name"), `PersonHeader` (name edit, merge, hide), grid | Skeleton circles | "Faces appear after processing" (with progress) | — |
| `/map` | `PhotoMap` (clustered markers with thumbnail counts), `MapFilters` (date range, favourites), `MapSidePanel` (photos in view) | Map tiles + skeleton panel | "No photos with location" | Tile error banner |
| `/search` | `SearchBar` (text + `FilterChips`: people, place, date, camera, type), `SearchResults` (grid) | Skeleton grid | "No results. Try other words" | Inline |
| `/explore` | `PeopleRow`, `PlacesRow`, `ThingsRow`, `MemoriesRow` | Skeleton rows | Hidden rows when empty | — |
| `/trash` | Grid + `TrashBanner` ("Items are deleted after 30 days"), restore/delete all | Skeleton | "Trash is empty" | — |
| `/admin/jobs` | `JobCard` per queue (active, waiting, failed, run missing/all, pause) | Skeleton | — | — |
