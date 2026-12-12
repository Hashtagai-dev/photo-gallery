# Data model

```
users 1─* assets 1─1 asset_exif · 1─1 smart_search · 1─* asset_faces *─1 people
albums *─* assets (album_assets) · albums 1─* album_users · shared_links 1─* shared_link_assets
users *─* users (partners) · assets ─ stacks · assets ─ live_photo_video_id
```

| Entity | Key fields | Rules |
|---|---|---|
| **assets** | `owner_id`, `checksum`, `type` image/video, `original_path`, `original_file_name`, `file_size`, `taken_at_utc`, `taken_at_local`, `taken_at_offset_min`, `width`, `height`, `duration`, `is_favorite`, `is_archived`, `trashed_at`, `stack_id`, `live_photo_video_id`, `thumbhash/blurhash`, `device_asset_id`, `device_id` | Unique `(owner_id, checksum)` |
| **asset_exif** | camera make/model, lens, f-number, exposure, ISO, focal length, latitude, longitude, city, state, country, orientation, description | |
| **smart_search** | `asset_id`, `embedding vector(512)` | HNSW cosine |
| **asset_faces** | `asset_id`, `person_id`, box (x1,y1,x2,y2 relative), `embedding vector(512)`, `score` | |
| **people** | `owner_id`, `name`, `cover_face_id`, `is_hidden`, `birth_date` | |
| **albums / album_assets / album_users** | `owner_id`, `name`, `cover_asset_id`, `order`; role viewer/editor | |
| **shared_links** | `owner_id`, `token_hash`, `album_id` or assets, `allow_download`, `show_metadata`, `password_hash`, `expires_at` | |
