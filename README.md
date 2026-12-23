# CBS Final Project 

This repository contains the database schema, spatial data verification scripts, diagrams, and documentation for the Geographic Information Systems (GIS / CBS) final project built with **PostgreSQL / PostGIS** and **QGIS**.

## Repository Structure

- `diagrams/` – Entity-Relationship (ER) and UML diagrams
- `docs/` – Project report and supporting documentation
- `sql/` – Database schema, seed data, analytical queries, and real-data import verification scripts
  - `schema.sql` – Core relational/spatial table definitions
  - `seed.sql` – Sample/synthetic seed data
  - `queries.sql` – Project SQL queries
  - `real_import_verify.sql` – Verification queries for the `real_import` schema
- `project_brief.md` – Project scope and requirements overview

## Database & PostGIS Integration

- **Database:** `dide_cbs`
- **Dedicated Real-Data Schema:** `real_import`
- **Coordinate Reference System:** `EPSG:4326` (WGS 84)

### Imported & Verified Datasets

| Table | Row Count | Geometry Validation |
| :--- | :---: | :--- |
| `real_import.dide_leaderboard_final` | 52 | Verified |
| `real_import.grid_sep_oct26` | 3,710 | 3,710 / 3,710 non-null `geom` |

Verification was performed via `sql/real_import_verify.sql` using row counts and non-null geometry checks.

## Known Limitations

- **`dide_corine.gpkg`:** Could not be exported directly to PostGIS due to a JSON attribute syntax error (`invalid input syntax for type json`) encountered during the QGIS-to-PostgreSQL import process. It was excluded from the `real_import` schema to preserve data integrity and focus on verified layers.

## How to Run Verification

1. Open `dide_cbs` in **pgAdmin 4** (or connect via `psql`).
2. Execute `sql/real_import_verify.sql` to inspect table row counts and geometry completeness inside the `real_import` schema.
