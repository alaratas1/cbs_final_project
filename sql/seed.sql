BEGIN;

-- 1. CONTRIBUTOR (220 satır)
INSERT INTO contributor (contributor_id, role_type, is_active, is_synthetic)
SELECT
  i,
  (ARRAY['citizen', 'volunteer', 'moderator', 'analyst'])[1 + (i % 4)],
  (i % 10 <> 0),
  TRUE
FROM generate_series(1, 220) AS s(i)
ON CONFLICT DO NOTHING;

-- 2. LAND_COVER_UNIT (220 satır)
INSERT INTO land_cover_unit (clc_id, clc_code, label_group, geom)
SELECT
  i,
  (ARRAY['112', '121', '141', '211', '311'])[1 + (i % 5)],
  (ARRAY['Urban Fabric', 'Industrial/Commercial', 'Green Urban Areas', 'Agricultural', 'Forest'])[1 + (i % 5)],
  ST_SetSRID(
    ST_MakePolygon(
      ST_MakeLine(ARRAY[
        ST_MakePoint(32.70 + (i % 20) * 0.01, 39.85 + (i / 20) * 0.01),
        ST_MakePoint(32.71 + (i % 20) * 0.01, 39.85 + (i / 20) * 0.01),
        ST_MakePoint(32.71 + (i % 20) * 0.01, 39.86 + (i / 20) * 0.01),
        ST_MakePoint(32.70 + (i % 20) * 0.01, 39.86 + (i / 20) * 0.01),
        ST_MakePoint(32.70 + (i % 20) * 0.01, 39.85 + (i / 20) * 0.01)
      ])
    ),
    4326
  )
FROM generate_series(1, 220) AS s(i)
ON CONFLICT DO NOTHING;

-- 3. GRID_CELL (220 satır)
INSERT INTO grid_cell (grid_id, cell_code, area_km2, geom)
SELECT
  i,
  'GRID-' || lpad(i::text, 4, '0'),
  ROUND((0.25 + (i % 5) * 0.05)::numeric, 2),
  ST_SetSRID(
    ST_MakePolygon(
      ST_MakeLine(ARRAY[
        ST_MakePoint(32.70 + (i % 20) * 0.01, 39.85 + (i / 20) * 0.01),
        ST_MakePoint(32.71 + (i % 20) * 0.01, 39.85 + (i / 20) * 0.01),
        ST_MakePoint(32.71 + (i % 20) * 0.01, 39.86 + (i / 20) * 0.01),
        ST_MakePoint(32.70 + (i % 20) * 0.01, 39.86 + (i / 20) * 0.01),
        ST_MakePoint(32.70 + (i % 20) * 0.01, 39.85 + (i / 20) * 0.01)
      ])
    ),
    4326
  )
FROM generate_series(1, 220) AS s(i)
ON CONFLICT DO NOTHING;

-- 4. REPORT (220 satır)
INSERT INTO report (report_id, contributor_id, grid_id, clc_id, report_type, created_at, quality_score, geom)
SELECT
  i,
  1 + ((i - 1) % 220),
  1 + ((i * 3 - 1) % 220),
  1 + ((i * 5 - 1) % 220),
  (ARRAY['illegal_dumping', 'land_change', 'drainage_issue', 'vegetation_loss'])[1 + (i % 4)],
  CASE WHEN i % 2 = 0
    THEN TIMESTAMP '2025-12-01 09:00:00' + ((i % 30) || ' days')::interval
    ELSE TIMESTAMP '2026-09-15 11:00:00' + ((i % 45) || ' days')::interval
  END,
  (i % 6)::smallint,
  ST_SetSRID(ST_MakePoint(32.705 + (i % 20) * 0.01, 39.855 + (i / 20) * 0.01), 4326)
FROM generate_series(1, 220) AS s(i)
ON CONFLICT DO NOTHING;

-- 5. MODERATION_ACTION (220 satır)
INSERT INTO moderation_action (action_id, report_id, reviewer_role, decision)
SELECT
  i,
  1 + ((i - 1) % 220),
  (ARRAY['moderator', 'field_lead', 'gis_reviewer'])[1 + (i % 3)],
  (ARRAY['approved', 'rejected', 'assigned', 'needs_info'])[1 + (i % 4)]
FROM generate_series(1, 220) AS s(i)
ON CONFLICT DO NOTHING;

COMMIT;s