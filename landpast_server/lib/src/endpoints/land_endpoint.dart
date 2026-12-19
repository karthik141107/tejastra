import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Severity (0-100) when the point is inside a feature, or inside its buffer.
const _severity = <FeatureType, ({int inside, int near})>{
  FeatureType.waterBody: (inside: 95, near: 75),
  FeatureType.flood: (inside: 80, near: 50),
  FeatureType.industrial: (inside: 70, near: 45),
  FeatureType.landfill: (inside: 90, near: 55),
};

const _weights = <FeatureType, double>{
  FeatureType.waterBody: 0.30,
  FeatureType.flood: 0.30,
  FeatureType.industrial: 0.20,
  FeatureType.landfill: 0.20,
};

const _earthquakeSearchRadiusKm = 150.0;

/// Simplified outline of Telangana state for boundary screening.
const _telanganaBorder = <(double lat, double lng)>[
  (19.90, 78.32),
  (19.80, 79.10),
  (19.45, 79.88),
  (18.88, 80.22),
  (18.55, 80.78),
  (18.18, 81.12),
  (17.78, 81.32),
  (17.30, 81.08),
  (16.95, 80.72),
  (16.72, 80.22),
  (16.58, 79.68),
  (16.18, 79.18),
  (15.88, 78.52),
  (15.92, 77.95),
  (16.32, 77.42),
  (16.92, 77.32),
  (17.42, 77.26),
  (17.98, 77.36),
  (18.52, 77.62),
  (19.12, 77.82),
  (19.62, 78.02),
];

class LandEndpoint extends Endpoint {
  /// Returns a land history and risk report for a single coordinate.
  Future<LandReport> check(
    Session session,
    double latitude,
    double longitude,
  ) async {
    _validateCoordinate(latitude, longitude);
    return _computeRiskReport(session, latitude, longitude);
  }

  /// Returns loaded Telangana screening overlays for the state map.
  Future<MapOverview> getMapOverview(Session session) async {
    final features = await RiskFeature.db.find(session);
    final parcels = await ParcelRecord.db.find(session);
    final quakes = await EarthquakeEvent.db.find(session);
    quakes.sort((a, b) => b.eventDate.compareTo(a.eventDate));
    return MapOverview(
      riskFeatures: features,
      sampleParcels: parcels,
      earthquakes: quakes,
    );
  }

  /// Analyzes a land parcel selected by exactly 4 corner coordinates.
  Future<ParcelReport> checkParcel(
    Session session,
    List<LatLngPoint> points,
  ) async {
    if (points.length != 4) {
      throw ArgumentError('Select exactly 4 corner points');
    }
    for (final p in points) {
      _validateCoordinate(p.latitude, p.longitude);
    }

    final centroidLat =
        points.map((p) => p.latitude).reduce((a, b) => a + b) / 4;
    final centroidLng =
        points.map((p) => p.longitude).reduce((a, b) => a + b) / 4;

    // Order the 4 corners around the centroid to avoid self-intersecting edges.
    final ordered = [...points]
      ..sort((a, b) {
        final angleA = atan2(
          a.latitude - centroidLat,
          a.longitude - centroidLng,
        );
        final angleB = atan2(
          b.latitude - centroidLat,
          b.longitude - centroidLng,
        );
        return angleA.compareTo(angleB);
      });

    final areaSqM = _polygonAreaSqM(ordered);
    final perimeterM = _polygonPerimeterM(ordered);
    final areaSqYards = areaSqM * 1.1959900463;
    final areaAcres = areaSqM / 4046.8564224;
    final withinTelangana = _pointInPolygon(
      centroidLat,
      centroidLng,
      _telanganaBorder,
    );

    var riskReport = await _computeRiskReportForParcel(
      session,
      ordered: ordered,
      centroidLat: centroidLat,
      centroidLng: centroidLng,
    );

    final osmFlags = await _lookupOsmWaterFlags(
      session,
      ordered: ordered,
      centroidLat: centroidLat,
      centroidLng: centroidLng,
      existingFlags: riskReport.flags,
    );
    if (osmFlags.isNotEmpty) {
      riskReport = _buildLandReport(
        latitude: centroidLat,
        longitude: centroidLng,
        flags: [...riskReport.flags, ...osmFlags],
        covered: true,
      );
    }

    final parcels = await ParcelRecord.db.find(session);
    ParcelRecord? nearestParcel;
    double nearestDistM = double.infinity;
    for (final p in parcels) {
      final d = _haversineM(centroidLat, centroidLng, p.latitude, p.longitude);
      if (d < nearestDistM) {
        nearestDistM = d;
        nearestParcel = p;
      }
    }

    final exactMatch =
        nearestParcel != null && nearestDistM <= nearestParcel.radiusM;

    final papers = nearestParcel != null && exactMatch
        ? await LandPaper.db.find(
            session,
            where: (t) => t.parcelId.equals(nearestParcel!.id!),
            orderBy: (t) => t.year,
          )
        : <LandPaper>[];

    // Earthquake events within 150 km of parcel centroid.
    final allQuakes = await EarthquakeEvent.db.find(session);
    final nearbyQuakes = <EarthquakeEvent>[];
    for (final q in allQuakes) {
      final dKm =
          _haversineM(centroidLat, centroidLng, q.latitude, q.longitude) /
          1000.0;
      if (dKm <= _earthquakeSearchRadiusKm) {
        nearbyQuakes.add(q);
      }
    }
    nearbyQuakes.sort((a, b) => b.eventDate.compareTo(a.eventDate));
    final maxMag = nearbyQuakes.isEmpty
        ? 0.0
        : nearbyQuakes.map((q) => q.magnitude).reduce(max);

    final districtEstimate = nearestParcel != null && nearestDistM <= 85000
        ? nearestParcel.district
        : (withinTelangana
              ? 'Telangana (Unmapped region)'
              : 'Outside Telangana');
    final mandalVillageLabel = exactMatch
        ? '${nearestParcel.mandal} / ${nearestParcel.village}'
        : 'Nearest reference: ${nearestParcel?.village ?? "N/A"} (${(nearestDistM / 1000).toStringAsFixed(1)} km)';

    final floorEstimate = _estimateFloorsByGO168(
      areaSqM: areaSqM,
      baseRoadWidthM: exactMatch ? nearestParcel.roadWidthM : 9.0,
      hasRestrictedFlag: riskReport.flags.any(
        (f) =>
            f.category == FeatureType.waterBody ||
            f.category == FeatureType.landfill,
      ),
      zoneFloorsCap: exactMatch ? nearestParcel.permittedFloors : 3,
      zoneHeightCap: exactMatch ? nearestParcel.maxHeightM : 12.0,
    );

    final historyEvents = <LandHistoryEvent>[];
    for (final paper in papers) {
      historyEvents.add(
        LandHistoryEvent(
          year: paper.year,
          landUse: paper.documentType,
          note: paper.summary,
          source: paper.source,
        ),
      );
    }
    if (exactMatch && historyEvents.isEmpty) {
      historyEvents.add(
        LandHistoryEvent(
          year: 2024,
          landUse: nearestParcel.zone,
          note: nearestParcel.historySummary,
          source: nearestParcel.dataSource,
        ),
      );
    }
    for (final flag in riskReport.flags) {
      historyEvents.add(
        LandHistoryEvent(
          year: 2026,
          landUse: 'Screening Flag',
          note: '${flag.title} — ${flag.detail}',
          source: flag.source,
        ),
      );
    }
    if (historyEvents.isEmpty) {
      historyEvents.add(
        LandHistoryEvent(
          year: 2026,
          landUse: 'No exact parcel history loaded',
          note:
              'Verify older land-use records using Google Earth historical imagery, Dharani/Bhu Bharati, and village revenue pahani.',
          source: 'Screening guidance',
        ),
      );
    }

    return ParcelReport(
      points: ordered,
      centroidLatitude: centroidLat,
      centroidLongitude: centroidLng,
      areaSqM: areaSqM,
      areaSqYards: areaSqYards,
      areaAcres: areaAcres,
      perimeterM: perimeterM,
      withinTelangana: withinTelangana,
      exactRecordMatch: exactMatch,
      districtEstimate: districtEstimate,
      mandalVillageLabel: mandalVillageLabel,
      authority: exactMatch
          ? nearestParcel.authority
          : 'Verify locally (HMDA / GHMC / DTCP / TS-bPASS)',
      zone: exactMatch
          ? nearestParcel.zone
          : 'Illustrative Regional Screening (Verify Master Plan)',
      surveyReference: exactMatch
          ? nearestParcel.surveyNo
          : 'No exact survey record linked',
      riskReport: riskReport,
      permittedFloors: floorEstimate.floors,
      maxHeightM: floorEstimate.maxHeightM,
      floorGuidance: exactMatch
          ? '${nearestParcel.floorGuidance} ${floorEstimate.note}'
          : floorEstimate.note,
      roadWidthM: exactMatch ? nearestParcel.roadWidthM : 9.0,
      fsiNote: exactMatch
          ? nearestParcel.fsiNote
          : 'Verify exact FAR/FSI and road widening on TS-bPASS / Master Plan.',
      setbackNote: floorEstimate.setbackNote,
      soilType: exactMatch
          ? nearestParcel.soilType
          : 'Conduct site geotechnical / soil bearing capacity (SBC) test.',
      groundwaterNote: exactMatch
          ? nearestParcel.groundwaterNote
          : 'Check local borewell depth, monsoon waterlogging, and water quality.',
      seismicZone: nearestParcel != null && nearestDistM <= 120000
          ? nearestParcel.seismicZone
          : _estimateSeismicZone(centroidLat, centroidLng),
      currentHolderName: exactMatch
          ? nearestParcel.currentHolderName
          : 'Not loaded — check Bhu Bharati / Dharani / IGRS Telangana',
      ownershipType: exactMatch
          ? nearestParcel.ownershipType
          : 'Unverified (official registry lookup required)',
      khataNo: exactMatch ? nearestParcel.khataNo : '—',
      landClassification: exactMatch
          ? nearestParcel.landClassification
          : 'Verify agricultural / Nala / residential conversion status',
      mutationStatus: exactMatch
          ? nearestParcel.mutationStatus
          : 'Check latest Encumbrance Certificate (EC) & mutation order',
      extentLabel:
          '${areaSqYards.toStringAsFixed(0)} sq. yds (${areaAcres.toStringAsFixed(3)} acres) selected',
      papers: papers,
      historyEvents: historyEvents,
      earthquakeCount: nearbyQuakes.length,
      earthquakeSearchRadiusKm: _earthquakeSearchRadiusKm,
      maxEarthquakeMagnitude: maxMag,
      earthquakes: nearbyQuakes,
      dataDisclaimer:
          'Land holder details, land papers, and regional zoning shown here are demo/illustrative screening records. Verify ownership, title chain, FTL/buffer, seismic compliance, and permitted floors via Bhu Bharati / IGRS Telangana, TS-bPASS, NCS/USGS, a licensed surveyor, and a property lawyer before purchase or construction.',
      generatedAt: DateTime.now().toUtc(),
    );
  }

  /// Lets residents add "this area floods" style reports.
  Future<void> submitReport(Session session, CommunityReport report) async {
    final note = report.note.trim();
    if (note.isEmpty || note.length > 500) {
      throw ArgumentError('Note must be 1-500 characters');
    }
    if (report.latitude.abs() > 90 || report.longitude.abs() > 180) {
      throw ArgumentError('Invalid coordinates');
    }
    await CommunityReport.db.insertRow(
      session,
      report.copyWith(note: note, createdAt: DateTime.now().toUtc()),
    );
  }

  Future<LandReport> _computeRiskReportForParcel(
    Session session, {
    required List<LatLngPoint> ordered,
    required double centroidLat,
    required double centroidLng,
  }) async {
    final features = await RiskFeature.db.find(session);
    final samplePoints = [
      LatLngPoint(latitude: centroidLat, longitude: centroidLng),
      ...ordered,
    ];

    final flags = <Flag>[];
    var anyNearby = false;

    for (final f in features) {
      double bestDist = double.infinity;
      for (final p in samplePoints) {
        final d = _haversineM(p.latitude, p.longitude, f.latitude, f.longitude);
        if (d < bestDist) bestDist = d;
      }
      if (bestDist <= 30000) anyNearby = true;

      final sev = _severity[f.type]!;
      int? severity;
      String title;
      if (bestDist <= f.radiusM) {
        severity = sev.inside;
        title = _insideTitle(f.type);
      } else if (bestDist <= f.radiusM + f.bufferM) {
        severity = sev.near;
        title = _nearTitle(f.type);
      } else {
        continue;
      }

      flags.add(
        Flag(
          category: f.type,
          title: '$title: ${f.name}',
          detail:
              'About ${bestDist.round()} m from the centre of the mapped area.',
          distanceM: bestDist,
          severity: severity,
          source: f.source,
          confidence: f.confidence,
        ),
      );
    }

    return _buildLandReport(
      latitude: centroidLat,
      longitude: centroidLng,
      flags: flags,
      covered: anyNearby,
    );
  }

  /// Queries OpenStreetMap Overpass for real water polygons intersecting the parcel.
  /// Skips external calls in test mode and fails open cleanly when offline.
  Future<List<Flag>> _lookupOsmWaterFlags(
    Session session, {
    required List<LatLngPoint> ordered,
    required double centroidLat,
    required double centroidLng,
    required List<Flag> existingFlags,
  }) async {
    if (session.serverpod.runMode == 'test') return const [];
    final alreadyInsideWater = existingFlags.any(
      (f) => f.category == FeatureType.waterBody && f.severity >= 95,
    );
    if (alreadyInsideWater) return const [];

    final minLat = ordered.map((p) => p.latitude).reduce(min) - 0.002;
    final maxLat = ordered.map((p) => p.latitude).reduce(max) + 0.002;
    final minLng = ordered.map((p) => p.longitude).reduce(min) - 0.002;
    final maxLng = ordered.map((p) => p.longitude).reduce(max) + 0.002;

    final query =
        '[out:json][timeout:4];'
        '('
        'way["natural"="water"]($minLat,$minLng,$maxLat,$maxLng);'
        'relation["natural"="water"]($minLat,$minLng,$maxLat,$maxLng);'
        'way["landuse"="reservoir"]($minLat,$minLng,$maxLat,$maxLng);'
        'way["waterway"~"^(riverbank|river|canal)\$"]($minLat,$minLng,$maxLat,$maxLng);'
        ');'
        'out tags geom 10;';

    final client = HttpClient()..connectionTimeout = const Duration(seconds: 4);
    try {
      final uri = Uri.parse('https://overpass-api.de/api/interpreter');
      final request = await client
          .postUrl(uri)
          .timeout(const Duration(seconds: 4));
      request.headers.contentType = ContentType(
        'application',
        'x-www-form-urlencoded',
        charset: 'utf-8',
      );
      request.write('data=${Uri.encodeQueryComponent(query)}');
      final response = await request.close().timeout(
        const Duration(seconds: 5),
      );
      if (response.statusCode != 200) return const [];

      final body = await response
          .transform(utf8.decoder)
          .join()
          .timeout(const Duration(seconds: 5));
      final json = jsonDecode(body) as Map<String, dynamic>;
      final elements = (json['elements'] as List?) ?? const [];

      final parcelPoly = ordered.map((p) => (p.latitude, p.longitude)).toList();
      final samplePoints = [
        (centroidLat, centroidLng),
        ...parcelPoly,
      ];

      final flags = <Flag>[];
      final seenNames = <String>{};
      for (final raw in elements) {
        if (raw is! Map<String, dynamic>) continue;
        final tags = (raw['tags'] as Map<String, dynamic>?) ?? const {};
        final name =
            (tags['name'] as String?) ??
            (tags['water'] as String?) ??
            (tags['waterway'] as String?) ??
            'Mapped water body';
        if (seenNames.contains(name)) continue;

        final geom = (raw['geometry'] as List?) ?? const [];
        final waterPts = <(double lat, double lng)>[];
        for (final g in geom) {
          if (g is Map && g['lat'] is num && g['lon'] is num) {
            waterPts.add((
              (g['lat'] as num).toDouble(),
              (g['lon'] as num).toDouble(),
            ));
          }
        }

        var inside = false;
        if (waterPts.length >= 3) {
          for (final sp in samplePoints) {
            if (_pointInPolygon(sp.$1, sp.$2, waterPts)) {
              inside = true;
              break;
            }
          }
        }
        if (!inside) {
          for (final wp in waterPts) {
            if (_pointInPolygon(wp.$1, wp.$2, parcelPoly)) {
              inside = true;
              break;
            }
          }
        }

        if (!inside) continue;

        seenNames.add(name);
        flags.add(
          Flag(
            category: FeatureType.waterBody,
            title: '${_insideTitle(FeatureType.waterBody)}: $name',
            detail:
                'Parcel overlaps a mapped water body polygon in OpenStreetMap.',
            distanceM: 0,
            severity: _severity[FeatureType.waterBody]!.inside,
            source: 'OpenStreetMap (live water layer)',
            confidence: 0.85,
          ),
        );
        if (flags.length >= 3) break;
      }
      return flags;
    } catch (_) {
      return const [];
    } finally {
      client.close(force: true);
    }
  }

  LandReport _buildLandReport({
    required double latitude,
    required double longitude,
    required List<Flag> flags,
    required bool covered,
  }) {
    int sub(FeatureType t) => flags
        .where((x) => x.category == t)
        .fold<int>(0, (m, x) => max(m, x.severity));

    final water = sub(FeatureType.waterBody);
    final flood = sub(FeatureType.flood);
    final industrial = sub(FeatureType.industrial);
    final landfill = sub(FeatureType.landfill);

    final weighted =
        water * _weights[FeatureType.waterBody]! +
        flood * _weights[FeatureType.flood]! +
        industrial * _weights[FeatureType.industrial]! +
        landfill * _weights[FeatureType.landfill]!;
    final worst = [water, flood, industrial, landfill].reduce(max);
    // A single severe risk must not be averaged away by clean categories.
    final overall = max(weighted, worst * 0.8).round();

    final sortedFlags = [...flags]
      ..sort((a, b) => b.severity.compareTo(a.severity));

    return LandReport(
      latitude: latitude,
      longitude: longitude,
      overallScore: overall,
      verdict: _verdict(overall),
      waterScore: water,
      floodScore: flood,
      industrialScore: industrial,
      landfillScore: landfill,
      flags: sortedFlags,
      checklist: _checklist(sortedFlags, covered: covered),
      generatedAt: DateTime.now().toUtc(),
    );
  }

  Future<LandReport> _computeRiskReport(
    Session session,
    double latitude,
    double longitude,
  ) async {
    final features = await RiskFeature.db.find(session);

    final flags = <Flag>[];
    var anyNearby = false;

    for (final f in features) {
      final d = _haversineM(latitude, longitude, f.latitude, f.longitude);
      if (d <= 30000) anyNearby = true;

      final sev = _severity[f.type]!;
      int? severity;
      String title;
      if (d <= f.radiusM) {
        severity = sev.inside;
        title = _insideTitle(f.type);
      } else if (d <= f.radiusM + f.bufferM) {
        severity = sev.near;
        title = _nearTitle(f.type);
      } else {
        continue;
      }

      flags.add(
        Flag(
          category: f.type,
          title: '$title: ${f.name}',
          detail: 'About ${d.round()} m from the centre of the mapped area.',
          distanceM: d,
          severity: severity,
          source: f.source,
          confidence: f.confidence,
        ),
      );
    }

    return _buildLandReport(
      latitude: latitude,
      longitude: longitude,
      flags: flags,
      covered: anyNearby,
    );
  }
}

void _validateCoordinate(double latitude, double longitude) {
  if (latitude.isNaN ||
      longitude.isNaN ||
      latitude < -90 ||
      latitude > 90 ||
      longitude < -180 ||
      longitude > 180) {
    throw ArgumentError('Invalid coordinates');
  }
}

String _insideTitle(FeatureType t) => switch (t) {
  FeatureType.waterBody => 'Inside a mapped lake or tank area',
  FeatureType.flood => 'Inside a known flood-prone area',
  FeatureType.industrial => 'Inside a former or current industrial area',
  FeatureType.landfill => 'Inside a dump or landfill area',
};

String _nearTitle(FeatureType t) => switch (t) {
  FeatureType.waterBody => 'In the buffer zone of a lake or tank',
  FeatureType.flood => 'Close to a known flood-prone area',
  FeatureType.industrial => 'Close to an industrial area',
  FeatureType.landfill => 'Close to a dump or landfill',
};

String _verdict(int score) {
  if (score < 25) return 'Low risk';
  if (score < 50) return 'Moderate risk';
  if (score < 75) return 'High risk';
  return 'Avoid until verified';
}

List<String> _checklist(List<Flag> flags, {required bool covered}) {
  final cats = flags.map((f) => f.category).toSet();
  return [
    if (!covered)
      'This location is outside the pilot coverage area, so the scores are not reliable.',
    'Compare old and new satellite imagery for this plot (20-40 years back).',
    'Ask the seller or builder for the title documents and the land-use classification.',
    if (cats.contains(FeatureType.waterBody))
      'Check the plot against the official lake boundary, full tank level and buffer zone with the local authority.',
    if (cats.contains(FeatureType.flood))
      'Ask neighbours about waterlogging in past monsoons and look for water marks on walls.',
    if (cats.contains(FeatureType.industrial))
      'Ask the pollution control board about past industrial use and get a soil and water test.',
    if (cats.contains(FeatureType.landfill))
      'Get a geotechnical test, and check for methane risk and uneven settling before buying.',
    'Inspect on site: cracks, uneven floors, damp patches, odd smells, a very high water table.',
    'This report is a screening tool. Verify with a licensed surveyor, a lawyer and a soil test.',
  ];
}

({int floors, double maxHeightM, String note, String setbackNote})
_estimateFloorsByGO168({
  required double areaSqM,
  required double baseRoadWidthM,
  required bool hasRestrictedFlag,
  required int zoneFloorsCap,
  required double zoneHeightCap,
}) {
  if (hasRestrictedFlag) {
    return (
      floors: 0,
      maxHeightM: 0.0,
      note:
          'Selected centroid falls inside or near a lake/tank or landfill screening area. Do not assume buildable floors until FTL/buffer/NOC clearance is obtained.',
      setbackNote:
          'Verify statutory lake/nala buffer setbacks with irrigation & municipal authorities.',
    );
  }

  int areaFloors;
  double areaHeight;
  String setback;
  if (areaSqM < 100) {
    areaFloors = 3; // G+2
    areaHeight = 10.0;
    setback = 'Small plot: ~1.5m front, ~1.0m rear/side (verify G.O. 168).';
  } else if (areaSqM < 300) {
    areaFloors = 3; // G+2 (up to G+3 on wider road)
    areaHeight = 10.0;
    setback = 'Typical 100–300 sq.m: ~1.5–2.0m front, ~1.0–1.5m sides/rear.';
  } else if (areaSqM < 500) {
    areaFloors = 4; // G+3 / Stilt+3
    areaHeight = 12.0;
    setback = 'Typical 300–500 sq.m: ~2.0–3.0m front, ~1.5–2.0m sides/rear.';
  } else {
    areaFloors = baseRoadWidthM >= 12 ? 5 : 4; // Stilt+4 on 12m+ road
    areaHeight = baseRoadWidthM >= 12 ? 15.0 : 12.0;
    setback =
        'Larger plot (500+ sq.m): ~3.0m+ front, ~2.0–2.5m+ sides/rear; high-rise (>18m) needs fire NOC & 12–24m+ road.';
  }

  final floors = min(areaFloors, max(zoneFloorsCap, 2));
  final height = min(areaHeight, max(zoneHeightCap, 10.0));
  return (
    floors: floors,
    maxHeightM: height,
    note:
        'Estimated under Telangana G.O.Ms.No. 168 for ~${areaSqM.round()} sq.m plot (illustrative; final sanction via TS-bPASS).',
    setbackNote: setback,
  );
}

String _estimateSeismicZone(double lat, double lng) {
  // Eastern Telangana / Godavari Rift Valley corridor touches BIS Zone III.
  if (lng >= 80.15 && lat >= 17.1 && lat <= 18.9) {
    return 'Zone III (Moderate damage risk — Godavari Rift Valley)';
  }
  return 'Zone II (Low damage risk — BIS IS 1893)';
}

double _haversineM(double lat1, double lon1, double lat2, double lon2) {
  const earthRadiusM = 6371000.0;
  double rad(double deg) => deg * pi / 180;
  final dLat = rad(lat2 - lat1);
  final dLon = rad(lon2 - lon1);
  final a =
      sin(dLat / 2) * sin(dLat / 2) +
      cos(rad(lat1)) * cos(rad(lat2)) * sin(dLon / 2) * sin(dLon / 2);
  return 2 * earthRadiusM * asin(sqrt(a));
}

double _polygonPerimeterM(List<LatLngPoint> ordered) {
  var total = 0.0;
  for (var i = 0; i < ordered.length; i++) {
    final a = ordered[i];
    final b = ordered[(i + 1) % ordered.length];
    total += _haversineM(a.latitude, a.longitude, b.latitude, b.longitude);
  }
  return total;
}

double _polygonAreaSqM(List<LatLngPoint> ordered) {
  if (ordered.length < 3) return 0;
  const earthRadiusM = 6371000.0;
  final refLat =
      ordered.map((p) => p.latitude).reduce((a, b) => a + b) / ordered.length;
  final refLng =
      ordered.map((p) => p.longitude).reduce((a, b) => a + b) / ordered.length;
  final cosRef = cos(refLat * pi / 180);

  double toX(double lng) => (lng - refLng) * pi / 180 * earthRadiusM * cosRef;
  double toY(double lat) => (lat - refLat) * pi / 180 * earthRadiusM;

  var sum = 0.0;
  for (var i = 0; i < ordered.length; i++) {
    final a = ordered[i];
    final b = ordered[(i + 1) % ordered.length];
    sum +=
        toX(a.longitude) * toY(b.latitude) - toX(b.longitude) * toY(a.latitude);
  }
  return sum.abs() / 2.0;
}

bool _pointInPolygon(
  double lat,
  double lng,
  List<(double lat, double lng)> polygon,
) {
  var inside = false;
  for (var i = 0, j = polygon.length - 1; i < polygon.length; j = i++) {
    final yi = polygon[i].$1;
    final xi = polygon[i].$2;
    final yj = polygon[j].$1;
    final xj = polygon[j].$2;

    final intersect =
        ((yi > lat) != (yj > lat)) &&
        (lng <
            (xj - xi) * (lat - yi) / ((yj - yi) == 0 ? 1e-12 : (yj - yi)) + xi);
    if (intersect) inside = !inside;
  }
  return inside;
}
