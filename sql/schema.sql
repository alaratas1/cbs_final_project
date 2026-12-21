BEGIN;

CREATE TABLE IF NOT EXISTS contributor (
  contributor_id INTEGER PRIMARY KEY,
  role_type VARCHAR(32) NOT NULL,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  is_synthetic BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE IF NOT EXISTS land_cover_unit (
  clc_id INTEGER PRIMARY KEY,
  clc_code VARCHAR(16) NOT NULL,
  label_group VARCHAR(64) NOT NULL,
  geom geometry(Polygon, 4326) NOT NULL
);

CREATE TABLE IF NOT EXISTS grid_cell (
  grid_id INTEGER PRIMARY KEY,
  cell_code VARCHAR(32) NOT NULL UNIQUE,
  area_km2 NUMERIC(10, 4) NOT NULL,
  geom geometry(Polygon, 4326) NOT NULL
);

CREATE TABLE IF NOT EXISTS report (
  report_id INTEGER PRIMARY KEY,
  contributor_id INTEGER NOT NULL REFERENCES contributor(contributor_id),
  grid_id INTEGER NOT NULL REFERENCES grid_cell(grid_id),
  clc_id INTEGER NOT NULL REFERENCES land_cover_unit(clc_id),
  report_type VARCHAR(32) NOT NULL,
  created_at TIMESTAMP NOT NULL,
  quality_score SMALLINT NOT NULL CHECK (quality_score BETWEEN 0 AND 5),
  geom geometry(Point, 4326) NOT NULL
);

CREATE TABLE IF NOT EXISTS moderation_action (
  action_id INTEGER PRIMARY KEY,
  report_id INTEGER NOT NULL REFERENCES report(report_id),
  reviewer_role VARCHAR(32) NOT NULL,
  decision VARCHAR(32) NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_land_cover_geom ON land_cover_unit USING GIST (geom);
CREATE INDEX IF NOT EXISTS idx_grid_cell_geom ON grid_cell USING GIST (geom);
CREATE INDEX IF NOT EXISTS idx_report_geom ON report USING GIST (geom);

COMMIT;