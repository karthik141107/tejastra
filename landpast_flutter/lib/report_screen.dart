// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:landpast_client/landpast_client.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';

import 'client.dart' show client;
import 'theme.dart';

class ParcelReportScreen extends StatefulWidget {
  const ParcelReportScreen({super.key, required this.report});

  final ParcelReport report;

  @override
  State<ParcelReportScreen> createState() => _ParcelReportScreenState();
}

class _ParcelReportScreenState extends State<ParcelReportScreen> {
  final Set<int> _checkedItems = {};

  ParcelReport get report => widget.report;

  Future<void> _openImagery() async {
    final uri = Uri.parse(
      'https://earth.google.com/web/@${report.centroidLatitude},${report.centroidLongitude},'
      '350a,700d,35y,0h,0t,0r',
    );
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  Future<void> _openUsgsEarthquakes() async {
    final uri = Uri.parse(
      'https://earthquake.usgs.gov/earthquakes/map/?extent='
      '${(report.centroidLatitude - 1.5).toStringAsFixed(2)},'
      '${(report.centroidLongitude - 1.5).toStringAsFixed(2)}&extent='
      '${(report.centroidLatitude + 1.5).toStringAsFixed(2)},'
      '${(report.centroidLongitude + 1.5).toStringAsFixed(2)}',
    );
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  void _openReportDialog() {
    showDialog(
      context: context,
      builder: (_) => CommunityReportDialog(
        latitude: report.centroidLatitude,
        longitude: report.centroidLongitude,
      ),
    );
  }

  String _formatDate(DateTime dt) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${dt.day} ${months[dt.month - 1]} ${dt.year}';
  }

  String _floorLabel() {
    if (report.permittedFloors <= 0) return 'Restricted';
    if (report.permittedFloors == 1) return 'G only';
    return 'G+${report.permittedFloors - 1}';
  }

  @override
  Widget build(BuildContext context) {
    final risk = report.riskReport;
    final scoreColor = LandPastColors.scoreColor(risk.overallScore);
    final polygon = report.points
        .map((p) => LatLng(p.latitude, p.longitude))
        .toList();
    final bounds = LatLngBounds.fromPoints(polygon);

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(report.districtEstimate),
            Text(
              '${report.surveyReference} · ${report.centroidLatitude.toStringAsFixed(5)}, ${report.centroidLongitude.toStringAsFixed(5)}',
              style: const TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w400,
                color: LandPastColors.textSecondary,
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: OutlinedButton.icon(
              onPressed: _openReportDialog,
              icon: const Icon(Icons.flag_outlined, size: 16),
              label: const Text('Report Issue'),
            ),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1080),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
            children: [
              // Demo / verification notice banner
              _NoticeBanner(
                icon: Icons.info_outline,
                text: report.exactRecordMatch
                    ? 'Showing linked demo record for ${report.surveyReference}. Verify official ownership, link deeds, and floor permissions via Bhu Bharati / IGRS Telangana and TS-bPASS.'
                    : 'No exact survey record is loaded for these 4 corners. Showing screening estimates based on nearest regional data. ${report.mandalVillageLabel}.',
              ),
              const SizedBox(height: 16),

              // Top KPI strip
              LayoutBuilder(
                builder: (context, constraints) {
                  final wide = constraints.maxWidth >= 720;
                  final cards = [
                    _KpiCard(
                      label: 'Risk Screening Score',
                      value: '${risk.overallScore}/100',
                      subtitle: risk.overallScore == 0
                          ? 'No mapped flag (verify imagery)'
                          : risk.verdict,
                      accentColor: risk.overallScore == 0
                          ? LandPastColors.textSecondary
                          : scoreColor,
                      icon: Icons.shield_outlined,
                    ),
                    _KpiCard(
                      label: 'Permitted Floors (Est.)',
                      value: _floorLabel(),
                      subtitle: report.permittedFloors > 0
                          ? 'Up to ${report.maxHeightM.toStringAsFixed(0)} m · ${report.authority}'
                          : 'FTL / buffer / landfill review',
                      accentColor: report.permittedFloors > 0
                          ? LandPastColors.primary
                          : LandPastColors.riskCritical,
                      icon: Icons.layers_outlined,
                    ),
                    _KpiCard(
                      label:
                          'Earthquakes (${report.earthquakeSearchRadiusKm.round()} km)',
                      value: '${report.earthquakeCount}',
                      subtitle: report.earthquakeCount > 0
                          ? 'Max M${report.maxEarthquakeMagnitude.toStringAsFixed(1)} · ${report.seismicZone.split('(').first.trim()}'
                          : report.seismicZone.split('(').first.trim(),
                      accentColor: report.seismicZone.contains('III')
                          ? LandPastColors.riskModerate
                          : LandPastColors.textPrimary,
                      icon: Icons.waves_outlined,
                    ),
                    _KpiCard(
                      label: 'Selected Parcel Area',
                      value: '${report.areaSqYards.toStringAsFixed(0)} sq. yd',
                      subtitle:
                          '${report.areaSqM.toStringAsFixed(0)} sq. m · ${report.areaAcres.toStringAsFixed(3)} ac',
                      accentColor: LandPastColors.textPrimary,
                      icon: Icons.square_foot_outlined,
                    ),
                  ];

                  if (wide) {
                    return Row(
                      children: [
                        for (var i = 0; i < cards.length; i++) ...[
                          Expanded(child: cards[i]),
                          if (i < cards.length - 1) const SizedBox(width: 12),
                        ],
                      ],
                    );
                  }
                  return Column(
                    children: [
                      Row(
                        children: [
                          Expanded(child: cards[0]),
                          const SizedBox(width: 12),
                          Expanded(child: cards[1]),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(child: cards[2]),
                          const SizedBox(width: 12),
                          Expanded(child: cards[3]),
                        ],
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 16),

              // Plot preview + Current Land Holder side-by-side on wide screens
              LayoutBuilder(
                builder: (context, constraints) {
                  final wide = constraints.maxWidth >= 780;
                  final plotCard = _SectionCard(
                    title: 'Selected 4-Point Parcel',
                    trailing: _StatusPill(
                      label: report.withinTelangana
                          ? 'Inside Telangana'
                          : 'Outside Telangana',
                      color: report.withinTelangana
                          ? LandPastColors.riskLow
                          : LandPastColors.riskModerate,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: SizedBox(
                            height: 210,
                            child: FlutterMap(
                              options: MapOptions(
                                initialCameraFit: CameraFit.bounds(
                                  bounds: bounds,
                                  padding: const EdgeInsets.all(36),
                                  maxZoom: 18,
                                ),
                                interactionOptions: const InteractionOptions(
                                  flags:
                                      InteractiveFlag.pinchZoom |
                                      InteractiveFlag.drag,
                                ),
                              ),
                              children: [
                                TileLayer(
                                  urlTemplate:
                                      'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                                  userAgentPackageName: 'com.example.landpast',
                                ),
                                PolygonLayer(
                                  polygons: [
                                    Polygon(
                                      points: polygon,
                                      color: LandPastColors.primary.withValues(
                                        alpha: 0.22,
                                      ),
                                      borderColor: LandPastColors.primary,
                                      borderStrokeWidth: 2.5,
                                    ),
                                  ],
                                ),
                                MarkerLayer(
                                  markers: [
                                    for (var i = 0; i < polygon.length; i++)
                                      Marker(
                                        point: polygon[i],
                                        width: 22,
                                        height: 22,
                                        child: Container(
                                          decoration: BoxDecoration(
                                            color: LandPastColors.surface,
                                            shape: BoxShape.circle,
                                            border: Border.all(
                                              color: LandPastColors.primary,
                                              width: 2,
                                            ),
                                          ),
                                          alignment: Alignment.center,
                                          child: Text(
                                            '${i + 1}',
                                            style: const TextStyle(
                                              fontSize: 10,
                                              fontWeight: FontWeight.w700,
                                              color: LandPastColors.primary,
                                            ),
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: _DetailRow(
                                label: 'Perimeter',
                                value:
                                    '${report.perimeterM.toStringAsFixed(1)} m',
                              ),
                            ),
                            Expanded(
                              child: _DetailRow(
                                label: 'Location',
                                value: report.mandalVillageLabel,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        OutlinedButton.icon(
                          onPressed: _openImagery,
                          icon: const Icon(Icons.history, size: 17),
                          label: const Text(
                            'Open Historical Satellite Imagery (Google Earth)',
                          ),
                        ),
                      ],
                    ),
                  );

                  final holderCard = _SectionCard(
                    title: 'Current Land Holder Details',
                    trailing: const _StatusPill(
                      label: 'Demo Record',
                      color: LandPastColors.noticeText,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _KeyValueTable(
                          rows: [
                            ('Holder Name', report.currentHolderName),
                            ('Ownership Type', report.ownershipType),
                            ('Khata / Passbook Ref', report.khataNo),
                            ('Survey Reference', report.surveyReference),
                            ('Land Classification', report.landClassification),
                            ('Mutation Status', report.mutationStatus),
                            ('Selected Extent', report.extentLabel),
                            ('Authority', report.authority),
                          ],
                        ),
                      ],
                    ),
                  );

                  if (wide) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 5, child: plotCard),
                        const SizedBox(width: 16),
                        Expanded(flex: 5, child: holderCard),
                      ],
                    );
                  }
                  return Column(
                    children: [
                      plotCard,
                      const SizedBox(height: 16),
                      holderCard,
                    ],
                  );
                },
              ),
              const SizedBox(height: 16),

              // Construction & Floor Permissions
              _SectionCard(
                title: 'Construction & Floor Permissions',
                trailing: _StatusPill(
                  label: report.zone.split('—').first.trim(),
                  color: LandPastColors.primary,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _KeyValueTable(
                      rows: [
                        (
                          'Permitted Floors',
                          report.permittedFloors > 0
                              ? '${_floorLabel()} (up to ${report.maxHeightM.toStringAsFixed(0)} m approx.)'
                              : '0 — Restricted pending FTL / buffer / NOC review',
                        ),
                        ('Zoning / Land Use', report.zone),
                        (
                          'Abutting Road Width',
                          '${report.roadWidthM.toStringAsFixed(0)} m (reference estimate)',
                        ),
                        ('Setback Guidance', report.setbackNote),
                        ('FSI / FAR Note', report.fsiNote),
                        ('Soil Type (Ref)', report.soilType),
                        ('Groundwater / Table', report.groundwaterNote),
                        ('BIS Seismic Zone', report.seismicZone),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: LandPastColors.primarySoft,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        report.floorGuidance,
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: LandPastColors.primary,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Previous Land Papers / Title Chain
              _SectionCard(
                title: 'Previous Land Papers & Title Chain',
                trailing: _StatusPill(
                  label: '${report.papers.length} records',
                  color: LandPastColors.textSecondary,
                ),
                child: report.papers.isEmpty
                    ? const Padding(
                        padding: EdgeInsets.symmetric(vertical: 8),
                        child: Text(
                          'No sample deed documents are attached to this exact coordinate. '
                          'Request the last 30 years Encumbrance Certificate (EC), link documents, '
                          'original pahani, and mutation order from IGRS Telangana / Bhu Bharati.',
                          style: TextStyle(
                            fontSize: 13,
                            color: LandPastColors.textSecondary,
                            height: 1.45,
                          ),
                        ),
                      )
                    : Column(
                        children: [
                          for (var i = 0; i < report.papers.length; i++) ...[
                            _PaperTile(paper: report.papers[i]),
                            if (i < report.papers.length - 1)
                              const Divider(height: 20),
                          ],
                        ],
                      ),
              ),
              const SizedBox(height: 16),

              // Land History Timeline + Risk Breakdown side-by-side on wide
              LayoutBuilder(
                builder: (context, constraints) {
                  final wide = constraints.maxWidth >= 780;

                  final historyCard = _SectionCard(
                    title: 'Land History Timeline',
                    child: Column(
                      children: [
                        for (var i = 0; i < report.historyEvents.length; i++)
                          _TimelineItem(
                            event: report.historyEvents[i],
                            isLast: i == report.historyEvents.length - 1,
                          ),
                      ],
                    ),
                  );

                  final riskCard = _SectionCard(
                    title: 'Risk Score & Evidence',
                    trailing: _StatusPill(
                      label: risk.overallScore == 0
                          ? 'No mapped flag'
                          : risk.verdict,
                      color: risk.overallScore == 0
                          ? LandPastColors.textSecondary
                          : scoreColor,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _SubScore('Lake bed / water body', risk.waterScore),
                        _SubScore('Flood risk', risk.floodScore),
                        _SubScore('Industrial history', risk.industrialScore),
                        _SubScore('Landfill / dump', risk.landfillScore),
                        const SizedBox(height: 14),
                        if (risk.flags.isEmpty)
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: LandPastColors.background,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: LandPastColors.border),
                            ),
                            child: const Row(
                              children: [
                                Icon(
                                  Icons.check_circle_outline,
                                  color: LandPastColors.riskLow,
                                  size: 20,
                                ),
                                SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    'No mapped water, flood, industrial, or landfill flags at this centroid. Still verify on site and with official records.',
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      color: LandPastColors.textSecondary,
                                      height: 1.4,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )
                        else
                          for (final f in risk.flags)
                            Container(
                              margin: const EdgeInsets.only(bottom: 8),
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: LandPastColors.background,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: LandPastColors.border,
                                ),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(
                                    Icons.warning_amber_rounded,
                                    color: LandPastColors.scoreColor(
                                      f.severity,
                                    ),
                                    size: 20,
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          f.title,
                                          style: const TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          '${f.detail} · Source: ${f.source} (${(f.confidence * 100).round()}% confidence)',
                                          style: const TextStyle(
                                            fontSize: 12,
                                            color: LandPastColors.textSecondary,
                                            height: 1.35,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                      ],
                    ),
                  );

                  if (wide) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 5, child: historyCard),
                        const SizedBox(width: 16),
                        Expanded(flex: 5, child: riskCard),
                      ],
                    );
                  }
                  return Column(
                    children: [
                      riskCard,
                      const SizedBox(height: 16),
                      historyCard,
                    ],
                  );
                },
              ),
              const SizedBox(height: 16),

              // Earthquake History Section
              _SectionCard(
                title:
                    'Earthquakes Recorded (${report.earthquakeSearchRadiusKm.round()} km radius)',
                trailing: OutlinedButton.icon(
                  onPressed: _openUsgsEarthquakes,
                  icon: const Icon(Icons.open_in_new, size: 15),
                  label: const Text('Verify on USGS'),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Seismic classification: ${report.seismicZone}. '
                      '${report.earthquakeCount} event(s) in the loaded screening catalog '
                      'within ${report.earthquakeSearchRadiusKm.round()} km'
                      '${report.earthquakeCount > 0 ? " (max M${report.maxEarthquakeMagnitude.toStringAsFixed(1)})." : "."}',
                      style: const TextStyle(
                        fontSize: 13,
                        color: LandPastColors.textSecondary,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 12),
                    if (report.earthquakes.isEmpty)
                      const Text(
                        'No cataloged earthquakes within this radius in the loaded sample dataset.',
                        style: TextStyle(
                          fontSize: 13,
                          color: LandPastColors.textSecondary,
                        ),
                      )
                    else
                      Column(
                        children: [
                          for (
                            var i = 0;
                            i < report.earthquakes.length;
                            i++
                          ) ...[
                            _EarthquakeRow(
                              event: report.earthquakes[i],
                              dateLabel: _formatDate(
                                report.earthquakes[i].eventDate,
                              ),
                            ),
                            if (i < report.earthquakes.length - 1)
                              const Divider(height: 16),
                          ],
                        ],
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Checklist before buying or constructing
              _SectionCard(
                title:
                    'Due-Diligence Checklist Before Purchase or Construction',
                trailing: _StatusPill(
                  label:
                      '${_checkedItems.length}/${risk.checklist.length} done',
                  color: LandPastColors.primary,
                ),
                child: Column(
                  children: [
                    for (var i = 0; i < risk.checklist.length; i++)
                      CheckboxListTile(
                        value: _checkedItems.contains(i),
                        onChanged: (checked) {
                          setState(() {
                            if (checked == true) {
                              _checkedItems.add(i);
                            } else {
                              _checkedItems.remove(i);
                            }
                          });
                        },
                        dense: true,
                        controlAffinity: ListTileControlAffinity.leading,
                        contentPadding: EdgeInsets.zero,
                        activeColor: LandPastColors.primary,
                        title: Text(
                          risk.checklist[i],
                          style: TextStyle(
                            fontSize: 13,
                            color: _checkedItems.contains(i)
                                ? LandPastColors.textTertiary
                                : LandPastColors.textPrimary,
                            decoration: _checkedItems.contains(i)
                                ? TextDecoration.lineThrough
                                : null,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Minimal footer disclaimer
              Text(
                report.dataDisclaimer,
                style: const TextStyle(
                  fontSize: 12,
                  color: LandPastColors.textTertiary,
                  height: 1.45,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Legacy single-point report screen retained for compatibility.
class ReportScreen extends StatelessWidget {
  const ReportScreen({super.key, required this.report});

  final LandReport report;

  @override
  Widget build(BuildContext context) {
    final color = LandPastColors.scoreColor(report.overallScore);
    return Scaffold(
      appBar: AppBar(title: const Text('Land Risk Report')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              _SectionCard(
                title: 'Overall Risk Score',
                trailing: _StatusPill(label: report.verdict, color: color),
                child: Column(
                  children: [
                    Text(
                      '${report.overallScore}',
                      style: Theme.of(
                        context,
                      ).textTheme.displaySmall?.copyWith(color: color),
                    ),
                    const SizedBox(height: 16),
                    _SubScore('Lake bed / water body', report.waterScore),
                    _SubScore('Flood risk', report.floodScore),
                    _SubScore('Industrial history', report.industrialScore),
                    _SubScore('Landfill / dump', report.landfillScore),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.title,
    required this.child,
    this.trailing,
  });

  final String title;
  final Widget child;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.1,
                    ),
                  ),
                ),
                ?trailing,
              ],
            ),
            const SizedBox(height: 14),
            child,
          ],
        ),
      ),
    );
  }
}

class _KpiCard extends StatelessWidget {
  const _KpiCard({
    required this.label,
    required this.value,
    required this.subtitle,
    required this.accentColor,
    required this.icon,
  });

  final String label;
  final String value;
  final String subtitle;
  final Color accentColor;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 16, color: LandPastColors.textSecondary),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w500,
                      color: LandPastColors.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.4,
                color: accentColor,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12,
                color: LandPastColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.25)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11.5,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}

class _NoticeBanner extends StatelessWidget {
  const _NoticeBanner({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
      decoration: BoxDecoration(
        color: LandPastColors.noticeBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: LandPastColors.noticeBorder),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: LandPastColors.noticeText),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 12.5,
                color: LandPastColors.noticeText,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _KeyValueTable extends StatelessWidget {
  const _KeyValueTable({required this.rows});

  final List<(String, String)> rows;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < rows.length; i++) ...[
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 7),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 148,
                  child: Text(
                    rows[i].$1,
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: LandPastColors.textSecondary,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    rows[i].$2,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      height: 1.35,
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (i < rows.length - 1) const Divider(height: 1),
        ],
      ],
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 11.5,
            color: LandPastColors.textTertiary,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}

class _PaperTile extends StatelessWidget {
  const _PaperTile({required this.paper});

  final LandPaper paper;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 56,
          padding: const EdgeInsets.symmetric(vertical: 6),
          decoration: BoxDecoration(
            color: LandPastColors.surfaceMuted,
            borderRadius: BorderRadius.circular(8),
          ),
          alignment: Alignment.center,
          child: Text(
            '${paper.year}',
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 4,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    paper.documentType,
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  _StatusPill(
                    label: paper.status,
                    color: LandPastColors.noticeText,
                  ),
                ],
              ),
              const SizedBox(height: 3),
              Text(
                paper.documentNo,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: LandPastColors.primary,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                '${paper.fromParty}  →  ${paper.toParty}',
                style: const TextStyle(
                  fontSize: 12.5,
                  color: LandPastColors.textPrimary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '${paper.summary} (${paper.source})',
                style: const TextStyle(
                  fontSize: 12,
                  color: LandPastColors.textSecondary,
                  height: 1.35,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _TimelineItem extends StatelessWidget {
  const _TimelineItem({required this.event, required this.isLast});

  final LandHistoryEvent event;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final isFlag = event.landUse.toLowerCase().contains('flag');
    final dotColor = isFlag ? LandPastColors.riskHigh : LandPastColors.primary;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 44,
            child: Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(
                '${event.year}',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: LandPastColors.textSecondary,
                ),
              ),
            ),
          ),
          Column(
            children: [
              Container(
                margin: const EdgeInsets.only(top: 5),
                width: 9,
                height: 9,
                decoration: BoxDecoration(
                  color: dotColor,
                  shape: BoxShape.circle,
                ),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 1.5,
                    color: LandPastColors.border,
                    margin: const EdgeInsets.symmetric(vertical: 4),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    event.landUse,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    event.note,
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: LandPastColors.textSecondary,
                      height: 1.35,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    event.source,
                    style: const TextStyle(
                      fontSize: 11,
                      color: LandPastColors.textTertiary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EarthquakeRow extends StatelessWidget {
  const _EarthquakeRow({required this.event, required this.dateLabel});

  final EarthquakeEvent event;
  final String dateLabel;

  @override
  Widget build(BuildContext context) {
    final magColor = LandPastColors.magnitudeColor(event.magnitude);
    return Row(
      children: [
        Container(
          width: 58,
          padding: const EdgeInsets.symmetric(vertical: 6),
          decoration: BoxDecoration(
            color: magColor.withValues(alpha: 0.10),
            borderRadius: BorderRadius.circular(8),
          ),
          alignment: Alignment.center,
          child: Text(
            'M${event.magnitude.toStringAsFixed(1)}',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: magColor,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                event.locationName,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '$dateLabel · Depth ${event.depthKm.toStringAsFixed(0)} km · ${event.source}',
                style: const TextStyle(
                  fontSize: 11.5,
                  color: LandPastColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SubScore extends StatelessWidget {
  const _SubScore(this.label, this.score);

  final String label;
  final int score;

  @override
  Widget build(BuildContext context) {
    final color = LandPastColors.scoreColor(score);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          SizedBox(
            width: 162,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 12.5,
                color: LandPastColors.textSecondary,
              ),
            ),
          ),
          Expanded(
            child: LinearProgressIndicator(
              value: score / 100,
              minHeight: 7,
              color: color,
              backgroundColor: LandPastColors.surfaceMuted,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          SizedBox(
            width: 34,
            child: Text(
              '$score',
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CommunityReportDialog extends StatefulWidget {
  const CommunityReportDialog({
    super.key,
    required this.latitude,
    required this.longitude,
  });

  final double latitude;
  final double longitude;

  @override
  State<CommunityReportDialog> createState() => _CommunityReportDialogState();
}

class _CommunityReportDialogState extends State<CommunityReportDialog> {
  FeatureType _type = FeatureType.flood;
  final _note = TextEditingController();
  bool _sending = false;
  String? _error;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    setState(() {
      _sending = true;
      _error = null;
    });
    try {
      await client.land.submitReport(
        CommunityReport(
          type: _type,
          note: _note.text,
          latitude: widget.latitude,
          longitude: widget.longitude,
          createdAt: DateTime.now().toUtc(),
        ),
      );
      if (!mounted) return;
      Navigator.pop(context);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Report saved. Thank you.')));
    } catch (e) {
      if (mounted) setState(() => _error = 'Could not send: $e');
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: LandPastColors.surface,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: const Text(
        'Report a local issue',
        style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          DropdownButtonFormField<FeatureType>(
            initialValue: _type,
            decoration: const InputDecoration(labelText: 'Issue category'),
            items: const [
              DropdownMenuItem(
                value: FeatureType.flood,
                child: Text('Area floods / waterlogging'),
              ),
              DropdownMenuItem(
                value: FeatureType.waterBody,
                child: Text('Former lake, tank or pond'),
              ),
              DropdownMenuItem(
                value: FeatureType.industrial,
                child: Text('Past industrial use'),
              ),
              DropdownMenuItem(
                value: FeatureType.landfill,
                child: Text('Former dump or landfill'),
              ),
            ],
            onChanged: (v) => setState(() => _type = v ?? _type),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _note,
            maxLength: 500,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'What did you observe or verify?',
            ),
          ),
          if (_error != null) ...[
            const SizedBox(height: 6),
            Text(
              _error!,
              style: const TextStyle(
                fontSize: 12.5,
                color: LandPastColors.riskCritical,
              ),
            ),
          ],
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _sending ? null : _send,
          child: Text(_sending ? 'Saving...' : 'Submit Report'),
        ),
      ],
    );
  }
}
