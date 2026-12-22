import type { LatLngPoint, TelanganaHub } from './types.js';

export const TELANGANA_CENTER: LatLngPoint = {
  latitude: 17.9,
  longitude: 79.15,
};

export const TELANGANA_BOUNDS = {
  south: 15.75,
  west: 77.15,
  north: 20.02,
  east: 81.45,
} as const;

export const EARTHQUAKE_SEARCH_RADIUS_KM = 150.0;

/** Simplified Telangana state outline matching the original Serverpod screening boundary. */
export const TELANGANA_BORDER: ReadonlyArray<[number, number]> = [
  [19.9, 78.32],
  [19.8, 79.1],
  [19.45, 79.88],
  [18.88, 80.22],
  [18.55, 80.78],
  [18.18, 81.12],
  [17.78, 81.32],
  [17.3, 81.08],
  [16.95, 80.72],
  [16.72, 80.22],
  [16.58, 79.68],
  [16.18, 79.18],
  [15.88, 78.52],
  [15.92, 77.95],
  [16.32, 77.42],
  [16.92, 77.32],
  [17.42, 77.26],
  [17.98, 77.36],
  [18.52, 77.62],
  [19.12, 77.82],
  [19.62, 78.02],
];

export const TELANGANA_HUBS: ReadonlyArray<TelanganaHub> = [
  { label: 'Hyderabad (Jubilee Hills)', latitude: 17.4319, longitude: 78.4071, zoom: 13.5 },
  { label: 'Jeedimetla (Industrial)', latitude: 17.511, longitude: 78.456, zoom: 13.5 },
  { label: 'Warangal', latitude: 18.0005, longitude: 79.5582, zoom: 13.5 },
  { label: 'Karimnagar', latitude: 18.4386, longitude: 79.1288, zoom: 13.5 },
  { label: 'Nizamabad', latitude: 18.6725, longitude: 78.0941, zoom: 13.5 },
  { label: 'Bhadrachalam', latitude: 17.6688, longitude: 80.8936, zoom: 12.5 },
  { label: 'Khammam', latitude: 17.2473, longitude: 80.1514, zoom: 13.5 },
  { label: 'Nalgonda', latitude: 17.0575, longitude: 79.2684, zoom: 13.5 },
  { label: 'Adilabad', latitude: 19.6641, longitude: 78.532, zoom: 13.5 },
];

export const EARTH_RADIUS_M = 6371000.0;

export function validateCoordinate(latitude: number, longitude: number): void {
  if (
    !Number.isFinite(latitude) ||
    !Number.isFinite(longitude) ||
    latitude < -90 ||
    latitude > 90 ||
    longitude < -180 ||
    longitude > 180
  ) {
    throw new RangeError('Invalid coordinates');
  }
}

export function haversineM(
  lat1: number,
  lon1: number,
  lat2: number,
  lon2: number,
): number {
  const rad = (deg: number) => (deg * Math.PI) / 180;
  const dLat = rad(lat2 - lat1);
  const dLon = rad(lon2 - lon1);
  const a =
    Math.sin(dLat / 2) ** 2 +
    Math.cos(rad(lat1)) * Math.cos(rad(lat2)) * Math.sin(dLon / 2) ** 2;
  const clamped = Math.min(1, Math.max(0, a));
  return 2 * EARTH_RADIUS_M * Math.asin(Math.sqrt(clamped));
}

/** Orders polygon corners counterclockwise around their centroid to prevent crossing edges. */
export function orderPolygonPoints(raw: ReadonlyArray<LatLngPoint>): LatLngPoint[] {
  if (raw.length < 3) return [...raw];
  const cLat = raw.reduce((acc, p) => acc + p.latitude, 0) / raw.length;
  const cLng = raw.reduce((acc, p) => acc + p.longitude, 0) / raw.length;
  return [...raw].sort((a, b) => {
    const angleA = Math.atan2(a.latitude - cLat, a.longitude - cLng);
    const angleB = Math.atan2(b.latitude - cLat, b.longitude - cLng);
    return angleA - angleB;
  });
}

/** Computes local equirectangular Shoelace area in square meters. */
export function computePolygonAreaSqM(raw: ReadonlyArray<LatLngPoint>): number {
  const ordered = orderPolygonPoints(raw);
  if (ordered.length < 3) return 0;
  const refLat = ordered.reduce((acc, p) => acc + p.latitude, 0) / ordered.length;
  const refLng = ordered.reduce((acc, p) => acc + p.longitude, 0) / ordered.length;
  const cosRef = Math.cos((refLat * Math.PI) / 180);

  const toX = (lng: number) => ((lng - refLng) * Math.PI) / 180 * EARTH_RADIUS_M * cosRef;
  const toY = (lat: number) => ((lat - refLat) * Math.PI) / 180 * EARTH_RADIUS_M;

  let sum = 0;
  for (let i = 0; i < ordered.length; i++) {
    const a = ordered[i];
    const b = ordered[(i + 1) % ordered.length];
    sum += toX(a.longitude) * toY(b.latitude) - toX(b.longitude) * toY(a.latitude);
  }
  return Math.abs(sum) / 2.0;
}

/** Computes polygon perimeter in meters. */
export function computePolygonPerimeterM(raw: ReadonlyArray<LatLngPoint>): number {
  const ordered = orderPolygonPoints(raw);
  if (ordered.length < 2) return 0;
  let total = 0;
  for (let i = 0; i < ordered.length; i++) {
    const a = ordered[i];
    const b = ordered[(i + 1) % ordered.length];
    total += haversineM(a.latitude, a.longitude, b.latitude, b.longitude);
  }
  return total;
}

/** Ray-casting point-in-polygon check where polygon entries are [latitude, longitude]. */
export function pointInPolygon(
  lat: number,
  lng: number,
  polygon: ReadonlyArray<[number, number]>,
): boolean {
  let inside = false;
  for (let i = 0, j = polygon.length - 1; i < polygon.length; j = i++) {
    const [yi, xi] = polygon[i];
    const [yj, xj] = polygon[j];
    const denom = yj - yi === 0 ? 1e-12 : yj - yi;
    const intersect = yi > lat !== yj > lat && lng < ((xj - xi) * (lat - yi)) / denom + xi;
    if (intersect) inside = !inside;
  }
  return inside;
}

/** Generates a ~44m x 40m sample plot around a center coordinate. */
export function sampleParcelAround(
  center: LatLngPoint,
  halfLat = 0.00018,
  halfLng = 0.00022,
): LatLngPoint[] {
  return [
    { latitude: center.latitude + halfLat, longitude: center.longitude - halfLng },
    { latitude: center.latitude + halfLat, longitude: center.longitude + halfLng },
    { latitude: center.latitude - halfLat, longitude: center.longitude + halfLng },
    { latitude: center.latitude - halfLat, longitude: center.longitude - halfLng },
  ];
}

/** Builds a circle polygon approximation for MapLibre 3D GeoJSON extrusion layers. */
export function buildCirclePolygonLngLat(
  lat: number,
  lng: number,
  radiusM: number,
  segments = 36,
): Array<[number, number]> {
  const coords: Array<[number, number]> = [];
  const dLat = radiusM / EARTH_RADIUS_M;
  const dLng = dLat / Math.cos((lat * Math.PI) / 180);
  for (let i = 0; i <= segments; i++) {
    const theta = (i / segments) * Math.PI * 2;
    const pLat = lat + (dLat * Math.sin(theta) * 180) / Math.PI;
    const pLng = lng + (dLng * Math.cos(theta) * 180) / Math.PI;
    coords.push([pLng, pLat]);
  }
  return coords;
}
