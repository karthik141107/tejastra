-- Production PostgreSQL 16 + PostGIS 3.4 schema for LandPast · Telangana.
-- Includes GIST spatial indexes so future true polygon FTL/buffer/NDWI layers
-- can run exact ST_Intersects / ST_Contains / ST_DWithin queries at scale.

CREATE EXTENSION IF NOT EXISTS postgis;

CREATE TABLE IF NOT EXISTS risk_feature (
  id SERIAL PRIMARY KEY,
  type TEXT NOT NULL CHECK (type IN ('waterBody', 'flood', 'industrial', 'landfill')),
  name TEXT NOT NULL UNIQUE,
  latitude DOUBLE PRECISION NOT NULL,
  longitude DOUBLE PRECISION NOT NULL,
  radius_m DOUBLE PRECISION NOT NULL,
  buffer_m DOUBLE PRECISION NOT NULL,
  source TEXT NOT NULL,
  confidence DOUBLE PRECISION NOT NULL,
  height DOUBLE PRECISION,
  -- Optional exact polygon geometry for official HMDA/GHMC FTL & NDWI change detection layers.
  geom geometry(MultiPolygon, 4326),
  center_geog geography(Point, 4326) GENERATED ALWAYS AS (
    ST_SetSRID(ST_MakePoint(longitude, latitude), 4326)::geography
  ) STORED
);

CREATE INDEX IF NOT EXISTS idx_risk_feature_geom ON risk_feature USING GIST (geom);
CREATE INDEX IF NOT EXISTS idx_risk_feature_center ON risk_feature USING GIST (center_geog);

CREATE TABLE IF NOT EXISTS parcel_record (
  id SERIAL PRIMARY KEY,
  survey_no TEXT NOT NULL UNIQUE,
  district TEXT NOT NULL,
  mandal TEXT NOT NULL,
  village TEXT NOT NULL,
  latitude DOUBLE PRECISION NOT NULL,
  longitude DOUBLE PRECISION NOT NULL,
  radius_m DOUBLE PRECISION NOT NULL,
  zone TEXT NOT NULL,
  authority TEXT NOT NULL,
  permitted_floors INTEGER NOT NULL,
  max_height_m DOUBLE PRECISION NOT NULL,
  floor_guidance TEXT NOT NULL,
  road_width_m DOUBLE PRECISION NOT NULL,
  fsi_note TEXT NOT NULL,
  soil_type TEXT NOT NULL,
  groundwater_note TEXT NOT NULL,
  seismic_zone TEXT NOT NULL,
  current_holder_name TEXT NOT NULL,
  ownership_type TEXT NOT NULL,
  khata_no TEXT NOT NULL,
  land_classification TEXT NOT NULL,
  mutation_status TEXT NOT NULL,
  extent_label TEXT NOT NULL,
  history_summary TEXT NOT NULL,
  data_source TEXT NOT NULL,
  geom geometry(Polygon, 4326)
);

CREATE INDEX IF NOT EXISTS idx_parcel_record_geom ON parcel_record USING GIST (geom);

CREATE TABLE IF NOT EXISTS land_paper (
  id SERIAL PRIMARY KEY,
  parcel_id INTEGER NOT NULL REFERENCES parcel_record(id) ON DELETE CASCADE,
  year INTEGER NOT NULL,
  document_no TEXT NOT NULL,
  document_type TEXT NOT NULL,
  summary TEXT NOT NULL,
  from_party TEXT NOT NULL,
  to_party TEXT NOT NULL,
  status TEXT NOT NULL,
  source TEXT NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_land_paper_parcel ON land_paper (parcel_id, year);

CREATE TABLE IF NOT EXISTS earthquake_event (
  id SERIAL PRIMARY KEY,
  event_date TIMESTAMPTZ NOT NULL,
  magnitude DOUBLE PRECISION NOT NULL,
  depth_km DOUBLE PRECISION NOT NULL,
  latitude DOUBLE PRECISION NOT NULL,
  longitude DOUBLE PRECISION NOT NULL,
  location_name TEXT NOT NULL,
  source TEXT NOT NULL,
  epicenter_geog geography(Point, 4326) GENERATED ALWAYS AS (
    ST_SetSRID(ST_MakePoint(longitude, latitude), 4326)::geography
  ) STORED
);

CREATE INDEX IF NOT EXISTS idx_earthquake_epicenter ON earthquake_event USING GIST (epicenter_geog);

CREATE TABLE IF NOT EXISTS community_report (
  id SERIAL PRIMARY KEY,
  type TEXT NOT NULL CHECK (type IN ('waterBody', 'flood', 'industrial', 'landfill')),
  note TEXT NOT NULL,
  latitude DOUBLE PRECISION NOT NULL,
  longitude DOUBLE PRECISION NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_community_report_created ON community_report (created_at DESC);
