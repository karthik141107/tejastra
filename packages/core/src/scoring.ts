import {
  EARTHQUAKE_SEARCH_RADIUS_KM,
  TELANGANA_BORDER,
  computePolygonAreaSqM,
  computePolygonPerimeterM,
  haversineM,
  orderPolygonPoints,
  pointInPolygon,
  validateCoordinate,
} from './geometry.js';
import type {
  EarthquakeEvent,
  FeatureType,
  Flag,
  LandHistoryEvent,
  LandReport,
  LatLngPoint,
  ParcelRecord,
  ParcelReport,
  RiskFeature,
  ScreeningDataset,
} from './types.js';

export const RISK_SEVERITY: Record<FeatureType, { inside: number; near: number }> = {
  waterBody: { inside: 95, near: 75 },
  flood: { inside: 80, near: 50 },
  industrial: { inside: 70, near: 45 },
  landfill: { inside: 90, near: 55 },
};

export const RISK_WEIGHTS: Record<FeatureType, number> = {
  waterBody: 0.3,
  flood: 0.3,
  industrial: 0.2,
  landfill: 0.2,
};

export function insideTitle(t: FeatureType): string {
  switch (t) {
    case 'waterBody':
      return 'Inside a mapped lake or tank area';
    case 'flood':
      return 'Inside a known flood-prone area';
    case 'industrial':
      return 'Inside a former or current industrial area';
    case 'landfill':
      return 'Inside a dump or landfill area';
  }
}

export function nearTitle(t: FeatureType): string {
  switch (t) {
    case 'waterBody':
      return 'In the buffer zone of a lake or tank';
    case 'flood':
      return 'Close to a known flood-prone area';
    case 'industrial':
      return 'Close to an industrial area';
    case 'landfill':
      return 'Close to a dump or landfill';
  }
}

export function verdictForScore(score: number): string {
  if (score < 25) return 'Low risk';
  if (score < 50) return 'Moderate risk';
  if (score < 75) return 'High risk';
  return 'Avoid until verified';
}

export function buildChecklist(flags: ReadonlyArray<Flag>, covered: boolean): string[] {
  const cats = new Set<FeatureType>(flags.map((f) => f.category));
  const items: string[] = [];
  if (!covered) {
    items.push('This location is outside the pilot coverage area, so the scores are not reliable.');
  }
  items.push(
    'Compare old and new satellite imagery for this plot (20-40 years back).',
    'Ask the seller or builder for the title documents and the land-use classification.',
  );
  if (cats.has('waterBody')) {
    items.push('Check the plot against the official lake boundary, full tank level and buffer zone with the local authority.');
  }
  if (cats.has('flood')) {
    items.push('Ask neighbours about waterlogging in past monsoons and look for water marks on walls.');
  }
  if (cats.has('industrial')) {
    items.push('Ask the pollution control board about past industrial use and get a soil and water test.');
  }
  if (cats.has('landfill')) {
    items.push('Get a geotechnical test, and check for methane risk and uneven settling before buying.');
  }
  items.push(
    'Inspect on site: cracks, uneven floors, damp patches, odd smells, a very high water table.',
    'This report is a screening tool. Verify with a licensed surveyor, a lawyer and a soil test.',
  );
  return items;
}

export function buildLandReport(params: {
  latitude: number;
  longitude: number;
  flags: ReadonlyArray<Flag>;
  covered: boolean;
  now?: Date;
}): LandReport {
  const { latitude, longitude, flags, covered } = params;
  const sub = (t: FeatureType) =>
    flags.filter((x) => x.category === t).reduce((m, x) => Math.max(m, x.severity), 0);

  const waterScore = sub('waterBody');
  const floodScore = sub('flood');
  const industrialScore = sub('industrial');
  const landfillScore = sub('landfill');

  const weighted =
    waterScore * RISK_WEIGHTS.waterBody +
    floodScore * RISK_WEIGHTS.flood +
    industrialScore * RISK_WEIGHTS.industrial +
    landfillScore * RISK_WEIGHTS.landfill;
  const worst = Math.max(waterScore, floodScore, industrialScore, landfillScore);
  // A single severe risk must not be averaged away by clean categories.
  const overallScore = Math.round(Math.max(weighted, worst * 0.8));

  const sortedFlags = [...flags].sort((a, b) => b.severity - a.severity);

  return {
    latitude,
    longitude,
    overallScore,
    verdict: verdictForScore(overallScore),
    waterScore,
    floodScore,
    industrialScore,
    landfillScore,
    flags: sortedFlags,
    checklist: buildChecklist(sortedFlags, covered),
    generatedAt: (params.now ?? new Date()).toISOString(),
  };
}

export function evaluatePointRisk(
  features: ReadonlyArray<RiskFeature>,
  latitude: number,
  longitude: number,
): LandReport {
  validateCoordinate(latitude, longitude);
  const flags: Flag[] = [];
  let anyNearby = false;

  for (const f of features) {
    const d = haversineM(latitude, longitude, f.latitude, f.longitude);
    if (d <= 30000) anyNearby = true;

    const sev = RISK_SEVERITY[f.type];
    let severity: number;
    let title: string;
    if (d <= f.radiusM) {
      severity = sev.inside;
      title = insideTitle(f.type);
    } else if (d <= f.radiusM + f.bufferM) {
      severity = sev.near;
      title = nearTitle(f.type);
    } else {
      continue;
    }

    flags.push({
      category: f.type,
      title: `${title}: ${f.name}`,
      detail: `About ${Math.round(d)} m from the centre of the mapped area.`,
      distanceM: d,
      severity,
      source: f.source,
      confidence: f.confidence,
    });
  }

  return buildLandReport({ latitude, longitude, flags, covered: anyNearby });
}

export function evaluateParcelRisk(
  features: ReadonlyArray<RiskFeature>,
  ordered: ReadonlyArray<LatLngPoint>,
  centroidLat: number,
  centroidLng: number,
): LandReport {
  const samplePoints: LatLngPoint[] = [
    { latitude: centroidLat, longitude: centroidLng },
    ...ordered,
  ];

  const flags: Flag[] = [];
  let anyNearby = false;

  for (const f of features) {
    let bestDist = Number.POSITIVE_INFINITY;
    for (const p of samplePoints) {
      const d = haversineM(p.latitude, p.longitude, f.latitude, f.longitude);
      if (d < bestDist) bestDist = d;
    }
    if (bestDist <= 30000) anyNearby = true;

    const sev = RISK_SEVERITY[f.type];
    let severity: number;
    let title: string;
    if (bestDist <= f.radiusM) {
      severity = sev.inside;
      title = insideTitle(f.type);
    } else if (bestDist <= f.radiusM + f.bufferM) {
      severity = sev.near;
      title = nearTitle(f.type);
    } else {
      continue;
    }

    flags.push({
      category: f.type,
      title: `${title}: ${f.name}`,
      detail: `About ${Math.round(bestDist)} m from the centre of the mapped area.`,
      distanceM: bestDist,
      severity,
      source: f.source,
      confidence: f.confidence,
    });
  }

  return buildLandReport({
    latitude: centroidLat,
    longitude: centroidLng,
    flags,
    covered: anyNearby,
  });
}

export function estimateFloorsByGO168(params: {
  areaSqM: number;
  baseRoadWidthM: number;
  hasRestrictedFlag: boolean;
  zoneFloorsCap: number;
  zoneHeightCap: number;
}): { floors: number; maxHeightM: number; note: string; setbackNote: string } {
  const { areaSqM, baseRoadWidthM, hasRestrictedFlag, zoneFloorsCap, zoneHeightCap } = params;
  if (hasRestrictedFlag) {
    return {
      floors: 0,
      maxHeightM: 0.0,
      note: 'Selected centroid falls inside or near a lake/tank or landfill screening area. Do not assume buildable floors until FTL/buffer/NOC clearance is obtained.',
      setbackNote: 'Verify statutory lake/nala buffer setbacks with irrigation & municipal authorities.',
    };
  }

  let areaFloors: number;
  let areaHeight: number;
  let setback: string;
  if (areaSqM < 100) {
    areaFloors = 3;
    areaHeight = 10.0;
    setback = 'Small plot: ~1.5m front, ~1.0m rear/side (verify G.O. 168).';
  } else if (areaSqM < 300) {
    areaFloors = 3;
    areaHeight = 10.0;
    setback = 'Typical 100–300 sq.m: ~1.5–2.0m front, ~1.0–1.5m sides/rear.';
  } else if (areaSqM < 500) {
    areaFloors = 4;
    areaHeight = 12.0;
    setback = 'Typical 300–500 sq.m: ~2.0–3.0m front, ~1.5–2.0m sides/rear.';
  } else {
    areaFloors = baseRoadWidthM >= 12 ? 5 : 4;
    areaHeight = baseRoadWidthM >= 12 ? 15.0 : 12.0;
    setback = 'Larger plot (500+ sq.m): ~3.0m+ front, ~2.0–2.5m+ sides/rear; high-rise (>18m) needs fire NOC & 12–24m+ road.';
  }

  const floors = Math.min(areaFloors, Math.max(zoneFloorsCap, 2));
  const maxHeightM = Math.min(areaHeight, Math.max(zoneHeightCap, 10.0));
  return {
    floors,
    maxHeightM,
    note: `Estimated under Telangana G.O.Ms.No. 168 for ~${Math.round(areaSqM)} sq.m plot (illustrative; final sanction via TS-bPASS).`,
    setbackNote: setback,
  };
}

export function estimateSeismicZone(lat: number, lng: number): string {
  // Eastern Telangana / Godavari Rift Valley corridor touches BIS Zone III.
  if (lng >= 80.15 && lat >= 17.1 && lat <= 18.9) {
    return 'Zone III (Moderate damage risk — Godavari Rift Valley)';
  }
  return 'Zone II (Low damage risk — BIS IS 1893)';
}

export function buildOverpassWaterQuery(ordered: ReadonlyArray<LatLngPoint>): string {
  const minLat = Math.min(...ordered.map((p) => p.latitude)) - 0.002;
  const maxLat = Math.max(...ordered.map((p) => p.latitude)) + 0.002;
  const minLng = Math.min(...ordered.map((p) => p.longitude)) - 0.002;
  const maxLng = Math.max(...ordered.map((p) => p.longitude)) + 0.002;
  return (
    `[out:json][timeout:4];(` +
    `way["natural"="water"](${minLat},${minLng},${maxLat},${maxLng});` +
    `relation["natural"="water"](${minLat},${minLng},${maxLat},${maxLng});` +
    `way["landuse"="reservoir"](${minLat},${minLng},${maxLat},${maxLng});` +
    `way["waterway"~"^(riverbank|river|canal)$"](${minLat},${minLng},${maxLat},${maxLng});` +
    `);out tags geom 10;`
  );
}

/** Parses an Overpass API JSON payload and checks whether any water polygon overlaps the 4-point parcel. */
export function parseOverpassWaterFlags(
  payload: unknown,
  ordered: ReadonlyArray<LatLngPoint>,
  centroidLat: number,
  centroidLng: number,
): Flag[] {
  if (!payload || typeof payload !== 'object') return [];
  const elements = (payload as { elements?: unknown }).elements;
  if (!Array.isArray(elements)) return [];

  const parcelPoly: Array<[number, number]> = ordered.map((p) => [p.latitude, p.longitude]);
  const samplePoints: Array<[number, number]> = [[centroidLat, centroidLng], ...parcelPoly];
  const flags: Flag[] = [];
  const seenNames = new Set<string>();

  for (const raw of elements) {
    if (!raw || typeof raw !== 'object') continue;
    const tags = ((raw as { tags?: Record<string, unknown> }).tags ?? {}) as Record<string, unknown>;
    const name = String(tags.name ?? tags.water ?? tags.waterway ?? 'Mapped water body');
    if (seenNames.has(name)) continue;

    const geom = (raw as { geometry?: unknown }).geometry;
    if (!Array.isArray(geom)) continue;
    const waterPts: Array<[number, number]> = [];
    for (const g of geom) {
      if (
        g &&
        typeof g === 'object' &&
        typeof (g as { lat?: unknown }).lat === 'number' &&
        typeof (g as { lon?: unknown }).lon === 'number'
      ) {
        waterPts.push([(g as { lat: number }).lat, (g as { lon: number }).lon]);
      }
    }

    let inside = false;
    if (waterPts.length >= 3) {
      for (const [spLat, spLng] of samplePoints) {
        if (pointInPolygon(spLat, spLng, waterPts)) {
          inside = true;
          break;
        }
      }
    }
    if (!inside) {
      for (const [wpLat, wpLng] of waterPts) {
        if (pointInPolygon(wpLat, wpLng, parcelPoly)) {
          inside = true;
          break;
        }
      }
    }
    if (!inside) continue;

    seenNames.add(name);
    flags.push({
      category: 'waterBody',
      title: `${insideTitle('waterBody')}: ${name}`,
      detail: 'Parcel overlaps a mapped water body polygon in OpenStreetMap.',
      distanceM: 0,
      severity: RISK_SEVERITY.waterBody.inside,
      source: 'OpenStreetMap (live water layer)',
      confidence: 0.85,
    });
    if (flags.length >= 3) break;
  }

  return flags;
}

export function buildParcelReport(params: {
  points: ReadonlyArray<LatLngPoint>;
  dataset: ScreeningDataset;
  extraOsmFlags?: ReadonlyArray<Flag>;
  dataSourceMode?: 'live-api' | 'edge-local';
  overpassChecked?: boolean;
}): ParcelReport {
  const { points, dataset, extraOsmFlags = [], dataSourceMode = 'live-api', overpassChecked = false } = params;
  if (points.length !== 4) {
    throw new RangeError('Select exactly 4 corner points');
  }
  for (const p of points) {
    validateCoordinate(p.latitude, p.longitude);
  }

  const centroidLatitude = points.reduce((a, p) => a + p.latitude, 0) / 4;
  const centroidLongitude = points.reduce((a, p) => a + p.longitude, 0) / 4;
  const ordered = orderPolygonPoints(points);

  const areaSqM = computePolygonAreaSqM(ordered);
  const perimeterM = computePolygonPerimeterM(ordered);
  const areaSqYards = areaSqM * 1.1959900463;
  const areaAcres = areaSqM / 4046.8564224;
  const withinTelangana = pointInPolygon(centroidLatitude, centroidLongitude, TELANGANA_BORDER);

  let riskReport = evaluateParcelRisk(dataset.riskFeatures, ordered, centroidLatitude, centroidLongitude);
  if (extraOsmFlags.length > 0) {
    riskReport = buildLandReport({
      latitude: centroidLatitude,
      longitude: centroidLongitude,
      flags: [...riskReport.flags, ...extraOsmFlags],
      covered: true,
    });
  }

  let nearestParcel: ParcelRecord | undefined;
  let nearestDistM = Number.POSITIVE_INFINITY;
  for (const p of dataset.sampleParcels) {
    const d = haversineM(centroidLatitude, centroidLongitude, p.latitude, p.longitude);
    if (d < nearestDistM) {
      nearestDistM = d;
      nearestParcel = p;
    }
  }

  const exactRecordMatch = Boolean(nearestParcel && nearestDistM <= nearestParcel.radiusM);
  const papers = exactRecordMatch && nearestParcel
    ? dataset.landPapers
        .filter((paper) => paper.parcelId === nearestParcel.id)
        .sort((a, b) => a.year - b.year)
    : [];

  const nearbyQuakes: EarthquakeEvent[] = dataset.earthquakes
    .filter((q) => haversineM(centroidLatitude, centroidLongitude, q.latitude, q.longitude) / 1000 <= EARTHQUAKE_SEARCH_RADIUS_KM)
    .sort((a, b) => b.eventDate.localeCompare(a.eventDate));

  const maxEarthquakeMagnitude = nearbyQuakes.length === 0
    ? 0
    : Math.max(...nearbyQuakes.map((q) => q.magnitude));

  const districtEstimate = nearestParcel && nearestDistM <= 85000
    ? nearestParcel.district
    : withinTelangana
      ? 'Telangana (Unmapped region)'
      : 'Outside Telangana';

  const mandalVillageLabel = exactRecordMatch && nearestParcel
    ? `${nearestParcel.mandal} / ${nearestParcel.village}`
    : `Nearest reference: ${nearestParcel?.village ?? 'N/A'} (${(nearestDistM / 1000).toFixed(1)} km)`;

  const floorEstimate = estimateFloorsByGO168({
    areaSqM,
    baseRoadWidthM: exactRecordMatch && nearestParcel ? nearestParcel.roadWidthM : 9.0,
    hasRestrictedFlag: riskReport.flags.some((f) => f.category === 'waterBody' || f.category === 'landfill'),
    zoneFloorsCap: exactRecordMatch && nearestParcel ? nearestParcel.permittedFloors : 3,
    zoneHeightCap: exactRecordMatch && nearestParcel ? nearestParcel.maxHeightM : 12.0,
  });

  const historyEvents: LandHistoryEvent[] = [];
  for (const paper of papers) {
    historyEvents.push({
      year: paper.year,
      landUse: paper.documentType,
      note: paper.summary,
      source: paper.source,
    });
  }
  if (exactRecordMatch && nearestParcel && historyEvents.length === 0) {
    historyEvents.push({
      year: 2024,
      landUse: nearestParcel.zone,
      note: nearestParcel.historySummary,
      source: nearestParcel.dataSource,
    });
  }
  for (const flag of riskReport.flags) {
    historyEvents.push({
      year: 2026,
      landUse: 'Screening Flag',
      note: `${flag.title} — ${flag.detail}`,
      source: flag.source,
    });
  }
  if (historyEvents.length === 0) {
    historyEvents.push({
      year: 2026,
      landUse: 'No exact parcel history loaded',
      note: 'Verify older land-use records using Google Earth historical imagery, Dharani/Bhu Bharati, and village revenue pahani.',
      source: 'Screening guidance',
    });
  }

  return {
    points: ordered,
    centroidLatitude,
    centroidLongitude,
    areaSqM,
    areaSqYards,
    areaAcres,
    perimeterM,
    withinTelangana,
    exactRecordMatch,
    districtEstimate,
    mandalVillageLabel,
    authority: exactRecordMatch && nearestParcel
      ? nearestParcel.authority
      : 'Verify locally (HMDA / GHMC / DTCP / TS-bPASS)',
    zone: exactRecordMatch && nearestParcel
      ? nearestParcel.zone
      : 'Illustrative Regional Screening (Verify Master Plan)',
    surveyReference: exactRecordMatch && nearestParcel
      ? nearestParcel.surveyNo
      : 'No exact survey record linked',
    riskReport,
    permittedFloors: floorEstimate.floors,
    maxHeightM: floorEstimate.maxHeightM,
    floorGuidance: exactRecordMatch && nearestParcel
      ? `${nearestParcel.floorGuidance} ${floorEstimate.note}`
      : floorEstimate.note,
    roadWidthM: exactRecordMatch && nearestParcel ? nearestParcel.roadWidthM : 9.0,
    fsiNote: exactRecordMatch && nearestParcel
      ? nearestParcel.fsiNote
      : 'Verify exact FAR/FSI and road widening on TS-bPASS / Master Plan.',
    setbackNote: floorEstimate.setbackNote,
    soilType: exactRecordMatch && nearestParcel
      ? nearestParcel.soilType
      : 'Conduct site geotechnical / soil bearing capacity (SBC) test.',
    groundwaterNote: exactRecordMatch && nearestParcel
      ? nearestParcel.groundwaterNote
      : 'Check local borewell depth, monsoon waterlogging, and water quality.',
    seismicZone: nearestParcel && nearestDistM <= 120000
      ? nearestParcel.seismicZone
      : estimateSeismicZone(centroidLatitude, centroidLongitude),
    currentHolderName: exactRecordMatch && nearestParcel
      ? nearestParcel.currentHolderName
      : 'Not loaded — check Bhu Bharati / Dharani / IGRS Telangana',
    ownershipType: exactRecordMatch && nearestParcel
      ? nearestParcel.ownershipType
      : 'Unverified (official registry lookup required)',
    khataNo: exactRecordMatch && nearestParcel ? nearestParcel.khataNo : '—',
    landClassification: exactRecordMatch && nearestParcel
      ? nearestParcel.landClassification
      : 'Verify agricultural / Nala / residential conversion status',
    mutationStatus: exactRecordMatch && nearestParcel
      ? nearestParcel.mutationStatus
      : 'Check latest Encumbrance Certificate (EC) & mutation order',
    extentLabel: `${areaSqYards.toFixed(0)} sq. yds (${areaAcres.toFixed(3)} acres) selected`,
    papers,
    historyEvents,
    earthquakeCount: nearbyQuakes.length,
    earthquakeSearchRadiusKm: EARTHQUAKE_SEARCH_RADIUS_KM,
    maxEarthquakeMagnitude,
    earthquakes: nearbyQuakes,
    dataDisclaimer:
      'Land holder details, land papers, and regional zoning shown here are demo/illustrative screening records. Verify ownership, title chain, FTL/buffer, seismic compliance, and permitted floors via Bhu Bharati / IGRS Telangana, TS-bPASS, NCS/USGS, a licensed surveyor, and a property lawyer before purchase or construction.',
    generatedAt: new Date().toISOString(),
    dataSourceMode,
    overpassChecked,
  };
}
