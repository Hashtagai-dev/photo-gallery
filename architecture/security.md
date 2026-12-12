# Security and privacy model

The baseline is in `guides/security.md`.

## Access

| Who | Can |
|---|---|
| Owner | Everything on their assets |
| Partner (partner sharing) | See the owner's timeline (optionally from a date); not edit |
| Album member (viewer) | See the album's assets |
| Album member (editor) | See + add their own assets + remove their own |
| Shared-link visitor | See (and download if allowed) the link's assets |
| Admin | Manage users, jobs and storage; **cannot browse other users' photos** in the UI |

- **Every asset read checks:** owner, partner, album membership or a share link. Thumbnails
  included — no guessable public URLs.
- **Shared links:**
  - random tokens;
  - optional password and expiry;
  - "show metadata" off by default → strip EXIF (especially GPS) from the downloads and the API
    responses.
- **Faces:**
  - biometric data in some laws (GDPR art. 9);
  - can be disabled per user;
  - "delete all face data" button;
  - never shared via links.
- **Location:**
  - reverse geocoding offline;
  - the map tiles from a provider that does not receive photo data (only tile requests).
- **Uploads:**
  - the type sniffed;
  - size limits per plan;
  - malicious files can't execute (stored outside the web root, served with
    `Content-Disposition` and the correct type).
- **Mobile tokens:** device sessions listed and revocable.
