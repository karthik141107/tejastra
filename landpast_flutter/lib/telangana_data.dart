import 'dart:math';

import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

/// Center and bounds covering the entire state of Telangana.
const telanganaCenter = LatLng(17.90, 79.15);

final telanganaBounds = LatLngBounds(
  const LatLng(15.75, 77.15),
  const LatLng(20.02, 81.45),
);

/// Simplified Telangana state boundary (matches server screening outline).
const telanganaBorderPoints = <LatLng>[
  LatLng(19.90, 78.32),
  LatLng(19.80, 79.10),
  LatLng(19.45, 79.88),
  LatLng(18.88, 80.22),
  LatLng(18.55, 80.78),
  LatLng(18.18, 81.12),
  LatLng(17.78, 81.32),
  LatLng(17.30, 81.08),
  LatLng(16.95, 80.72),
  LatLng(16.72, 80.22),
  LatLng(16.58, 79.68),
  LatLng(16.18, 79.18),
  LatLng(15.88, 78.52),
  LatLng(15.92, 77.95),
  LatLng(16.32, 77.42),
  LatLng(16.92, 77.32),
  LatLng(17.42, 77.26),
  LatLng(17.98, 77.36),
  LatLng(18.52, 77.62),
  LatLng(19.12, 77.82),
  LatLng(19.62, 78.02),
];

/// Quick-jump hubs across Telangana so users can explore any district quickly.
class TelanganaHub {
  const TelanganaHub({
    required this.label,
    required this.center,
    this.zoom = 13.5,
  });

  final String label;
  final LatLng center;
  final double zoom;
}

const telanganaHubs = <TelanganaHub>[
  TelanganaHub(
    label: 'Hyderabad (Jubilee Hills)',
    center: LatLng(17.4319, 78.4071),
  ),
  TelanganaHub(
    label: 'Jeedimetla (Industrial)',
    center: LatLng(17.5110, 78.4560),
  ),
  TelanganaHub(label: 'Warangal', center: LatLng(18.0005, 79.5582)),
  TelanganaHub(label: 'Karimnagar', center: LatLng(18.4386, 79.1288)),
  TelanganaHub(label: 'Nizamabad', center: LatLng(18.6725, 78.0941)),
  TelanganaHub(
    label: 'Bhadrachalam',
    center: LatLng(17.6688, 80.8936),
    zoom: 12.5,
  ),
  TelanganaHub(label: 'Khammam', center: LatLng(17.2473, 80.1514)),
  TelanganaHub(label: 'Nalgonda', center: LatLng(17.0575, 79.2684)),
  TelanganaHub(label: 'Adilabad', center: LatLng(19.6641, 78.5320)),
];

/// Orders selected polygon corners around their centroid to avoid crossing edges.
List<LatLng> orderPolygonPoints(List<LatLng> raw) {
  if (raw.length < 3) return raw;
  final cLat = raw.map((p) => p.latitude).reduce((a, b) => a + b) / raw.length;
  final cLng = raw.map((p) => p.longitude).reduce((a, b) => a + b) / raw.length;
  return [...raw]..sort((a, b) {
    final angleA = atan2(a.latitude - cLat, a.longitude - cLng);
    final angleB = atan2(b.latitude - cLat, b.longitude - cLng);
    return angleA.compareTo(angleB);
  });
}

/// Computes local-plane geodesic polygon area in square meters.
double computePolygonAreaSqM(List<LatLng> points) {
  final ordered = orderPolygonPoints(points);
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

/// Computes polygon perimeter in meters.
double computePolygonPerimeterM(List<LatLng> points) {
  final ordered = orderPolygonPoints(points);
  if (ordered.length < 2) return 0;
  const distance = Distance();
  var total = 0.0;
  for (var i = 0; i < ordered.length; i++) {
    total += distance.as(
      LengthUnit.Meter,
      ordered[i],
      ordered[(i + 1) % ordered.length],
    );
  }
  return total;
}

/// Builds a ~30m x 22m rectangular demo plot centered at [center].
List<LatLng> sampleParcelAround(
  LatLng center, {
  double halfLat = 0.00018,
  double halfLng = 0.00022,
}) {
  return [
    LatLng(center.latitude + halfLat, center.longitude - halfLng),
    LatLng(center.latitude + halfLat, center.longitude + halfLng),
    LatLng(center.latitude - halfLat, center.longitude + halfLng),
    LatLng(center.latitude - halfLat, center.longitude - halfLng),
  ];
}
