# Design

The tokens and general rules are in `guides/frontend.md`. This product's specifics:

- **Photos are the interface:**
  - minimal chrome;
  - a white background (dark mode: near black) so colours look right;
  - gaps of 4 px between thumbnails.
- **Grid:** the justified layout with a target row height of 235 px on desktop, 120 px on
  phones; a "square grid" option.
- **Viewer:**
  - a black background;
  - the controls fade after 2 s of no movement;
  - swipe on touch;
  - `prefers-reduced-motion` → no zoom animations.
- **Dates:** "Saturday, 14 Aug 2026" headers per day; the time with the zone in the info panel
  ("19:32 · UTC+2"); "unknown time zone" stated when null.
- **Selection:**
  - check circles at the top-left of the thumbnails;
  - selected tiles shrink slightly with an accent border;
  - the count in the bar.
- **Thumbnails:** a blurhash placeholder at the exact aspect ratio (no layout shift); a fade-in
  of 150 ms.
- **Mobile backup status:** a clear ring "Backing up 120 of 3,400" with the reason when paused
  ("Waiting for Wi-Fi").
