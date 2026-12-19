# LandPast · Telangana

Land history, risk screening, construction eligibility, and seismic awareness app built with **Flutter** and **Serverpod 4**.

Select any **4 corner points** on the Telangana state map to generate a screening dossier covering:
- **Risk screening score** (water bodies / lake beds, flood-prone zones, industrial sites, and landfills — including live OpenStreetMap Overpass water polygon checks when online).
- **Permitted floors & construction guidance** (illustrative estimates referencing Telangana G.O.Ms.No. 168 / TS-bPASS, road width, setbacks, soil, and groundwater notes; restricted to `0` floors when overlapping a water body or landfill screening area).
- **Previous land papers & title chain** (demo/illustrative records).
- **Current land holder details** (demo/illustrative records).
- **Regional earthquake history** (events within 150 km + BIS Seismic Zone II / Zone III classification).
- **Due-diligence checklist**, Google Earth historical imagery link, USGS earthquake catalog link, and community issue reporting.

## Project Structure

- `landpast_server/` — Serverpod 4 backend, `.spy.yaml` protocol models, endpoints, migrations, and Telangana seed data.
- `landpast_client/` — Auto-generated Serverpod Dart client package.
- `landpast_flutter/` — Flutter frontend (`flutter_map`, `latlong2`, `google_fonts`, `url_launcher`).

## Run with Serverpod App Studio

1. Open **Serverpod App Studio**.
2. Click **Open Project** and select this repository root folder (`landpast`).
3. App Studio starts the embedded PostgreSQL database, applies migrations, seeds demo data on boot, and opens the live preview.

## Run Locally via CLI

```bash
cd landpast_server
serverpod start
```

### Run Backend Tests

```bash
cd landpast_server
dart test
```

*(Uses Serverpod's embedded PostgreSQL test database; no Docker required.)*

## Important Data Disclaimer

Seeded land holder details, previous land papers, zoning references, demo risk polygons, and regional earthquake records are **illustrative screening placeholders**. Verify ownership, encumbrances, FTL/buffer limits, seismic design requirements, and floor permissions through official sources (**Bhu Bharati / IGRS Telangana**, **TS-bPASS / HMDA / GHMC / DTCP**, **NCS / USGS**, a licensed surveyor, and a property lawyer) before buying or constructing.

## Configuration

- Copy/configure `landpast_server/config/passwords.yaml` locally (ignored by Git).
- `SERVER_URL` can be overridden when building/running Flutter via `--dart-define=SERVER_URL=https://your-api-url/`.
