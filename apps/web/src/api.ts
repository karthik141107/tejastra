import {
  buildOverpassWaterQuery,
  buildParcelReport,
  createSeedDataset,
  evaluateParcelRisk,
  orderPolygonPoints,
  parseOverpassWaterFlags,
  type CommunityReport,
  type FeatureType,
  type Flag,
  type LatLngPoint,
  type MapOverview,
  type ParcelReport,
} from '@landpast/core';

const API_BASE = (import.meta.env.VITE_API_URL as string | undefined)?.replace(/\/+$/, '') ?? '';
const LOCAL_REPORTS_KEY = 'landpast_community_reports_v1';

const localDataset = createSeedDataset();

function readLocalReports(): CommunityReport[] {
  try {
    const raw = localStorage.getItem(LOCAL_REPORTS_KEY);
    if (!raw) return [];
    const parsed = JSON.parse(raw);
    return Array.isArray(parsed) ? parsed : [];
  } catch {
    return [];
  }
}

function saveLocalReport(report: CommunityReport): void {
  try {
    const existing = readLocalReports();
    existing.unshift(report);
    localStorage.setItem(LOCAL_REPORTS_KEY, JSON.stringify(existing.slice(0, 100)));
  } catch {
    // Ignore storage quota errors in private browsing.
  }
}

async function fetchJsonWithTimeout<T>(url: string, init?: RequestInit, timeoutMs = 6000): Promise<T> {
  const controller = new AbortController();
  const timer = setTimeout(() => controller.abort(), timeoutMs);
  try {
    const res = await fetch(url, { ...init, signal: controller.signal });
    if (!res.ok) {
      const text = await res.text().catch(() => '');
      throw new Error(text || `HTTP ${res.status}`);
    }
    return (await res.json()) as T;
  } finally {
    clearTimeout(timer);
  }
}

/** Browser-side Overpass fallback for standalone GitHub Pages static mode. */
async function lookupBrowserOverpassWater(
  ordered: LatLngPoint[],
  centroidLat: number,
  centroidLng: number,
  existingFlags: Flag[],
): Promise<{ flags: Flag[]; checked: boolean }> {
  if (existingFlags.some((f) => f.category === 'waterBody' && f.severity >= 95)) {
    return { flags: [], checked: false };
  }
  const query = buildOverpassWaterQuery(ordered);
  const controller = new AbortController();
  const timer = setTimeout(() => controller.abort(), 4500);
  try {
    const res = await fetch('https://overpass-api.de/api/interpreter', {
      method: 'POST',
      headers: { 'Content-Type': 'application/x-www-form-urlencoded; charset=utf-8' },
      body: `data=${encodeURIComponent(query)}`,
      signal: controller.signal,
    });
    if (!res.ok) return { flags: [], checked: false };
    const payload = await res.json();
    return {
      flags: parseOverpassWaterFlags(payload, ordered, centroidLat, centroidLng),
      checked: true,
    };
  } catch {
    return { flags: [], checked: false };
  } finally {
    clearTimeout(timer);
  }
}

/** Uses the Fastify API when reachable; cleanly falls back to shared @landpast/core on GitHub Pages. */
function apiUrl(path: string): string {
  return API_BASE ? `${API_BASE}${path}` : path;
}

export async function fetchMapOverview(): Promise<{ data: MapOverview; mode: 'live-api' | 'edge-local' }> {
  // On GitHub Pages without a configured VITE_API_URL, skip the failing relative /api request.
  const hasBackend = Boolean(API_BASE) || !window.location.hostname.endsWith('github.io');
  if (hasBackend) {
    try {
      const data = await fetchJsonWithTimeout<MapOverview>(apiUrl('/api/map-overview'), undefined, 4500);
      return { data, mode: 'live-api' };
    } catch {
      // Fall back to embedded shared dataset so the map always renders cleanly.
    }
  }
  return {
    mode: 'edge-local',
    data: {
      riskFeatures: localDataset.riskFeatures,
      sampleParcels: localDataset.sampleParcels,
      earthquakes: [...localDataset.earthquakes].sort((a, b) => b.eventDate.localeCompare(a.eventDate)),
      communityReportsCount: readLocalReports().length,
    },
  };
}

export async function checkParcel(points: LatLngPoint[]): Promise<ParcelReport> {
  if (points.length !== 4) {
    throw new Error('Select exactly 4 corner points');
  }
  const hasBackend = Boolean(API_BASE) || !window.location.hostname.endsWith('github.io');
  if (hasBackend) {
    try {
      return await fetchJsonWithTimeout<ParcelReport>(
        apiUrl('/api/check-parcel'),
        {
          method: 'POST',
          headers: { 'Content-Type': 'application/json' },
          body: JSON.stringify({ points }),
        },
        10000,
      );
    } catch {
      // Fall back to shared @landpast/core + live browser Overpass check.
    }
  }

  const ordered = orderPolygonPoints(points);
  const centroidLat = points.reduce((a, p) => a + p.latitude, 0) / 4;
  const centroidLng = points.reduce((a, p) => a + p.longitude, 0) / 4;
  const initialRisk = evaluateParcelRisk(localDataset.riskFeatures, ordered, centroidLat, centroidLng);
  const osm = await lookupBrowserOverpassWater(ordered, centroidLat, centroidLng, initialRisk.flags);

  return buildParcelReport({
    points,
    dataset: localDataset,
    extraOsmFlags: osm.flags,
    dataSourceMode: 'edge-local',
    overpassChecked: osm.checked,
  });
}

export async function submitCommunityReport(params: {
  type: FeatureType;
  note: string;
  latitude: number;
  longitude: number;
}): Promise<{ savedMode: 'live-api' | 'edge-local' }> {
  const note = params.note.trim();
  if (note.length < 1 || note.length > 500) {
    throw new Error('Note must be 1–500 characters.');
  }

  const hasBackend = Boolean(API_BASE) || !window.location.hostname.endsWith('github.io');
  if (hasBackend) {
    try {
      await fetchJsonWithTimeout<CommunityReport>(
        apiUrl('/api/reports'),
        {
          method: 'POST',
          headers: { 'Content-Type': 'application/json' },
          body: JSON.stringify({ ...params, note }),
        },
        6000,
      );
      return { savedMode: 'live-api' };
    } catch {
      // Fall back to local persistence on static hosting / offline mode.
    }
  }

  saveLocalReport({
    type: params.type,
    note,
    latitude: params.latitude,
    longitude: params.longitude,
    createdAt: new Date().toISOString(),
  });
  return { savedMode: 'edge-local' };
}
