# features/timeline

The main photo grid. Screens and states: the Blueprint's `frontend/pages.md` (`/photos`).

```
timeline/
├── timeline.routes.ts
├── timeline.store.ts        buckets, loaded months, layout cache, selection (signals)
├── justified-layout.ts      from the Blueprint's frontend/examples/
└── components/
    ├── timeline-header/  timeline-scrubber/  virtual-timeline/
    ├── month-section/  day-section/  justified-grid/  asset-thumbnail/
    └── selection-bar/
```

**Rule:** sections render only near the viewport; unloaded months keep their estimated height.
