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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class ParcelRecord
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ParcelRecord._({
    this.id,
    required this.surveyNo,
    required this.district,
    required this.mandal,
    required this.village,
    required this.latitude,
    required this.longitude,
    required this.radiusM,
    required this.zone,
    required this.authority,
    required this.permittedFloors,
    required this.maxHeightM,
    required this.floorGuidance,
    required this.roadWidthM,
    required this.fsiNote,
    required this.soilType,
    required this.groundwaterNote,
    required this.seismicZone,
    required this.currentHolderName,
    required this.ownershipType,
    required this.khataNo,
    required this.landClassification,
    required this.mutationStatus,
    required this.extentLabel,
    required this.historySummary,
    required this.dataSource,
  });

  factory ParcelRecord({
    int? id,
    required String surveyNo,
    required String district,
    required String mandal,
    required String village,
    required double latitude,
    required double longitude,
    required double radiusM,
    required String zone,
    required String authority,
    required int permittedFloors,
    required double maxHeightM,
    required String floorGuidance,
    required double roadWidthM,
    required String fsiNote,
    required String soilType,
    required String groundwaterNote,
    required String seismicZone,
    required String currentHolderName,
    required String ownershipType,
    required String khataNo,
    required String landClassification,
    required String mutationStatus,
    required String extentLabel,
    required String historySummary,
    required String dataSource,
  }) = _ParcelRecordImpl;

  factory ParcelRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return ParcelRecord(
      id: jsonSerialization['id'] as int?,
      surveyNo: jsonSerialization['surveyNo'] as String,
      district: jsonSerialization['district'] as String,
      mandal: jsonSerialization['mandal'] as String,
      village: jsonSerialization['village'] as String,
      latitude: (jsonSerialization['latitude'] as num).toDouble(),
      longitude: (jsonSerialization['longitude'] as num).toDouble(),
      radiusM: (jsonSerialization['radiusM'] as num).toDouble(),
      zone: jsonSerialization['zone'] as String,
      authority: jsonSerialization['authority'] as String,
      permittedFloors: jsonSerialization['permittedFloors'] as int,
      maxHeightM: (jsonSerialization['maxHeightM'] as num).toDouble(),
      floorGuidance: jsonSerialization['floorGuidance'] as String,
      roadWidthM: (jsonSerialization['roadWidthM'] as num).toDouble(),
      fsiNote: jsonSerialization['fsiNote'] as String,
      soilType: jsonSerialization['soilType'] as String,
      groundwaterNote: jsonSerialization['groundwaterNote'] as String,
      seismicZone: jsonSerialization['seismicZone'] as String,
      currentHolderName: jsonSerialization['currentHolderName'] as String,
      ownershipType: jsonSerialization['ownershipType'] as String,
      khataNo: jsonSerialization['khataNo'] as String,
      landClassification: jsonSerialization['landClassification'] as String,
      mutationStatus: jsonSerialization['mutationStatus'] as String,
      extentLabel: jsonSerialization['extentLabel'] as String,
      historySummary: jsonSerialization['historySummary'] as String,
      dataSource: jsonSerialization['dataSource'] as String,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String surveyNo;

  String district;

  String mandal;

  String village;

  double latitude;

  double longitude;

  double radiusM;

  String zone;

  String authority;

  int permittedFloors;

  double maxHeightM;

  String floorGuidance;

  double roadWidthM;

  String fsiNote;

  String soilType;

  String groundwaterNote;

  String seismicZone;

  String currentHolderName;

  String ownershipType;

  String khataNo;

  String landClassification;

  String mutationStatus;

  String extentLabel;

  String historySummary;

  String dataSource;

  /// Returns a shallow copy of this [ParcelRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ParcelRecord copyWith({
    int? id,
    String? surveyNo,
    String? district,
    String? mandal,
    String? village,
    double? latitude,
    double? longitude,
    double? radiusM,
    String? zone,
    String? authority,
    int? permittedFloors,
    double? maxHeightM,
    String? floorGuidance,
    double? roadWidthM,
    String? fsiNote,
    String? soilType,
    String? groundwaterNote,
    String? seismicZone,
    String? currentHolderName,
    String? ownershipType,
    String? khataNo,
    String? landClassification,
    String? mutationStatus,
    String? extentLabel,
    String? historySummary,
    String? dataSource,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ParcelRecord',
      if (id != null) 'id': id,
      'surveyNo': surveyNo,
      'district': district,
      'mandal': mandal,
      'village': village,
      'latitude': latitude,
      'longitude': longitude,
      'radiusM': radiusM,
      'zone': zone,
      'authority': authority,
      'permittedFloors': permittedFloors,
      'maxHeightM': maxHeightM,
      'floorGuidance': floorGuidance,
      'roadWidthM': roadWidthM,
      'fsiNote': fsiNote,
      'soilType': soilType,
      'groundwaterNote': groundwaterNote,
      'seismicZone': seismicZone,
      'currentHolderName': currentHolderName,
      'ownershipType': ownershipType,
      'khataNo': khataNo,
      'landClassification': landClassification,
      'mutationStatus': mutationStatus,
      'extentLabel': extentLabel,
      'historySummary': historySummary,
      'dataSource': dataSource,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ParcelRecord',
      if (id != null) 'id': id,
      'surveyNo': surveyNo,
      'district': district,
      'mandal': mandal,
      'village': village,
      'latitude': latitude,
      'longitude': longitude,
      'radiusM': radiusM,
      'zone': zone,
      'authority': authority,
      'permittedFloors': permittedFloors,
      'maxHeightM': maxHeightM,
      'floorGuidance': floorGuidance,
      'roadWidthM': roadWidthM,
      'fsiNote': fsiNote,
      'soilType': soilType,
      'groundwaterNote': groundwaterNote,
      'seismicZone': seismicZone,
      'currentHolderName': currentHolderName,
      'ownershipType': ownershipType,
      'khataNo': khataNo,
      'landClassification': landClassification,
      'mutationStatus': mutationStatus,
      'extentLabel': extentLabel,
      'historySummary': historySummary,
      'dataSource': dataSource,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ParcelRecordImpl extends ParcelRecord {
  _ParcelRecordImpl({
    int? id,
    required String surveyNo,
    required String district,
    required String mandal,
    required String village,
    required double latitude,
    required double longitude,
    required double radiusM,
    required String zone,
    required String authority,
    required int permittedFloors,
    required double maxHeightM,
    required String floorGuidance,
    required double roadWidthM,
    required String fsiNote,
    required String soilType,
    required String groundwaterNote,
    required String seismicZone,
    required String currentHolderName,
    required String ownershipType,
    required String khataNo,
    required String landClassification,
    required String mutationStatus,
    required String extentLabel,
    required String historySummary,
    required String dataSource,
  }) : super._(
         id: id,
         surveyNo: surveyNo,
         district: district,
         mandal: mandal,
         village: village,
         latitude: latitude,
         longitude: longitude,
         radiusM: radiusM,
         zone: zone,
         authority: authority,
         permittedFloors: permittedFloors,
         maxHeightM: maxHeightM,
         floorGuidance: floorGuidance,
         roadWidthM: roadWidthM,
         fsiNote: fsiNote,
         soilType: soilType,
         groundwaterNote: groundwaterNote,
         seismicZone: seismicZone,
         currentHolderName: currentHolderName,
         ownershipType: ownershipType,
         khataNo: khataNo,
         landClassification: landClassification,
         mutationStatus: mutationStatus,
         extentLabel: extentLabel,
         historySummary: historySummary,
         dataSource: dataSource,
       );

  /// Returns a shallow copy of this [ParcelRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ParcelRecord copyWith({
    Object? id = _Undefined,
    String? surveyNo,
    String? district,
    String? mandal,
    String? village,
    double? latitude,
    double? longitude,
    double? radiusM,
    String? zone,
    String? authority,
    int? permittedFloors,
    double? maxHeightM,
    String? floorGuidance,
    double? roadWidthM,
    String? fsiNote,
    String? soilType,
    String? groundwaterNote,
    String? seismicZone,
    String? currentHolderName,
    String? ownershipType,
    String? khataNo,
    String? landClassification,
    String? mutationStatus,
    String? extentLabel,
    String? historySummary,
    String? dataSource,
  }) {
    return ParcelRecord(
      id: id is int? ? id : this.id,
      surveyNo: surveyNo ?? this.surveyNo,
      district: district ?? this.district,
      mandal: mandal ?? this.mandal,
      village: village ?? this.village,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      radiusM: radiusM ?? this.radiusM,
      zone: zone ?? this.zone,
      authority: authority ?? this.authority,
      permittedFloors: permittedFloors ?? this.permittedFloors,
      maxHeightM: maxHeightM ?? this.maxHeightM,
      floorGuidance: floorGuidance ?? this.floorGuidance,
      roadWidthM: roadWidthM ?? this.roadWidthM,
      fsiNote: fsiNote ?? this.fsiNote,
      soilType: soilType ?? this.soilType,
      groundwaterNote: groundwaterNote ?? this.groundwaterNote,
      seismicZone: seismicZone ?? this.seismicZone,
      currentHolderName: currentHolderName ?? this.currentHolderName,
      ownershipType: ownershipType ?? this.ownershipType,
      khataNo: khataNo ?? this.khataNo,
      landClassification: landClassification ?? this.landClassification,
      mutationStatus: mutationStatus ?? this.mutationStatus,
      extentLabel: extentLabel ?? this.extentLabel,
      historySummary: historySummary ?? this.historySummary,
      dataSource: dataSource ?? this.dataSource,
    );
  }
}
