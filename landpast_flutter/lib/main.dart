// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:landpast_client/landpast_client.dart';
import 'package:latlong2/latlong.dart';

import 'client.dart';
import 'report_screen.dart';
import 'telangana_data.dart';
import 'theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const LandPastApp());
}

class LandPastApp extends StatelessWidget {
  const LandPastApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LandPast · Telangana',
      debugShowCheckedModeBanner: false,
      theme: buildLandPastTheme(),
      home: const MapScreen(),
    );
  }
}

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final MapController _mapController = MapController();
  final List<LatLng> _points = [];

  MapOverview? _overview;
  bool _loadingOverview = true;
  bool _loadingReport = false;
  String? _error;

  bool _showRiskZones = true;
  bool _showSampleParcels = true;
  bool _showEarthquakes = true;
  String? _selectedHub;

  @override
  void initState() {
    super.initState();
    _loadOverview();
  }

  Future<void> _loadOverview() async {
    try {
      final data = await client.land.getMapOverview();
      if (!mounted) return;
      setState(() {
        _overview = data;
        _loadingOverview = false;
      });
    } catch (_) {
      if (mounted) {
        setState(() => _loadingOverview = false);
      }
    }
  }

  void _onMapTap(TapPosition _, LatLng point) {
    if (_points.length >= 4) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            '4 corners selected. Clear or undo a point to adjust the plot.',
          ),
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }
    setState(() {
      _points.add(point);
      _error = null;
    });
  }

  void _undoPoint() {
    if (_points.isEmpty) return;
    setState(() {
      _points.removeLast();
      _error = null;
    });
  }

  void _clearPoints() {
    setState(() {
      _points.clear();
      _error = null;
    });
  }

  void _fitTelangana() {
    _mapController.fitCamera(
      CameraFit.bounds(
        bounds: telanganaBounds,
        padding: const EdgeInsets.all(28),
      ),
    );
    setState(() => _selectedHub = null);
  }

  void _jumpToHub(TelanganaHub hub, {bool autofillSample = false}) {
    _mapController.move(hub.center, autofillSample ? 16.5 : hub.zoom);
    setState(() {
      _selectedHub = hub.label;
      if (autofillSample) {
        _points
          ..clear()
          ..addAll(sampleParcelAround(hub.center));
        _error = null;
      }
    });
  }

  void _selectSampleParcel(ParcelRecord parcel) {
    final center = LatLng(parcel.latitude, parcel.longitude);
    _mapController.move(center, 16.5);
    setState(() {
      _points
        ..clear()
        ..addAll(sampleParcelAround(center));
      _error = null;
      _selectedHub = parcel.district;
    });
  }

  Future<void> _inspectParcel() async {
    if (_points.length != 4) return;
    setState(() {
      _loadingReport = true;
      _error = null;
    });
    try {
      final report = await client.land.checkParcel(
        _points
            .map(
              (p) => LatLngPoint(latitude: p.latitude, longitude: p.longitude),
            )
            .toList(),
      );
      if (!mounted) return;
      await Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => ParcelReportScreen(report: report)),
      );
    } catch (e) {
      if (mounted) {
        setState(() => _error = 'Could not generate report: $e');
      }
    } finally {
      if (mounted) setState(() => _loadingReport = false);
    }
  }

  Color _riskZoneColor(FeatureType type) => switch (type) {
    FeatureType.waterBody => const Color(0xFF3E7891),
    FeatureType.flood => LandPastColors.riskModerate,
    FeatureType.industrial => LandPastColors.riskHigh,
    FeatureType.landfill => LandPastColors.riskCritical,
  };

  @override
  Widget build(BuildContext context) {
    final orderedPolygon = orderPolygonPoints(_points);
    final areaSqM = _points.length >= 3 ? computePolygonAreaSqM(_points) : 0.0;
    final areaSqYd = areaSqM * 1.1959900463;
    final areaAcres = areaSqM / 4046.8564224;
    final perimeterM = _points.length >= 2
        ? computePolygonPerimeterM(_points)
        : 0.0;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: LandPastColors.primary,
                borderRadius: BorderRadius.circular(8),
              ),
              alignment: Alignment.center,
              child: const Icon(
                Icons.layers_outlined,
                color: Colors.white,
                size: 17,
              ),
            ),
            const SizedBox(width: 10),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('LandPast · Telangana'),
                Text(
                  '4-Point Land History, Floor Limits & Seismic Screening',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w400,
                    color: LandPastColors.textSecondary,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: OutlinedButton.icon(
              onPressed: _fitTelangana,
              icon: const Icon(Icons.fit_screen_outlined, size: 16),
              label: const Text('Fit Telangana'),
            ),
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 900;
          final mapWidget = _buildMap(orderedPolygon);
          final panelWidget = _buildControlPanel(
            areaSqM: areaSqM,
            areaSqYd: areaSqYd,
            areaAcres: areaAcres,
            perimeterM: perimeterM,
            isWide: isWide,
          );

          if (isWide) {
            return Row(
              children: [
                Expanded(child: mapWidget),
                Container(
                  width: 356,
                  decoration: const BoxDecoration(
                    color: LandPastColors.surface,
                    border: Border(
                      left: BorderSide(color: LandPastColors.border),
                    ),
                  ),
                  child: panelWidget,
                ),
              ],
            );
          }

          return Stack(
            children: [
              Positioned.fill(child: mapWidget),
              Positioned(
                left: 12,
                right: 12,
                bottom: 14,
                child: Card(child: panelWidget),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildMap(List<LatLng> orderedPolygon) {
    final overview = _overview;
    return Stack(
      children: [
        FlutterMap(
          mapController: _mapController,
          options: MapOptions(
            initialCenter: telanganaCenter,
            initialZoom: 7.3,
            minZoom: 6.2,
            maxZoom: 19,
            onTap: _onMapTap,
          ),
          children: [
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'com.example.landpast',
            ),
            // Telangana state boundary
            PolygonLayer(
              polygons: [
                Polygon(
                  points: telanganaBorderPoints,
                  color: LandPastColors.primary.withValues(alpha: 0.05),
                  borderColor: LandPastColors.primary.withValues(alpha: 0.7),
                  borderStrokeWidth: 2.2,
                ),
              ],
            ),
            // Risk feature screening zones
            if (_showRiskZones && overview != null)
              CircleLayer(
                circles: [
                  for (final f in overview.riskFeatures)
                    CircleMarker(
                      point: LatLng(f.latitude, f.longitude),
                      radius: f.radiusM + f.bufferM,
                      useRadiusInMeter: true,
                      color: _riskZoneColor(f.type).withValues(alpha: 0.14),
                      borderColor: _riskZoneColor(
                        f.type,
                      ).withValues(alpha: 0.55),
                      borderStrokeWidth: 1.4,
                    ),
                ],
              ),
            // Earthquake epicenters
            if (_showEarthquakes && overview != null)
              MarkerLayer(
                markers: [
                  for (final q in overview.earthquakes)
                    Marker(
                      point: LatLng(q.latitude, q.longitude),
                      width: 24,
                      height: 24,
                      child: Tooltip(
                        message:
                            'M${q.magnitude.toStringAsFixed(1)} · ${q.locationName}',
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: LandPastColors.magnitudeColor(
                              q.magnitude,
                            ).withValues(alpha: 0.22),
                            border: Border.all(
                              color: LandPastColors.magnitudeColor(q.magnitude),
                              width: 1.6,
                            ),
                          ),
                          alignment: Alignment.center,
                          child: Container(
                            width: 6,
                            height: 6,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: LandPastColors.magnitudeColor(q.magnitude),
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            // Sample surveyed parcels across Telangana
            if (_showSampleParcels && overview != null)
              MarkerLayer(
                markers: [
                  for (final p in overview.sampleParcels)
                    Marker(
                      point: LatLng(p.latitude, p.longitude),
                      width: 30,
                      height: 30,
                      child: Tooltip(
                        message:
                            '${p.district} — ${p.surveyNo}\nTap to load 4-point demo plot',
                        child: GestureDetector(
                          onTap: () => _selectSampleParcel(p),
                          child: Container(
                            decoration: BoxDecoration(
                              color: LandPastColors.surface,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: LandPastColors.primary,
                                width: 2,
                              ),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x22000000),
                                  blurRadius: 6,
                                  offset: Offset(0, 2),
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.home_work_outlined,
                              size: 15,
                              color: LandPastColors.primary,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            // Selected 4-point parcel edges & fill
            if (_points.length >= 3)
              PolygonLayer(
                polygons: [
                  Polygon(
                    points: orderedPolygon,
                    color: LandPastColors.primary.withValues(alpha: 0.24),
                    borderColor: LandPastColors.primary,
                    borderStrokeWidth: 2.5,
                  ),
                ],
              )
            else if (_points.length == 2)
              PolylineLayer(
                polylines: [
                  Polyline(
                    points: _points,
                    color: LandPastColors.primary,
                    strokeWidth: 2.4,
                  ),
                ],
              ),
            // Selected corner markers
            MarkerLayer(
              markers: [
                for (var i = 0; i < _points.length; i++)
                  Marker(
                    point: _points[i],
                    width: 28,
                    height: 28,
                    child: Container(
                      decoration: BoxDecoration(
                        color: LandPastColors.primary,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2.2),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x26000000),
                            blurRadius: 6,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        '${i + 1}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
        // Minimal floating map layer chips (top-left)
        Positioned(
          top: 12,
          left: 12,
          right: 12,
          child: Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              _LayerToggleChip(
                label: 'Risk Zones',
                selected: _showRiskZones,
                dotColor: LandPastColors.riskHigh,
                onTap: () => setState(() => _showRiskZones = !_showRiskZones),
              ),
              _LayerToggleChip(
                label: 'Sample Plots',
                selected: _showSampleParcels,
                dotColor: LandPastColors.primary,
                onTap: () =>
                    setState(() => _showSampleParcels = !_showSampleParcels),
              ),
              _LayerToggleChip(
                label: 'Earthquakes',
                selected: _showEarthquakes,
                dotColor: LandPastColors.riskModerate,
                onTap: () =>
                    setState(() => _showEarthquakes = !_showEarthquakes),
              ),
              if (_loadingOverview)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: LandPastColors.surface,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: LandPastColors.border),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        width: 12,
                        height: 12,
                        child: CircularProgressIndicator(strokeWidth: 1.8),
                      ),
                      SizedBox(width: 6),
                      Text(
                        'Loading layers...',
                        style: TextStyle(fontSize: 11.5),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildControlPanel({
    required double areaSqM,
    required double areaSqYd,
    required double areaAcres,
    required double perimeterM,
    required bool isWide,
  }) {
    final ready = _points.length == 4;
    final content = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header + step indicator
        Row(
          children: [
            Expanded(
              child: Text(
                ready
                    ? 'Parcel Ready to Inspect'
                    : 'Select 4 Corners (${_points.length}/4)',
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            if (_points.isNotEmpty)
              TextButton(
                onPressed: _clearPoints,
                child: const Text('Clear'),
              ),
          ],
        ),
        const SizedBox(height: 6),
        LinearProgressIndicator(
          value: _points.length / 4,
          minHeight: 5,
          color: LandPastColors.primary,
          backgroundColor: LandPastColors.surfaceMuted,
          borderRadius: BorderRadius.circular(4),
        ),
        const SizedBox(height: 8),
        Text(
          ready
              ? 'All 4 corner pins placed. Run screening for history, permitted floors, papers, holder record & earthquakes.'
              : 'Tap ${_points.isEmpty ? "point 1" : "point ${_points.length + 1}"} on the Telangana map to outline the land plot.',
          style: const TextStyle(
            fontSize: 12.5,
            color: LandPastColors.textSecondary,
            height: 1.38,
          ),
        ),
        const SizedBox(height: 12),

        // Quick jump across Telangana districts
        if (isWide) ...[
          const Text(
            'Jump to District / Demo Plot',
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              color: LandPastColors.textSecondary,
            ),
          ),
          const SizedBox(height: 6),
          DropdownButtonFormField<String>(
            initialValue: _selectedHub,
            isExpanded: true,
            hint: const Text(
              'Choose a Telangana city or town',
              style: TextStyle(fontSize: 13),
            ),
            items: [
              for (final hub in telanganaHubs)
                DropdownMenuItem(
                  value: hub.label,
                  child: Text(hub.label, style: const TextStyle(fontSize: 13)),
                ),
            ],
            onChanged: (val) {
              if (val == null) return;
              final hub = telanganaHubs.firstWhere((h) => h.label == val);
              _jumpToHub(hub, autofillSample: false);
            },
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: () {
              final hub = telanganaHubs.firstWhere(
                (h) => h.label == _selectedHub,
                orElse: () => telanganaHubs.first,
              );
              _jumpToHub(hub, autofillSample: true);
            },
            icon: const Icon(Icons.crop_square_outlined, size: 16),
            label: const Text('Auto-select 4-point demo plot'),
          ),
          const SizedBox(height: 14),
          const Divider(),
          const SizedBox(height: 14),
        ],

        // Live geometry summary
        if (_points.isNotEmpty) ...[
          if (_points.length >= 3)
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: LandPastColors.background,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: LandPastColors.border),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: _MiniMetric(
                      label: 'Area',
                      value: '${areaSqYd.toStringAsFixed(0)} sq. yd',
                      sub: '${areaAcres.toStringAsFixed(3)} ac',
                    ),
                  ),
                  Container(
                    width: 1,
                    height: 30,
                    color: LandPastColors.border,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _MiniMetric(
                      label: 'Perimeter',
                      value: '${perimeterM.toStringAsFixed(0)} m',
                      sub: '${areaSqM.toStringAsFixed(0)} sq. m',
                    ),
                  ),
                ],
              ),
            ),
          if (isWide) ...[
            const SizedBox(height: 10),
            for (var i = 0; i < _points.length; i++)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Row(
                  children: [
                    Container(
                      width: 18,
                      height: 18,
                      decoration: BoxDecoration(
                        color: LandPastColors.primarySoft,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        '${i + 1}',
                        style: const TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          color: LandPastColors.primary,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${_points[i].latitude.toStringAsFixed(5)}, ${_points[i].longitude.toStringAsFixed(5)}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: LandPastColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
          ],
          const SizedBox(height: 10),
        ],

        if (_error != null) ...[
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            margin: const EdgeInsets.only(bottom: 10),
            decoration: BoxDecoration(
              color: LandPastColors.riskCritical.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: LandPastColors.riskCritical.withValues(alpha: 0.3),
              ),
            ),
            child: Text(
              _error!,
              style: const TextStyle(
                fontSize: 12,
                color: LandPastColors.riskCritical,
              ),
            ),
          ),
        ],

        Row(
          children: [
            if (_points.isNotEmpty) ...[
              OutlinedButton.icon(
                onPressed: _undoPoint,
                icon: const Icon(Icons.undo, size: 16),
                label: const Text('Undo'),
              ),
              const SizedBox(width: 8),
            ],
            Expanded(
              child: FilledButton.icon(
                onPressed: (!ready || _loadingReport) ? null : _inspectParcel,
                icon: _loadingReport
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.search, size: 18),
                label: Text(_loadingReport ? 'Analyzing...' : 'Inspect Land'),
              ),
            ),
          ],
        ),

        if (isWide) ...[
          const SizedBox(height: 18),
          const Divider(),
          const SizedBox(height: 12),
          const Text(
            'Map Legend',
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              color: LandPastColors.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          const _LegendItem(
            color: Color(0xFF3E7891),
            label: 'Water body / lake buffer (demo)',
          ),
          const _LegendItem(
            color: LandPastColors.riskModerate,
            label: 'Flood-prone area (demo)',
          ),
          const _LegendItem(
            color: LandPastColors.riskHigh,
            label: 'Industrial zone (demo)',
          ),
          const _LegendItem(
            color: LandPastColors.riskCritical,
            label: 'Dump / landfill site (demo)',
          ),
          const _LegendItem(
            color: LandPastColors.primary,
            label: 'Surveyed sample plot (tap icon)',
          ),
          const SizedBox(height: 10),
          const Text(
            'Note: Sample ownership papers, floor estimates & regional layers are illustrative. Always verify via Bhu Bharati, IGRS Telangana, TS-bPASS & NCS/USGS.',
            style: TextStyle(
              fontSize: 11,
              color: LandPastColors.textTertiary,
              height: 1.4,
            ),
          ),
        ],
      ],
    );

    if (isWide) {
      return SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: content,
      );
    }
    return Padding(padding: const EdgeInsets.all(14), child: content);
  }
}

class _LayerToggleChip extends StatelessWidget {
  const _LayerToggleChip({
    required this.label,
    required this.selected,
    required this.dotColor,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final Color dotColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? LandPastColors.surface : LandPastColors.surfaceMuted,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: selected
                  ? LandPastColors.borderStrong
                  : LandPastColors.border,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: selected ? dotColor : LandPastColors.textTertiary,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w500,
                  color: selected
                      ? LandPastColors.textPrimary
                      : LandPastColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MiniMetric extends StatelessWidget {
  const _MiniMetric({
    required this.label,
    required this.value,
    required this.sub,
  });

  final String label;
  final String value;
  final String sub;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            color: LandPastColors.textTertiary,
          ),
        ),
        Text(
          value,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
        ),
        Text(
          sub,
          style: const TextStyle(
            fontSize: 11,
            color: LandPastColors.textSecondary,
          ),
        ),
      ],
    );
  }
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Container(
            width: 9,
            height: 9,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 11.5,
                color: LandPastColors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
