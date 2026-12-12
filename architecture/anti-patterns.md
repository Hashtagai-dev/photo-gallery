# Anti-patterns

| Don't | Why it breaks | Do instead |
|---|---|---|
| Treating EXIF `DateTimeOriginal` as UTC | Trips abroad appear hours off, sort wrong | `resolveTakenAt` (`taken-at.ts`) |
| Using the file modification date first | Copies and downloads change it | EXIF → video container → file date, in that order |
| Uploading before checking checksums | Re-installs re-upload everything | Bulk checksum check first (`upload-plan.ts`) |
| One huge HTTP upload for videos | Fails on flaky mobile networks | Chunks, resumable (tus or own protocol) |
| A fixed square grid of crops | Loses the photos' composition | Justified layout (`justified-layout.ts`); squares only as an option |
| Rendering every thumbnail of the timeline | Thousands of DOM nodes and requests | Virtual scrolling by month section; estimated heights for unloaded months |
| Running ML inside the API process | Blocks requests, crashes take the API down | A separate ML service behind a queue |
| Face clustering by a fixed threshold only | Merges look-alikes, splits by age | Density clustering (DBSCAN-like) with a minimum faces per person; user corrections win |
| Deleting files immediately | No undo | Trash for 30 days, then a job deletes originals + derived files |
| One giant `TimelinePage` | Unreadable | `TimelinePage` composes `TimelineHeader`, `TimelineScrubber`, `MonthSection` → `DaySection` → `JustifiedGrid` → `AssetThumbnail`, `SelectionBar` |
| A full-page spinner while the timeline loads | Slow-feeling | Month sections at their estimated heights with blurhash/grey placeholders; thumbnails fade in |
