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
import 'feature_type.dart' as _iri8vaxa;

abstract class CommunityReport
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CommunityReport._({
    this.id,
    required this.type,
    required this.note,
    required this.latitude,
    required this.longitude,
    required this.createdAt,
  });

  factory CommunityReport({
    int? id,
    required _iri8vaxa.FeatureType type,
    required String note,
    required double latitude,
    required double longitude,
    required DateTime createdAt,
  }) = _CommunityReportImpl;

  factory CommunityReport.fromJson(Map<String, dynamic> jsonSerialization) {
    return CommunityReport(
      id: jsonSerialization['id'] as int?,
      type: _iri8vaxa.FeatureType.fromJson(
        (jsonSerialization['type'] as String),
      ),
      note: jsonSerialization['note'] as String,
      latitude: (jsonSerialization['latitude'] as num).toDouble(),
      longitude: (jsonSerialization['longitude'] as num).toDouble(),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _iri8vaxa.FeatureType type;

  String note;

  double latitude;

  double longitude;

  DateTime createdAt;

  /// Returns a shallow copy of this [CommunityReport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CommunityReport copyWith({
    int? id,
    _iri8vaxa.FeatureType? type,
    String? note,
    double? latitude,
    double? longitude,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CommunityReport',
      if (id != null) 'id': id,
      'type': type.toJson(),
      'note': note,
      'latitude': latitude,
      'longitude': longitude,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CommunityReport',
      if (id != null) 'id': id,
      'type': type.toJson(),
      'note': note,
      'latitude': latitude,
      'longitude': longitude,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CommunityReportImpl extends CommunityReport {
  _CommunityReportImpl({
    int? id,
    required _iri8vaxa.FeatureType type,
    required String note,
    required double latitude,
    required double longitude,
    required DateTime createdAt,
  }) : super._(
         id: id,
         type: type,
         note: note,
         latitude: latitude,
         longitude: longitude,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CommunityReport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CommunityReport copyWith({
    Object? id = _Undefined,
    _iri8vaxa.FeatureType? type,
    String? note,
    double? latitude,
    double? longitude,
    DateTime? createdAt,
  }) {
    return CommunityReport(
      id: id is int? ? id : this.id,
      type: type ?? this.type,
      note: note ?? this.note,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
