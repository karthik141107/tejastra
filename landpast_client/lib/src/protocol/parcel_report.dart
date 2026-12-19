/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:landpast_client/src/protocol/protocol.dart' as _iza05d32;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'earthquake_event.dart' as _ih91v2bc;
import 'land_history_event.dart' as _itfmdfof;
import 'land_paper.dart' as _i2b9kgil;
import 'land_report.dart' as _ip8o4dsi;
import 'lat_lng_point.dart' as _iq1qgrnc;

abstract class ParcelReport
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ParcelReport._({
    required this.points,
    required this.centroidLatitude,
    required this.centroidLongitude,
    required this.areaSqM,
    required this.areaSqYards,
    required this.areaAcres,
    required this.perimeterM,
    required this.withinTelangana,
    required this.exactRecordMatch,
    required this.districtEstimate,
    required this.mandalVillageLabel,
    required this.authority,
    required this.zone,
    required this.surveyReference,
    required this.riskReport,
    required this.permittedFloors,
    required this.maxHeightM,
    required this.floorGuidance,
    required this.roadWidthM,
    required this.fsiNote,
    required this.setbackNote,
    required this.soilType,
    required this.groundwaterNote,
    required this.seismicZone,
    required this.currentHolderName,
    required this.ownershipType,
    required this.khataNo,
    required this.landClassification,
    required this.mutationStatus,
    required this.extentLabel,
    required this.papers,
    required this.historyEvents,
    required this.earthquakeCount,
    required this.earthquakeSearchRadiusKm,
    required this.maxEarthquakeMagnitude,
    required this.earthquakes,
    required this.dataDisclaimer,
    required this.generatedAt,
  });

  factory ParcelReport({
    required List<_iq1qgrnc.LatLngPoint> points,
    required double centroidLatitude,
    required double centroidLongitude,
    required double areaSqM,
    required double areaSqYards,
    required double areaAcres,
    required double perimeterM,
    required bool withinTelangana,
    required bool exactRecordMatch,
    required String districtEstimate,
    required String mandalVillageLabel,
    required String authority,
    required String zone,
    required String surveyReference,
    required _ip8o4dsi.LandReport riskReport,
    required int permittedFloors,
    required double maxHeightM,
    required String floorGuidance,
    required double roadWidthM,
    required String fsiNote,
    required String setbackNote,
    required String soilType,
    required String groundwaterNote,
    required String seismicZone,
    required String currentHolderName,
    required String ownershipType,
    required String khataNo,
    required String landClassification,
    required String mutationStatus,
    required String extentLabel,
    required List<_i2b9kgil.LandPaper> papers,
    required List<_itfmdfof.LandHistoryEvent> historyEvents,
    required int earthquakeCount,
    required double earthquakeSearchRadiusKm,
    required double maxEarthquakeMagnitude,
    required List<_ih91v2bc.EarthquakeEvent> earthquakes,
    required String dataDisclaimer,
    required DateTime generatedAt,
  }) = _ParcelReportImpl;

  factory ParcelReport.fromJson(Map<String, dynamic> jsonSerialization) {
    return ParcelReport(
      points: _iza05d32.Protocol().deserialize<List<_iq1qgrnc.LatLngPoint>>(
        jsonSerialization['points'],
      ),
      centroidLatitude: (jsonSerialization['centroidLatitude'] as num)
          .toDouble(),
      centroidLongitude: (jsonSerialization['centroidLongitude'] as num)
          .toDouble(),
      areaSqM: (jsonSerialization['areaSqM'] as num).toDouble(),
      areaSqYards: (jsonSerialization['areaSqYards'] as num).toDouble(),
      areaAcres: (jsonSerialization['areaAcres'] as num).toDouble(),
      perimeterM: (jsonSerialization['perimeterM'] as num).toDouble(),
      withinTelangana: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['withinTelangana'],
      ),
      exactRecordMatch: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['exactRecordMatch'],
      ),
      districtEstimate: jsonSerialization['districtEstimate'] as String,
      mandalVillageLabel: jsonSerialization['mandalVillageLabel'] as String,
      authority: jsonSerialization['authority'] as String,
      zone: jsonSerialization['zone'] as String,
      surveyReference: jsonSerialization['surveyReference'] as String,
      riskReport: _iza05d32.Protocol().deserialize<_ip8o4dsi.LandReport>(
        jsonSerialization['riskReport'],
      ),
      permittedFloors: jsonSerialization['permittedFloors'] as int,
      maxHeightM: (jsonSerialization['maxHeightM'] as num).toDouble(),
      floorGuidance: jsonSerialization['floorGuidance'] as String,
      roadWidthM: (jsonSerialization['roadWidthM'] as num).toDouble(),
      fsiNote: jsonSerialization['fsiNote'] as String,
      setbackNote: jsonSerialization['setbackNote'] as String,
      soilType: jsonSerialization['soilType'] as String,
      groundwaterNote: jsonSerialization['groundwaterNote'] as String,
      seismicZone: jsonSerialization['seismicZone'] as String,
      currentHolderName: jsonSerialization['currentHolderName'] as String,
      ownershipType: jsonSerialization['ownershipType'] as String,
      khataNo: jsonSerialization['khataNo'] as String,
      landClassification: jsonSerialization['landClassification'] as String,
      mutationStatus: jsonSerialization['mutationStatus'] as String,
      extentLabel: jsonSerialization['extentLabel'] as String,
      papers: _iza05d32.Protocol().deserialize<List<_i2b9kgil.LandPaper>>(
        jsonSerialization['papers'],
      ),
      historyEvents: _iza05d32.Protocol()
          .deserialize<List<_itfmdfof.LandHistoryEvent>>(
            jsonSerialization['historyEvents'],
          ),
      earthquakeCount: jsonSerialization['earthquakeCount'] as int,
      earthquakeSearchRadiusKm:
          (jsonSerialization['earthquakeSearchRadiusKm'] as num).toDouble(),
      maxEarthquakeMagnitude:
          (jsonSerialization['maxEarthquakeMagnitude'] as num).toDouble(),
      earthquakes: _iza05d32.Protocol()
          .deserialize<List<_ih91v2bc.EarthquakeEvent>>(
            jsonSerialization['earthquakes'],
          ),
      dataDisclaimer: jsonSerialization['dataDisclaimer'] as String,
      generatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['generatedAt'],
      ),
    );
  }

  List<_iq1qgrnc.LatLngPoint> points;

  double centroidLatitude;

  double centroidLongitude;

  double areaSqM;

  double areaSqYards;

  double areaAcres;

  double perimeterM;

  bool withinTelangana;

  bool exactRecordMatch;

  String districtEstimate;

  String mandalVillageLabel;

  String authority;

  String zone;

  String surveyReference;

  _ip8o4dsi.LandReport riskReport;

  int permittedFloors;

  double maxHeightM;

  String floorGuidance;

  double roadWidthM;

  String fsiNote;

  String setbackNote;

  String soilType;

  String groundwaterNote;

  String seismicZone;

  String currentHolderName;

  String ownershipType;

  String khataNo;

  String landClassification;

  String mutationStatus;

  String extentLabel;

  List<_i2b9kgil.LandPaper> papers;

  List<_itfmdfof.LandHistoryEvent> historyEvents;

  int earthquakeCount;

  double earthquakeSearchRadiusKm;

  double maxEarthquakeMagnitude;

  List<_ih91v2bc.EarthquakeEvent> earthquakes;

  String dataDisclaimer;

  DateTime generatedAt;

  /// Returns a shallow copy of this [ParcelReport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ParcelReport copyWith({
    List<_iq1qgrnc.LatLngPoint>? points,
    double? centroidLatitude,
    double? centroidLongitude,
    double? areaSqM,
    double? areaSqYards,
    double? areaAcres,
    double? perimeterM,
    bool? withinTelangana,
    bool? exactRecordMatch,
    String? districtEstimate,
    String? mandalVillageLabel,
    String? authority,
    String? zone,
    String? surveyReference,
    _ip8o4dsi.LandReport? riskReport,
    int? permittedFloors,
    double? maxHeightM,
    String? floorGuidance,
    double? roadWidthM,
    String? fsiNote,
    String? setbackNote,
    String? soilType,
    String? groundwaterNote,
    String? seismicZone,
    String? currentHolderName,
    String? ownershipType,
    String? khataNo,
    String? landClassification,
    String? mutationStatus,
    String? extentLabel,
    List<_i2b9kgil.LandPaper>? papers,
    List<_itfmdfof.LandHistoryEvent>? historyEvents,
    int? earthquakeCount,
    double? earthquakeSearchRadiusKm,
    double? maxEarthquakeMagnitude,
    List<_ih91v2bc.EarthquakeEvent>? earthquakes,
    String? dataDisclaimer,
    DateTime? generatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ParcelReport',
      'points': points.toJson(valueToJson: (v) => v.toJson()),
      'centroidLatitude': centroidLatitude,
      'centroidLongitude': centroidLongitude,
      'areaSqM': areaSqM,
      'areaSqYards': areaSqYards,
      'areaAcres': areaAcres,
      'perimeterM': perimeterM,
      'withinTelangana': withinTelangana,
      'exactRecordMatch': exactRecordMatch,
      'districtEstimate': districtEstimate,
      'mandalVillageLabel': mandalVillageLabel,
      'authority': authority,
      'zone': zone,
      'surveyReference': surveyReference,
      'riskReport': riskReport.toJson(),
      'permittedFloors': permittedFloors,
      'maxHeightM': maxHeightM,
      'floorGuidance': floorGuidance,
      'roadWidthM': roadWidthM,
      'fsiNote': fsiNote,
      'setbackNote': setbackNote,
      'soilType': soilType,
      'groundwaterNote': groundwaterNote,
      'seismicZone': seismicZone,
      'currentHolderName': currentHolderName,
      'ownershipType': ownershipType,
      'khataNo': khataNo,
      'landClassification': landClassification,
      'mutationStatus': mutationStatus,
      'extentLabel': extentLabel,
      'papers': papers.toJson(valueToJson: (v) => v.toJson()),
      'historyEvents': historyEvents.toJson(valueToJson: (v) => v.toJson()),
      'earthquakeCount': earthquakeCount,
      'earthquakeSearchRadiusKm': earthquakeSearchRadiusKm,
      'maxEarthquakeMagnitude': maxEarthquakeMagnitude,
      'earthquakes': earthquakes.toJson(valueToJson: (v) => v.toJson()),
      'dataDisclaimer': dataDisclaimer,
      'generatedAt': generatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ParcelReport',
      'points': points.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'centroidLatitude': centroidLatitude,
      'centroidLongitude': centroidLongitude,
      'areaSqM': areaSqM,
      'areaSqYards': areaSqYards,
      'areaAcres': areaAcres,
      'perimeterM': perimeterM,
      'withinTelangana': withinTelangana,
      'exactRecordMatch': exactRecordMatch,
      'districtEstimate': districtEstimate,
      'mandalVillageLabel': mandalVillageLabel,
      'authority': authority,
      'zone': zone,
      'surveyReference': surveyReference,
      'riskReport': riskReport.toJsonForProtocol(),
      'permittedFloors': permittedFloors,
      'maxHeightM': maxHeightM,
      'floorGuidance': floorGuidance,
      'roadWidthM': roadWidthM,
      'fsiNote': fsiNote,
      'setbackNote': setbackNote,
      'soilType': soilType,
      'groundwaterNote': groundwaterNote,
      'seismicZone': seismicZone,
      'currentHolderName': currentHolderName,
      'ownershipType': ownershipType,
      'khataNo': khataNo,
      'landClassification': landClassification,
      'mutationStatus': mutationStatus,
      'extentLabel': extentLabel,
      'papers': papers.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'historyEvents': historyEvents.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'earthquakeCount': earthquakeCount,
      'earthquakeSearchRadiusKm': earthquakeSearchRadiusKm,
      'maxEarthquakeMagnitude': maxEarthquakeMagnitude,
      'earthquakes': earthquakes.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'dataDisclaimer': dataDisclaimer,
      'generatedAt': generatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ParcelReportImpl extends ParcelReport {
  _ParcelReportImpl({
    required List<_iq1qgrnc.LatLngPoint> points,
    required double centroidLatitude,
    required double centroidLongitude,
    required double areaSqM,
    required double areaSqYards,
    required double areaAcres,
    required double perimeterM,
    required bool withinTelangana,
    required bool exactRecordMatch,
    required String districtEstimate,
    required String mandalVillageLabel,
    required String authority,
    required String zone,
    required String surveyReference,
    required _ip8o4dsi.LandReport riskReport,
    required int permittedFloors,
    required double maxHeightM,
    required String floorGuidance,
    required double roadWidthM,
    required String fsiNote,
    required String setbackNote,
    required String soilType,
    required String groundwaterNote,
    required String seismicZone,
    required String currentHolderName,
    required String ownershipType,
    required String khataNo,
    required String landClassification,
    required String mutationStatus,
    required String extentLabel,
    required List<_i2b9kgil.LandPaper> papers,
    required List<_itfmdfof.LandHistoryEvent> historyEvents,
    required int earthquakeCount,
    required double earthquakeSearchRadiusKm,
    required double maxEarthquakeMagnitude,
    required List<_ih91v2bc.EarthquakeEvent> earthquakes,
    required String dataDisclaimer,
    required DateTime generatedAt,
  }) : super._(
         points: points,
         centroidLatitude: centroidLatitude,
         centroidLongitude: centroidLongitude,
         areaSqM: areaSqM,
         areaSqYards: areaSqYards,
         areaAcres: areaAcres,
         perimeterM: perimeterM,
         withinTelangana: withinTelangana,
         exactRecordMatch: exactRecordMatch,
         districtEstimate: districtEstimate,
         mandalVillageLabel: mandalVillageLabel,
         authority: authority,
         zone: zone,
         surveyReference: surveyReference,
         riskReport: riskReport,
         permittedFloors: permittedFloors,
         maxHeightM: maxHeightM,
         floorGuidance: floorGuidance,
         roadWidthM: roadWidthM,
         fsiNote: fsiNote,
         setbackNote: setbackNote,
         soilType: soilType,
         groundwaterNote: groundwaterNote,
         seismicZone: seismicZone,
         currentHolderName: currentHolderName,
         ownershipType: ownershipType,
         khataNo: khataNo,
         landClassification: landClassification,
         mutationStatus: mutationStatus,
         extentLabel: extentLabel,
         papers: papers,
         historyEvents: historyEvents,
         earthquakeCount: earthquakeCount,
         earthquakeSearchRadiusKm: earthquakeSearchRadiusKm,
         maxEarthquakeMagnitude: maxEarthquakeMagnitude,
         earthquakes: earthquakes,
         dataDisclaimer: dataDisclaimer,
         generatedAt: generatedAt,
       );

  /// Returns a shallow copy of this [ParcelReport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ParcelReport copyWith({
    List<_iq1qgrnc.LatLngPoint>? points,
    double? centroidLatitude,
    double? centroidLongitude,
    double? areaSqM,
    double? areaSqYards,
    double? areaAcres,
    double? perimeterM,
    bool? withinTelangana,
    bool? exactRecordMatch,
    String? districtEstimate,
    String? mandalVillageLabel,
    String? authority,
    String? zone,
    String? surveyReference,
    _ip8o4dsi.LandReport? riskReport,
    int? permittedFloors,
    double? maxHeightM,
    String? floorGuidance,
    double? roadWidthM,
    String? fsiNote,
    String? setbackNote,
    String? soilType,
    String? groundwaterNote,
    String? seismicZone,
    String? currentHolderName,
    String? ownershipType,
    String? khataNo,
    String? landClassification,
    String? mutationStatus,
    String? extentLabel,
    List<_i2b9kgil.LandPaper>? papers,
    List<_itfmdfof.LandHistoryEvent>? historyEvents,
    int? earthquakeCount,
    double? earthquakeSearchRadiusKm,
    double? maxEarthquakeMagnitude,
    List<_ih91v2bc.EarthquakeEvent>? earthquakes,
    String? dataDisclaimer,
    DateTime? generatedAt,
  }) {
    return ParcelReport(
      points: points ?? this.points.map((e0) => e0.copyWith()).toList(),
      centroidLatitude: centroidLatitude ?? this.centroidLatitude,
      centroidLongitude: centroidLongitude ?? this.centroidLongitude,
      areaSqM: areaSqM ?? this.areaSqM,
      areaSqYards: areaSqYards ?? this.areaSqYards,
      areaAcres: areaAcres ?? this.areaAcres,
      perimeterM: perimeterM ?? this.perimeterM,
      withinTelangana: withinTelangana ?? this.withinTelangana,
      exactRecordMatch: exactRecordMatch ?? this.exactRecordMatch,
      districtEstimate: districtEstimate ?? this.districtEstimate,
      mandalVillageLabel: mandalVillageLabel ?? this.mandalVillageLabel,
      authority: authority ?? this.authority,
      zone: zone ?? this.zone,
      surveyReference: surveyReference ?? this.surveyReference,
      riskReport: riskReport ?? this.riskReport.copyWith(),
      permittedFloors: permittedFloors ?? this.permittedFloors,
      maxHeightM: maxHeightM ?? this.maxHeightM,
      floorGuidance: floorGuidance ?? this.floorGuidance,
      roadWidthM: roadWidthM ?? this.roadWidthM,
      fsiNote: fsiNote ?? this.fsiNote,
      setbackNote: setbackNote ?? this.setbackNote,
      soilType: soilType ?? this.soilType,
      groundwaterNote: groundwaterNote ?? this.groundwaterNote,
      seismicZone: seismicZone ?? this.seismicZone,
      currentHolderName: currentHolderName ?? this.currentHolderName,
      ownershipType: ownershipType ?? this.ownershipType,
      khataNo: khataNo ?? this.khataNo,
      landClassification: landClassification ?? this.landClassification,
      mutationStatus: mutationStatus ?? this.mutationStatus,
      extentLabel: extentLabel ?? this.extentLabel,
      papers: papers ?? this.papers.map((e0) => e0.copyWith()).toList(),
      historyEvents:
          historyEvents ??
          this.historyEvents.map((e0) => e0.copyWith()).toList(),
      earthquakeCount: earthquakeCount ?? this.earthquakeCount,
      earthquakeSearchRadiusKm:
          earthquakeSearchRadiusKm ?? this.earthquakeSearchRadiusKm,
      maxEarthquakeMagnitude:
          maxEarthquakeMagnitude ?? this.maxEarthquakeMagnitude,
      earthquakes:
          earthquakes ?? this.earthquakes.map((e0) => e0.copyWith()).toList(),
      dataDisclaimer: dataDisclaimer ?? this.dataDisclaimer,
      generatedAt: generatedAt ?? this.generatedAt,
    );
  }
}
