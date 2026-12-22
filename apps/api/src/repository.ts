import type {
  CommunityReport,
  EarthquakeEvent,
  FeatureType,
  LandPaper,
  ParcelRecord,
  RiskFeature,
  ScreeningDataset,
} from '@landpast/core';
import { createSeedDataset } from '@landpast/core';
import pg from 'pg';

const { Pool } = pg;

export interface LandPastRepository {
  readonly mode: 'postgres' | 'memory';
  init(): Promise<void>;
  getDataset(): Promise<ScreeningDataset>;
  addCommunityReport(report: Omit<CommunityReport, 'id'>): Promise<CommunityReport>;
  getCommunityReportsCount(): Promise<number>;
  listCommunityReports(limit?: number): Promise<CommunityReport[]>;
  close(): Promise<void>;
}

/** Zero-config high-speed in-memory repository (used in tests and local dev without Postgres). */
export class MemoryRepository implements LandPastRepository {
  readonly mode = 'memory' as const;
  private dataset: ScreeningDataset = {
    riskFeatures: [],
    sampleParcels: [],
    landPapers: [],
    earthquakes: [],
  };
  private reports: CommunityReport[] = [];
  private nextReportId = 1;

  async init(): Promise<void> {
    if (this.dataset.riskFeatures.length === 0) {
      this.dataset = createSeedDataset();
    }
  }

  async getDataset(): Promise<ScreeningDataset> {
    return this.dataset;
  }

  async addCommunityReport(report: Omit<CommunityReport, 'id'>): Promise<CommunityReport> {
    const created: CommunityReport = {
      id: this.nextReportId++,
      type: report.type,
      note: report.note,
      latitude: report.latitude,
      longitude: report.longitude,
      createdAt: report.createdAt,
    };
    this.reports.push(created);
    return created;
  }

  async getCommunityReportsCount(): Promise<number> {
    return this.reports.length;
  }

  async listCommunityReports(limit = 50): Promise<CommunityReport[]> {
    return this.reports.slice(-limit).reverse();
  }

  async close(): Promise<void> {
    // No-op for memory repository.
  }
}

/** Production PostgreSQL / PostGIS repository with connection pooling & idempotent seeding. */
export class PostgresRepository implements LandPastRepository {
  readonly mode = 'postgres' as const;
  private pool: pg.Pool;
  private datasetCache: { value: ScreeningDataset; expiresAt: number } | null = null;
  private readonly cacheTtlMs: number;

  constructor(databaseUrl: string, cacheTtlMs = 60_000) {
    this.pool = new Pool({
      connectionString: databaseUrl,
      max: Number(process.env.PG_POOL_MAX ?? 25),
      idleTimeoutMillis: 30_000,
      connectionTimeoutMillis: 5_000,
    });
    this.cacheTtlMs = cacheTtlMs;
  }

  async init(): Promise<void> {
    const client = await this.pool.connect();
    try {
      await client.query(`
        CREATE TABLE IF NOT EXISTS risk_feature (
          id SERIAL PRIMARY KEY,
          type TEXT NOT NULL,
          name TEXT NOT NULL UNIQUE,
          latitude DOUBLE PRECISION NOT NULL,
          longitude DOUBLE PRECISION NOT NULL,
          radius_m DOUBLE PRECISION NOT NULL,
          buffer_m DOUBLE PRECISION NOT NULL,
          source TEXT NOT NULL,
          confidence DOUBLE PRECISION NOT NULL,
          height DOUBLE PRECISION
        );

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
          data_source TEXT NOT NULL
        );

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

        CREATE TABLE IF NOT EXISTS earthquake_event (
          id SERIAL PRIMARY KEY,
          event_date TIMESTAMPTZ NOT NULL,
          magnitude DOUBLE PRECISION NOT NULL,
          depth_km DOUBLE PRECISION NOT NULL,
          latitude DOUBLE PRECISION NOT NULL,
          longitude DOUBLE PRECISION NOT NULL,
          location_name TEXT NOT NULL,
          source TEXT NOT NULL
        );

        CREATE TABLE IF NOT EXISTS community_report (
          id SERIAL PRIMARY KEY,
          type TEXT NOT NULL,
          note TEXT NOT NULL,
          latitude DOUBLE PRECISION NOT NULL,
          longitude DOUBLE PRECISION NOT NULL,
          created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
        );
      `);

      const seed = createSeedDataset();

      // Name-based idempotent seeding for risk_feature (preserves Osman Sagar fix on upgrades).
      for (const f of seed.riskFeatures) {
        await client.query(
          `INSERT INTO risk_feature (type, name, latitude, longitude, radius_m, buffer_m, source, confidence, height)
           VALUES ($1,$2,$3,$4,$5,$6,$7,$8,$9)
           ON CONFLICT (name) DO NOTHING`,
          [f.type, f.name, f.latitude, f.longitude, f.radiusM, f.bufferM, f.source, f.confidence, f.height ?? null],
        );
      }

      const parcelCount = await client.query<{ count: string }>('SELECT COUNT(*)::text AS count FROM parcel_record');
      if (Number(parcelCount.rows[0]?.count ?? 0) === 0) {
        const seedIdToDbId = new Map<number, number>();
        for (const p of seed.sampleParcels) {
          const inserted = await client.query<{ id: number }>(
            `INSERT INTO parcel_record (
              survey_no, district, mandal, village, latitude, longitude, radius_m,
              zone, authority, permitted_floors, max_height_m, floor_guidance,
              road_width_m, fsi_note, soil_type, groundwater_note, seismic_zone,
              current_holder_name, ownership_type, khata_no, land_classification,
              mutation_status, extent_label, history_summary, data_source
            ) VALUES (
              $1,$2,$3,$4,$5,$6,$7,$8,$9,$10,$11,$12,$13,$14,$15,$16,$17,$18,$19,$20,$21,$22,$23,$24,$25
            ) RETURNING id`,
            [
              p.surveyNo, p.district, p.mandal, p.village, p.latitude, p.longitude, p.radiusM,
              p.zone, p.authority, p.permittedFloors, p.maxHeightM, p.floorGuidance,
              p.roadWidthM, p.fsiNote, p.soilType, p.groundwaterNote, p.seismicZone,
              p.currentHolderName, p.ownershipType, p.khataNo, p.landClassification,
              p.mutationStatus, p.extentLabel, p.historySummary, p.dataSource,
            ],
          );
          seedIdToDbId.set(p.id, inserted.rows[0].id);
        }

        for (const paper of seed.landPapers) {
          const dbParcelId = seedIdToDbId.get(paper.parcelId);
          if (!dbParcelId) continue;
          await client.query(
            `INSERT INTO land_paper (parcel_id, year, document_no, document_type, summary, from_party, to_party, status, source)
             VALUES ($1,$2,$3,$4,$5,$6,$7,$8,$9)`,
            [
              dbParcelId, paper.year, paper.documentNo, paper.documentType,
              paper.summary, paper.fromParty, paper.toParty, paper.status, paper.source,
            ],
          );
        }
      }

      const quakeCount = await client.query<{ count: string }>('SELECT COUNT(*)::text AS count FROM earthquake_event');
      if (Number(quakeCount.rows[0]?.count ?? 0) === 0) {
        for (const q of seed.earthquakes) {
          await client.query(
            `INSERT INTO earthquake_event (event_date, magnitude, depth_km, latitude, longitude, location_name, source)
             VALUES ($1,$2,$3,$4,$5,$6,$7)`,
            [q.eventDate, q.magnitude, q.depthKm, q.latitude, q.longitude, q.locationName, q.source],
          );
        }
      }
    } finally {
      client.release();
    }
  }

  async getDataset(): Promise<ScreeningDataset> {
    if (this.datasetCache && this.datasetCache.expiresAt > Date.now()) {
      return this.datasetCache.value;
    }

    const [featuresRes, parcelsRes, papersRes, quakesRes] = await Promise.all([
      this.pool.query('SELECT * FROM risk_feature ORDER BY id ASC'),
      this.pool.query('SELECT * FROM parcel_record ORDER BY id ASC'),
      this.pool.query('SELECT * FROM land_paper ORDER BY year ASC, id ASC'),
      this.pool.query('SELECT * FROM earthquake_event ORDER BY event_date DESC'),
    ]);

    const riskFeatures: RiskFeature[] = featuresRes.rows.map((r) => ({
      id: r.id,
      type: r.type as FeatureType,
      name: r.name,
      latitude: r.latitude,
      longitude: r.longitude,
      radiusM: r.radius_m,
      bufferM: r.buffer_m,
      source: r.source,
      confidence: r.confidence,
      height: r.height ?? undefined,
    }));

    const sampleParcels: ParcelRecord[] = parcelsRes.rows.map((r) => ({
      id: r.id,
      surveyNo: r.survey_no,
      district: r.district,
      mandal: r.mandal,
      village: r.village,
      latitude: r.latitude,
      longitude: r.longitude,
      radiusM: r.radius_m,
      zone: r.zone,
      authority: r.authority,
      permittedFloors: r.permitted_floors,
      maxHeightM: r.max_height_m,
      floorGuidance: r.floor_guidance,
      roadWidthM: r.road_width_m,
      fsiNote: r.fsi_note,
      soilType: r.soil_type,
      groundwaterNote: r.groundwater_note,
      seismicZone: r.seismic_zone,
      currentHolderName: r.current_holder_name,
      ownershipType: r.ownership_type,
      khataNo: r.khata_no,
      landClassification: r.land_classification,
      mutationStatus: r.mutation_status,
      extentLabel: r.extent_label,
      historySummary: r.history_summary,
      dataSource: r.data_source,
    }));

    const landPapers: LandPaper[] = papersRes.rows.map((r) => ({
      id: r.id,
      parcelId: r.parcel_id,
      year: r.year,
      documentNo: r.document_no,
      documentType: r.document_type,
      summary: r.summary,
      fromParty: r.from_party,
      toParty: r.to_party,
      status: r.status,
      source: r.source,
    }));

    const earthquakes: EarthquakeEvent[] = quakesRes.rows.map((r) => ({
      id: r.id,
      eventDate: new Date(r.event_date).toISOString(),
      magnitude: r.magnitude,
      depthKm: r.depth_km,
      latitude: r.latitude,
      longitude: r.longitude,
      locationName: r.location_name,
      source: r.source,
    }));

    const dataset: ScreeningDataset = { riskFeatures, sampleParcels, landPapers, earthquakes };
    this.datasetCache = { value: dataset, expiresAt: Date.now() + this.cacheTtlMs };
    return dataset;
  }

  async addCommunityReport(report: Omit<CommunityReport, 'id'>): Promise<CommunityReport> {
    const res = await this.pool.query(
      `INSERT INTO community_report (type, note, latitude, longitude, created_at)
       VALUES ($1,$2,$3,$4,$5)
       RETURNING id, type, note, latitude, longitude, created_at`,
      [report.type, report.note, report.latitude, report.longitude, report.createdAt],
    );
    const r = res.rows[0];
    return {
      id: r.id,
      type: r.type as FeatureType,
      note: r.note,
      latitude: r.latitude,
      longitude: r.longitude,
      createdAt: new Date(r.created_at).toISOString(),
    };
  }

  async getCommunityReportsCount(): Promise<number> {
    const res = await this.pool.query<{ count: string }>('SELECT COUNT(*)::text AS count FROM community_report');
    return Number(res.rows[0]?.count ?? 0);
  }

  async listCommunityReports(limit = 50): Promise<CommunityReport[]> {
    const res = await this.pool.query(
      'SELECT id, type, note, latitude, longitude, created_at FROM community_report ORDER BY created_at DESC LIMIT $1',
      [limit],
    );
    return res.rows.map((r) => ({
      id: r.id,
      type: r.type as FeatureType,
      note: r.note,
      latitude: r.latitude,
      longitude: r.longitude,
      createdAt: new Date(r.created_at).toISOString(),
    }));
  }

  async close(): Promise<void> {
    await this.pool.end();
  }
}

export function createRepository(): LandPastRepository {
  const databaseUrl = process.env.DATABASE_URL?.trim();
  if (databaseUrl) {
    return new PostgresRepository(databaseUrl);
  }
  return new MemoryRepository();
}
