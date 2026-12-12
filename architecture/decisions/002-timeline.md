# 002: The timeline at 200,000 assets

**Status:** accepted

1. `GET /timeline/buckets?size=MONTH` → `[{ month: '2026-08', count: 312 }, …]` (one cheap
   indexed query; the months in the **local** dates of the photos).
2. **The client:**
   - builds the scroll area with the estimated heights per month (`estimateSectionHeight`);
   - the scrubber on the right shows the years at their proportional positions.
3. **Visible months (+ 1 before/after)** → `GET /timeline/bucket?month=2026-08` → the compact
   asset list: `id`, `aspectRatio`, `takenAtLocal`, `blurhash`, `isVideo`, `duration`,
   `isFavorite`, `stackCount`.
4. `justifiedLayout` (`examples/justified-layout.ts`) per day inside the month; replace the
   estimated height with the real one, adjusting the scroll position so nothing jumps.
5. **Thumbnails:**
   - load when near the viewport;
   - the blurhash placeholder first;
   - `srcset` for high-DPI;
   - cache headers immutable (the URL includes a checksum).
6. **Selection:**
   - shift-click ranges across days and months (by the index in the sorted order);
   - "select day" and "select month" checkboxes.
