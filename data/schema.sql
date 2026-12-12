-- photo-gallery: PostgreSQL 16 reference schema (needs pgvector).
CREATE EXTENSION IF NOT EXISTS vector;
CREATE EXTENSION IF NOT EXISTS citext;

CREATE OR REPLACE FUNCTION gen_uuid_v7() RETURNS uuid AS $$
  SELECT encode(set_bit(set_bit(overlay(uuid_send(gen_random_uuid()) PLACING
    substring(int8send(floor(extract(epoch FROM clock_timestamp()) * 1000)::bigint) FROM 3)
    FROM 1 FOR 6), 52, 1), 53, 1), 'hex')::uuid;
$$ LANGUAGE sql VOLATILE;

CREATE TABLE users (
  id              uuid PRIMARY KEY DEFAULT gen_uuid_v7(),
  email           citext NOT NULL UNIQUE,
  name            text NOT NULL,
  is_admin        boolean NOT NULL DEFAULT false,
  quota_bytes     bigint,
  faces_enabled   boolean NOT NULL DEFAULT true
);

CREATE TABLE stacks (id uuid PRIMARY KEY DEFAULT gen_uuid_v7(), owner_id uuid NOT NULL REFERENCES users(id) ON DELETE CASCADE);

CREATE TABLE assets (
  id                    uuid PRIMARY KEY DEFAULT gen_uuid_v7(),
  owner_id              uuid NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  checksum              bytea NOT NULL,                     -- SHA-1 of the original
  type                  text NOT NULL CHECK (type IN ('image','video')),
  original_path         text NOT NULL,
  original_file_name    text NOT NULL,
  file_size             bigint NOT NULL CHECK (file_size > 0),
  taken_at_utc          timestamptz NOT NULL,               -- sorting
  taken_at_local        timestamp NOT NULL,                 -- display + month buckets
  taken_at_offset_min   smallint,                           -- null = unknown zone
  width                 int, height int,
  duration_ms           int,
  is_favorite           boolean NOT NULL DEFAULT false,
  is_archived           boolean NOT NULL DEFAULT false,
  trashed_at            timestamptz,
  stack_id              uuid REFERENCES stacks(id) ON DELETE SET NULL,
  live_photo_video_id   uuid REFERENCES assets(id) ON DELETE SET NULL,
  thumbhash             bytea,
  device_id             text,
  device_asset_id       text,
  created_at            timestamptz NOT NULL DEFAULT now(),
  UNIQUE (owner_id, checksum),
  CHECK (type = 'video' OR duration_ms IS NULL)
);
-- Timeline: visible assets per owner in local-date order.
CREATE INDEX assets_timeline_idx ON assets (owner_id, taken_at_local DESC) WHERE trashed_at IS NULL AND NOT is_archived;
CREATE INDEX assets_trash_idx ON assets (trashed_at) WHERE trashed_at IS NOT NULL;

CREATE TABLE asset_job_status (
  asset_id              uuid PRIMARY KEY REFERENCES assets(id) ON DELETE CASCADE,
  metadata_at           timestamptz,
  thumbnails_at         timestamptz,
  transcoded_at         timestamptz,
  clip_at               timestamptz,
  faces_at              timestamptz
);

CREATE TABLE asset_exif (
  asset_id      uuid PRIMARY KEY REFERENCES assets(id) ON DELETE CASCADE,
  make          text, model text, lens text,
  f_number      real, exposure_time text, iso int, focal_length real,
  latitude      double precision CHECK (latitude BETWEEN -90 AND 90),
  longitude     double precision CHECK (longitude BETWEEN -180 AND 180),
  city          text, state text, country text,
  orientation   smallint,
  description   text
);
CREATE INDEX asset_exif_geo_idx ON asset_exif (latitude, longitude) WHERE latitude IS NOT NULL;

CREATE TABLE smart_search (
  asset_id   uuid PRIMARY KEY REFERENCES assets(id) ON DELETE CASCADE,
  embedding  vector(512) NOT NULL
);
CREATE INDEX smart_search_hnsw ON smart_search USING hnsw (embedding vector_cosine_ops);

CREATE TABLE people (
  id             uuid PRIMARY KEY DEFAULT gen_uuid_v7(),
  owner_id       uuid NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  name           text NOT NULL DEFAULT '',
  cover_face_id  uuid,
  is_hidden      boolean NOT NULL DEFAULT false,
  birth_date     date
);

CREATE TABLE asset_faces (
  id         uuid PRIMARY KEY DEFAULT gen_uuid_v7(),
  asset_id   uuid NOT NULL REFERENCES assets(id) ON DELETE CASCADE,
  person_id  uuid REFERENCES people(id) ON DELETE SET NULL,
  x1 real NOT NULL, y1 real NOT NULL, x2 real NOT NULL, y2 real NOT NULL,    -- relative 0..1
  score      real NOT NULL,
  embedding  vector(512) NOT NULL,
  source     text NOT NULL DEFAULT 'ml' CHECK (source IN ('ml','manual')),
  CHECK (0 <= x1 AND x1 < x2 AND x2 <= 1 AND 0 <= y1 AND y1 < y2 AND y2 <= 1)
);
CREATE INDEX asset_faces_person_idx ON asset_faces (person_id);
CREATE INDEX asset_faces_hnsw ON asset_faces USING hnsw (embedding vector_cosine_ops);
ALTER TABLE people ADD FOREIGN KEY (cover_face_id) REFERENCES asset_faces(id) ON DELETE SET NULL;

CREATE TABLE albums (
  id               uuid PRIMARY KEY DEFAULT gen_uuid_v7(),
  owner_id         uuid NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  name             text NOT NULL,
  description      text,
  cover_asset_id   uuid REFERENCES assets(id) ON DELETE SET NULL,
  sort_order       text NOT NULL DEFAULT 'desc' CHECK (sort_order IN ('asc','desc')),
  created_at       timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE album_users (
  album_id  uuid NOT NULL REFERENCES albums(id) ON DELETE CASCADE,
  user_id   uuid NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  role      text NOT NULL CHECK (role IN ('viewer','editor')),
  PRIMARY KEY (album_id, user_id)
);

CREATE TABLE album_assets (
  album_id  uuid NOT NULL REFERENCES albums(id) ON DELETE CASCADE,
  asset_id  uuid NOT NULL REFERENCES assets(id) ON DELETE CASCADE,
  added_by  uuid REFERENCES users(id) ON DELETE SET NULL,
  added_at  timestamptz NOT NULL DEFAULT now(),
  PRIMARY KEY (album_id, asset_id)
);

CREATE TABLE partners (
  shared_by_id    uuid NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  shared_with_id  uuid NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  since           date,                             -- share only photos taken from this date
  in_timeline     boolean NOT NULL DEFAULT false,   -- show in the partner's own timeline
  PRIMARY KEY (shared_by_id, shared_with_id),
  CHECK (shared_by_id <> shared_with_id)
);

CREATE TABLE shared_links (
  id              uuid PRIMARY KEY DEFAULT gen_uuid_v7(),
  owner_id        uuid NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  token_hash      char(64) NOT NULL UNIQUE,
  album_id        uuid REFERENCES albums(id) ON DELETE CASCADE,
  allow_download  boolean NOT NULL DEFAULT true,
  allow_upload    boolean NOT NULL DEFAULT false,
  show_metadata   boolean NOT NULL DEFAULT false,
  password_hash   text,
  expires_at      timestamptz,
  created_at      timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE shared_link_assets (
  shared_link_id  uuid NOT NULL REFERENCES shared_links(id) ON DELETE CASCADE,
  asset_id        uuid NOT NULL REFERENCES assets(id) ON DELETE CASCADE,
  PRIMARY KEY (shared_link_id, asset_id)
);

-- Can this user see this asset? (owner, partner, or member of an album that contains it)
CREATE OR REPLACE FUNCTION can_view_asset(p_user uuid, p_asset uuid) RETURNS boolean AS $$
  SELECT EXISTS (
    SELECT 1 FROM assets a WHERE a.id = p_asset AND (
      a.owner_id = p_user
      OR (a.trashed_at IS NULL AND EXISTS (SELECT 1 FROM partners p WHERE p.shared_by_id = a.owner_id AND p.shared_with_id = p_user
                                            AND (p.since IS NULL OR a.taken_at_local >= p.since) AND NOT a.is_archived))
      OR (a.trashed_at IS NULL AND EXISTS (SELECT 1 FROM album_assets aa
                                            JOIN albums al ON al.id = aa.album_id
                                            LEFT JOIN album_users au ON au.album_id = al.id AND au.user_id = p_user
                                           WHERE aa.asset_id = a.id AND (al.owner_id = p_user OR au.user_id IS NOT NULL)))
    ));
$$ LANGUAGE sql STABLE;

-- Timeline month buckets (local dates) with counts.
CREATE OR REPLACE FUNCTION timeline_buckets(p_owner uuid) RETURNS TABLE (month date, count bigint) AS $$
  SELECT date_trunc('month', taken_at_local)::date, count(*)
    FROM assets
   WHERE owner_id = p_owner AND trashed_at IS NULL AND NOT is_archived
   GROUP BY 1 ORDER BY 1 DESC;
$$ LANGUAGE sql STABLE;
