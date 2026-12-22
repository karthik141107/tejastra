import assert from 'node:assert/strict';
import test, { describe } from 'node:test';

import { buildApp } from './server.js';
import { MemoryRepository } from './repository.js';

async function createTestServer() {
  const repo = new MemoryRepository();
  const app = await buildApp({ repository: repo, logger: false });
  return { app, repo };
}

describe('LandPast API (ported 15 original scenarios + concurrency checks)', () => {
  test('seeds Telangana datasets once idempotently', async () => {
    const { app, repo } = await createTestServer();
    try {
      await repo.init();
      await repo.init();
      const dataset = await repo.getDataset();
      assert.equal(dataset.riskFeatures.length, 22);
      assert.equal(dataset.sampleParcels.length, 9);
      assert.equal(dataset.landPapers.length, 27);
      assert.equal(dataset.earthquakes.length, 11);
    } finally {
      await app.close();
    }
  });

  test('check inside Hussain Sagar returns waterScore 95 and overallScore 76', async () => {
    const { app } = await createTestServer();
    try {
      const res = await app.inject({
        method: 'POST',
        url: '/api/check',
        payload: { latitude: 17.4239, longitude: 78.4738 },
      });
      assert.equal(res.statusCode, 200);
      const report = res.json();
      assert.equal(report.waterScore, 95);
      assert.equal(report.overallScore, 76);
      assert.equal(report.verdict, 'Avoid until verified');
      assert.ok(report.flags.length > 0);
      assert.equal(report.flags[0].category, 'waterBody');
      assert.equal(report.flags[0].source, 'Demo seed: approximate');
      assert.ok(report.checklist.some((c: string) => c.includes('official lake boundary')));
    } finally {
      await app.close();
    }
  });

  test('check inside Hussain Sagar buffer zone returns waterScore 75 and overallScore 60', async () => {
    const { app } = await createTestServer();
    try {
      const res = await app.inject({
        method: 'POST',
        url: '/api/check',
        payload: { latitude: 17.4239 + 0.015, longitude: 78.4738 },
      });
      assert.equal(res.statusCode, 200);
      const report = res.json();
      assert.equal(report.waterScore, 75);
      assert.equal(report.overallScore, 60);
      assert.equal(report.verdict, 'High risk');
    } finally {
      await app.close();
    }
  });

  test('check outside pilot coverage returns Low risk with coverage warning', async () => {
    const { app } = await createTestServer();
    try {
      const res = await app.inject({
        method: 'POST',
        url: '/api/check',
        payload: { latitude: 28.6139, longitude: 77.209 },
      });
      assert.equal(res.statusCode, 200);
      const report = res.json();
      assert.equal(report.overallScore, 0);
      assert.equal(report.verdict, 'Low risk');
      assert.equal(report.flags.length, 0);
      assert.ok(report.checklist.some((c: string) => c.includes('outside the pilot coverage')));
    } finally {
      await app.close();
    }
  });

  test('check rejects invalid coordinates with 400', async () => {
    const { app } = await createTestServer();
    try {
      const r1 = await app.inject({
        method: 'POST',
        url: '/api/check',
        payload: { latitude: 95, longitude: 78 },
      });
      assert.equal(r1.statusCode, 400);
      const r2 = await app.inject({
        method: 'POST',
        url: '/api/check',
        payload: { latitude: 17, longitude: 190 },
      });
      assert.equal(r2.statusCode, 400);
    } finally {
      await app.close();
    }
  });

  test('getMapOverview returns all seeded layers with cache header', async () => {
    const { app } = await createTestServer();
    try {
      const res = await app.inject({ method: 'GET', url: '/api/map-overview' });
      assert.equal(res.statusCode, 200);
      assert.ok(String(res.headers['cache-control'] ?? '').includes('max-age=60'));
      const data = res.json();
      assert.equal(data.riskFeatures.length, 22);
      assert.equal(data.sampleParcels.length, 9);
      assert.equal(data.earthquakes.length, 11);
    } finally {
      await app.close();
    }
  });

  test('4-point Jubilee Hills parcel (zig-zag order) returns full dossier', async () => {
    const { app } = await createTestServer();
    try {
      const res = await app.inject({
        method: 'POST',
        url: '/api/check-parcel',
        payload: {
          points: [
            { latitude: 17.4321, longitude: 78.4069 },
            { latitude: 17.4317, longitude: 78.4073 },
            { latitude: 17.4321, longitude: 78.4073 },
            { latitude: 17.4317, longitude: 78.4069 },
          ],
        },
      });
      assert.equal(res.statusCode, 200);
      const report = res.json();
      assert.equal(report.withinTelangana, true);
      assert.equal(report.exactRecordMatch, true);
      assert.equal(report.districtEstimate, 'Hyderabad');
      assert.ok(report.areaSqM > 1500);
      assert.ok(report.perimeterM > 150);
      assert.ok(report.permittedFloors > 0);
      assert.equal(report.papers.length, 3);
      assert.ok(report.historyEvents.length > 0);
      assert.ok(report.earthquakeCount >= 1);
      assert.ok(report.currentHolderName.includes('Illustrative'));
    } finally {
      await app.close();
    }
  });

  test('4-point Bhadrachalam parcel reports Seismic Zone III and M5.7 event', async () => {
    const { app } = await createTestServer();
    try {
      const res = await app.inject({
        method: 'POST',
        url: '/api/check-parcel',
        payload: {
          points: [
            { latitude: 17.669, longitude: 80.8934 },
            { latitude: 17.669, longitude: 80.8938 },
            { latitude: 17.6686, longitude: 80.8938 },
            { latitude: 17.6686, longitude: 80.8934 },
          ],
        },
      });
      assert.equal(res.statusCode, 200);
      const report = res.json();
      assert.equal(report.withinTelangana, true);
      assert.ok(report.seismicZone.includes('Zone III'));
      assert.ok(report.maxEarthquakeMagnitude >= 5.7);
    } finally {
      await app.close();
    }
  });

  test('4-point Osman Sagar parcel flags waterBody and restricts floors to 0', async () => {
    const { app } = await createTestServer();
    try {
      const res = await app.inject({
        method: 'POST',
        url: '/api/check-parcel',
        payload: {
          points: [
            { latitude: 17.386, longitude: 78.298 },
            { latitude: 17.376, longitude: 78.308 },
            { latitude: 17.369, longitude: 78.292 },
            { latitude: 17.381, longitude: 78.287 },
          ],
        },
      });
      assert.equal(res.statusCode, 200);
      const report = res.json();
      assert.equal(report.riskReport.waterScore, 95);
      assert.equal(report.riskReport.overallScore, 76);
      assert.equal(report.riskReport.verdict, 'Avoid until verified');
      assert.equal(report.permittedFloors, 0);
      assert.ok(report.riskReport.flags.some((f: { title: string }) => f.title.includes('Osman Sagar')));
    } finally {
      await app.close();
    }
  });

  test('4-point Hussain Sagar parcel restricts permitted floors to 0', async () => {
    const { app } = await createTestServer();
    try {
      const res = await app.inject({
        method: 'POST',
        url: '/api/check-parcel',
        payload: {
          points: [
            { latitude: 17.4241, longitude: 78.4736 },
            { latitude: 17.4241, longitude: 78.474 },
            { latitude: 17.4237, longitude: 78.474 },
            { latitude: 17.4237, longitude: 78.4736 },
          ],
        },
      });
      assert.equal(res.statusCode, 200);
      const report = res.json();
      assert.equal(report.riskReport.waterScore, 95);
      assert.equal(report.permittedFloors, 0);
    } finally {
      await app.close();
    }
  });

  test('check-parcel without 4 points returns 400', async () => {
    const { app } = await createTestServer();
    try {
      const res = await app.inject({
        method: 'POST',
        url: '/api/check-parcel',
        payload: {
          points: [
            { latitude: 17.4, longitude: 78.4 },
            { latitude: 17.41, longitude: 78.4 },
            { latitude: 17.41, longitude: 78.41 },
          ],
        },
      });
      assert.equal(res.statusCode, 400);
    } finally {
      await app.close();
    }
  });

  test('4-point parcel outside Telangana marks withinTelangana false', async () => {
    const { app } = await createTestServer();
    try {
      const res = await app.inject({
        method: 'POST',
        url: '/api/check-parcel',
        payload: {
          points: [
            { latitude: 28.614, longitude: 77.2088 },
            { latitude: 28.614, longitude: 77.2092 },
            { latitude: 28.6138, longitude: 77.2092 },
            { latitude: 28.6138, longitude: 77.2088 },
          ],
        },
      });
      assert.equal(res.statusCode, 200);
      const report = res.json();
      assert.equal(report.withinTelangana, false);
      assert.equal(report.exactRecordMatch, false);
    } finally {
      await app.close();
    }
  });

  test('valid community report trims note and saves row', async () => {
    const { app, repo } = await createTestServer();
    try {
      const res = await app.inject({
        method: 'POST',
        url: '/api/reports',
        payload: {
          type: 'flood',
          note: '  Road floods after heavy rain  ',
          latitude: 17.385,
          longitude: 78.4867,
        },
      });
      assert.equal(res.statusCode, 201);
      const rows = await repo.listCommunityReports();
      assert.equal(rows.length, 1);
      assert.equal(rows[0].note, 'Road floods after heavy rain');
      assert.equal(rows[0].type, 'flood');
    } finally {
      await app.close();
    }
  });

  test('rejects empty, oversized note, or bad coordinates on community report', async () => {
    const { app } = await createTestServer();
    try {
      const empty = await app.inject({
        method: 'POST',
        url: '/api/reports',
        payload: { type: 'flood', note: '   ', latitude: 17.385, longitude: 78.4867 },
      });
      assert.equal(empty.statusCode, 400);

      const oversized = await app.inject({
        method: 'POST',
        url: '/api/reports',
        payload: { type: 'landfill', note: 'a'.repeat(501), latitude: 17.385, longitude: 78.4867 },
      });
      assert.equal(oversized.statusCode, 400);

      const badCoord = await app.inject({
        method: 'POST',
        url: '/api/reports',
        payload: { type: 'industrial', note: 'Old factory', latitude: -91, longitude: 78.4867 },
      });
      assert.equal(badCoord.statusCode, 400);
    } finally {
      await app.close();
    }
  });

  test('handles 50 concurrent check-parcel requests quickly without errors', async () => {
    const { app } = await createTestServer();
    try {
      const results = await Promise.all(
        Array.from({ length: 50 }, () =>
          app.inject({
            method: 'POST',
            url: '/api/check-parcel',
            payload: {
              points: [
                { latitude: 17.386, longitude: 78.298 },
                { latitude: 17.376, longitude: 78.308 },
                { latitude: 17.369, longitude: 78.292 },
                { latitude: 17.381, longitude: 78.287 },
              ],
            },
          }),
        ),
      );
      for (const r of results) {
        assert.equal(r.statusCode, 200);
        assert.equal(r.json().permittedFloors, 0);
      }
    } finally {
      await app.close();
    }
  });
});
