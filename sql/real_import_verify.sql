-- Real-world dataset import verification (dide_cbs / real_import schema)
CREATE SCHEMA IF NOT EXISTS real_import;

SELECT table_name,
       (xpath('/row/cnt/text()', query_to_xml(
         format('SELECT count(*) AS cnt FROM %I.%I', table_schema, table_name),
         false, true, ''
       )))[1]::text::int AS row_count
FROM information_schema.tables
WHERE table_schema = 'real_import'
ORDER BY table_name;

SELECT COUNT(*) AS total_grid_cells,
       COUNT(*) FILTER (WHERE geom IS NOT NULL) AS geom_cells
FROM real_import.grid_sep_oct26;