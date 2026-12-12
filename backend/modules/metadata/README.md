# metadata module

**Owns:** `asset_exif`, `taken_at_*`, dimensions, live photo links.

1. exiftool (images, including HEIC/RAW) / ffprobe (videos).
2. `resolveTakenAt` (`examples/taken-at.ts`) with the uploader's time zone offset at the upload time.
3. Orientation → stored; the thumbnails apply it.
4. GPS → reverse geocode with the offline GeoNames table (nearest city within 50 km).
5. Live photos: match by the Apple `ContentIdentifier` between the photo and the video of the same owner.
6. Enqueue thumbnails.
