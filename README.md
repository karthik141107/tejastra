# LandPast · Telangana (High-Concurrency Edition)

A full-stack land history, 4-point parcel risk screening, construction eligibility (G.O.Ms.No. 168 / TS-bPASS), and BIS seismic awareness platform for Telangana — rebuilt for **high concurrency, ultra-fast load times, and effortless future expansion**.

> The original Serverpod 4 + Flutter implementation is preserved intact on the `legacy-serverpod-flutter` Git branch.

---

## Architecture (Why this stack scales far better)

| Layer | Previous Stack | New High-Concurrency Stack | Why It's More Efficient |
|---|---|---|---|
| **Frontend** | Flutter Web (4–8 MB Wasm/CanvasKit) | **React 18 + Vite 6 + TypeScript + Tailwind CSS** | Tiny initial JS bundle, instant first paint, native DOM & accessibility |
| **2D Map** | `flutter_map` | **Leaflet 1.9** (OSM tiles) | Lightweight, universally compatible default & automatic fallback |
| **3D Map** | `maplibre_gl` | **MapLibre GL JS 5** (OpenFreeMap Liberty, 60° tilt, extruded layers) | Native browser WebGL, zero API key, 12 s auto-fallback to 2D |
| **API Server** | Serverpod 4 (Dart) | **Fastify 5 + Node.js 20 + TypeScript + Zod** | Extremely low latency, compression, rate-limiting, horizontal scaling |
| **Database** | PostgreSQL | **PostgreSQL 16 + PostGIS 3.4** (`GIST` spatial indexes) | True `ST_Intersects` / `ST_Contains` / `ST_DWithin` polygon readiness |
| **Upstream Cache** | Direct Overpass call per request | **Spatial-grid cache + in-flight coalescing + circuit breaker** | Prevents 429 bans when thousands of users inspect the same lake |
| **Shared Logic** | Duplicated Dart math | **`@landpast/core` workspace package** | Single source of truth for scoring, geometry, G.O. 168 & seeds |
| **Hosting** | Serverpod Cloud | **GitHub Pages** (auto-deployed) + Docker/Compose API | Free global CDN for web; deploy API anywhere (Fly/Render/Railway/K8s) |

---

## Project Layout

```text
tejastra/
├── packages/core/             # Shared TypeScript domain engine, geometry, scoring, Overpass parser & seeds
├── apps/api/                  # Fastify 5 API, PostgreSQL/PostGIS repo + memory fallback, rate limit, cache
├── apps/web/                  # React + Vite + Tailwind + Leaflet (2D) + MapLibre GL JS (3D)
├── db/postgres/001_init.sql   # Production PostgreSQL + PostGIS schema with GIST indexes
├── docker-compose.yml         # One-command PostGIS + Redis + Fastify API stack
└── .github/workflows/         # CI (build + typecheck + tests) & auto-deploy to GitHub Pages
```

---

## Features Preserved (100% Parity)

- **4-Point Parcel Selection** across Telangana with centroid ordering (prevents crossing edges) and live geodesic area (`sq. yd`, `sq. m`, `acres`) & perimeter (`m`).
- **Osman Sagar Fix + Multi-Layer Risk Screening**: 22 seeded Telangana lakes, flood belts, industrial zones, and landfills + checking all 4 corners & centroid + live **OpenStreetMap Overpass** water polygon detection (with spatial cache & circuit breaker).
- **Non-Averaged Risk Scoring**: `overallScore = max(weightedSum, worstCategoryScore * 0.8).round()` (`waterBody: 95/75`, `flood: 80/50`, `industrial: 70/45`, `landfill: 90/55`; weights `0.30 / 0.30 / 0.20 / 0.20`).
- **Construction Eligibility (G.O.Ms.No. 168 / TS-bPASS)**: Floors, height, setbacks, soil, groundwater; water body / landfill overlap automatically returns `0` floors (`Restricted`).
- **Land Papers, Holder Summary & History Timeline**: 9 sample parcels & 27 linked deed entries (clearly labeled illustrative demo data).
- **Earthquake & Seismic Screening**: 11 regional catalog events within 150 km, BIS Seismic Zone II vs. Zone III (Godavari Rift Valley / Bhadrachalam M5.7), and direct USGS catalog link.
- **Dual 2D / 3D Maps**: Off-white architectural UI (`#F6F5F1` / `#FFFFFF` / `#264D47` / Inter), 2D Leaflet default, 3D MapLibre GL JS with 60° tilt & extruded zones/plots/selected parcel, and 12 s auto-fallback to 2D.
- **Community Issue Reporting** (1–500 char validated form) + interactive due-diligence checklist + Google Earth historical imagery link.

---

## Quick Start (Local Development)

On Windows, simply double-click **`start.bat`** (or run `.\start.ps1` in PowerShell) — it automatically locates Node.js/npm, starts both the API (`http://localhost:8080`) and Web app (`http://localhost:5173`), and opens your browser.

Or run manually in two terminals (if `npm` is on your `PATH`):

```bash
npm install
npm run build
npm test          # Runs all 15 original scenarios + 50-request concurrency stress test
```

Run API + Web locally in two terminals:

```bash
npm run dev:api   # http://localhost:8080 (zero-config in-memory DB; set DATABASE_URL for Postgres)
npm run dev:web   # http://localhost:5173 (proxies /api -> localhost:8080)
```

Run full production stack with **PostgreSQL + PostGIS + Redis**:

```bash
docker compose up --build
```

---

## GitHub Pages Deployment

Push to `main` — `.github/workflows/pages.yml` automatically builds `apps/web` and deploys it to GitHub Pages.
- Enable **Settings → Pages → Source: GitHub Actions** once in the GitHub repo.
- To connect the GitHub Pages frontend to a hosted Fastify API, set the repository variable **`VITE_API_URL`** (e.g., `https://api.yourdomain.com`). Without it, the app runs seamlessly in **Standalone Edge Mode** using `@landpast/core` + live browser Overpass checks.

---

## Future Expansion Hooks Already Built In

1. **Exact PostGIS Polygons:** `db/postgres/001_init.sql` already defines `geometry(MultiPolygon, 4326)` + `GIST` indexes for official HMDA/GHMC FTL & buffer layers (`ST_Intersects`).
2. **NDWI Satellite Change Detection:** Import GeoJSON `"was water, now built-up"` polygons straight into `risk_feature.geom`.
3. **Official Telangana Registry Connectors:** Swap `PostgresRepository` parcel/paper queries to authorized Bhu Bharati / IGRS Telangana / TG-bPASS API adapters without touching the frontend.
4. **Live NCS / USGS Seismic Feed:** Schedule a cron worker calling USGS FDSNWS API to upsert into `earthquake_event`.
5. **PDF Export, Geocoding & Telugu/Hindi i18n:** Drop cleanly into `apps/web`.

---

## Disclaimer

Seeded land-holder details, previous land papers, zoning estimates, risk circles, and earthquake catalog entries are **illustrative demo records**. Always verify via **Bhu Bharati / IGRS Telangana**, **TG-bPASS / HMDA / GHMC / DTCP**, **NCS / USGS**, a licensed surveyor, and a property lawyer.
