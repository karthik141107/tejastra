import compress from '@fastify/compress';
import cors from '@fastify/cors';
import rateLimit from '@fastify/rate-limit';
import {
  buildParcelReport,
  evaluateParcelRisk,
  evaluatePointRisk,
  orderPolygonPoints,
  type MapOverview,
} from '@landpast/core';
import Fastify, { type FastifyInstance } from 'fastify';
import { z } from 'zod';

import { OverpassWaterService } from './overpass.js';
import { createRepository, type LandPastRepository } from './repository.js';

const CoordinateSchema = z.object({
  latitude: z.number().finite().min(-90).max(90),
  longitude: z.number().finite().min(-180).max(180),
});

const CheckParcelSchema = z.object({
  points: z.array(CoordinateSchema).length(4, 'Select exactly 4 corner points'),
});

const SubmitReportSchema = z.object({
  type: z.enum(['waterBody', 'flood', 'industrial', 'landfill']),
  note: z
    .string()
    .transform((v) => v.trim())
    .refine((v) => v.length >= 1 && v.length <= 500, 'Note must be 1-500 characters'),
  latitude: z.number().finite().min(-90).max(90),
  longitude: z.number().finite().min(-180).max(180),
});

export interface BuildAppOptions {
  repository?: LandPastRepository;
  overpass?: OverpassWaterService;
  logger?: boolean;
}

export async function buildApp(options: BuildAppOptions = {}): Promise<FastifyInstance> {
  const repository = options.repository ?? createRepository();
  const overpass = options.overpass ?? new OverpassWaterService();

  await repository.init();

  const app = Fastify({
    logger: options.logger ?? process.env.NODE_ENV !== 'test',
    trustProxy: true,
    bodyLimit: 64 * 1024,
  });

  await app.register(cors, {
    origin: process.env.CORS_ORIGIN ? process.env.CORS_ORIGIN.split(',') : true,
    methods: ['GET', 'POST', 'OPTIONS'],
  });
  await app.register(compress, { global: true, threshold: 1024 });
  await app.register(rateLimit, {
    max: Number(process.env.RATE_LIMIT_MAX ?? 180),
    timeWindow: '1 minute',
  });

  app.addHook('onClose', async () => {
    await repository.close();
  });

  app.get('/health', async () => ({
    status: 'ok',
    storage: repository.mode,
    timestamp: new Date().toISOString(),
  }));

  app.get('/api/map-overview', async (_req, reply) => {
    const [dataset, communityReportsCount] = await Promise.all([
      repository.getDataset(),
      repository.getCommunityReportsCount(),
    ]);
    const earthquakes = [...dataset.earthquakes].sort((a, b) =>
      b.eventDate.localeCompare(a.eventDate),
    );
    const payload: MapOverview = {
      riskFeatures: dataset.riskFeatures,
      sampleParcels: dataset.sampleParcels,
      earthquakes,
      communityReportsCount,
    };
    reply.header('Cache-Control', 'public, max-age=60, stale-while-revalidate=300');
    return payload;
  });

  app.post('/api/check', async (req, reply) => {
    const parsed = CoordinateSchema.safeParse(req.body);
    if (!parsed.success) {
      return reply.code(400).send({
        error: 'Invalid coordinates',
        details: parsed.error.flatten(),
      });
    }
    const dataset = await repository.getDataset();
    return evaluatePointRisk(dataset.riskFeatures, parsed.data.latitude, parsed.data.longitude);
  });

  app.post('/api/check-parcel', async (req, reply) => {
    const parsed = CheckParcelSchema.safeParse(req.body);
    if (!parsed.success) {
      return reply.code(400).send({
        error: parsed.error.issues[0]?.message ?? 'Invalid parcel points',
        details: parsed.error.flatten(),
      });
    }

    const { points } = parsed.data;
    const dataset = await repository.getDataset();
    const centroidLat = points.reduce((a, p) => a + p.latitude, 0) / 4;
    const centroidLng = points.reduce((a, p) => a + p.longitude, 0) / 4;
    const ordered = orderPolygonPoints(points);
    const initialRisk = evaluateParcelRisk(dataset.riskFeatures, ordered, centroidLat, centroidLng);

    const osmResult = await overpass.lookup({
      ordered,
      centroidLat,
      centroidLng,
      existingFlags: initialRisk.flags,
    });

    return buildParcelReport({
      points,
      dataset,
      extraOsmFlags: osmResult.flags,
      dataSourceMode: 'live-api',
      overpassChecked: osmResult.checked,
    });
  });

  app.post('/api/reports', async (req, reply) => {
    const parsed = SubmitReportSchema.safeParse(req.body);
    if (!parsed.success) {
      return reply.code(400).send({
        error: parsed.error.issues[0]?.message ?? 'Invalid community report',
        details: parsed.error.flatten(),
      });
    }

    const saved = await repository.addCommunityReport({
      type: parsed.data.type,
      note: parsed.data.note,
      latitude: parsed.data.latitude,
      longitude: parsed.data.longitude,
      createdAt: new Date().toISOString(),
    });
    return reply.code(201).send(saved);
  });

  app.get('/api/reports', async (req) => {
    const limitRaw = Number((req.query as { limit?: string }).limit ?? 50);
    const limit = Number.isFinite(limitRaw) ? Math.min(Math.max(1, Math.round(limitRaw)), 200) : 50;
    const items = await repository.listCommunityReports(limit);
    return { items, count: items.length };
  });

  return app;
}

const isEntrypoint =
  process.argv[1] !== undefined &&
  import.meta.url.endsWith(process.argv[1].replace(/\\/g, '/').split('/').pop() ?? '__never__');

if (isEntrypoint) {
  const port = Number(process.env.PORT ?? 8080);
  const host = process.env.HOST ?? '0.0.0.0';
  const app = await buildApp();
  await app.listen({ port, host });
  app.log.info(`LandPast API listening on http://${host}:${port}`);
}
