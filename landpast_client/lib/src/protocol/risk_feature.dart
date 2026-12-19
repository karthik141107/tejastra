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

abstract class RiskFeature
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RiskFeature._({
    this.id,
    required this.type,
    required this.name,
    required this.latitude,
    required this.longitude,
    required this.radiusM,
    required this.bufferM,
    required this.source,
    required this.confidence,
    this.height,
  });

  factory RiskFeature({
    int? id,
    required _iri8vaxa.FeatureType type,
    required String name,
    required double latitude,
    required double longitude,
    required double radiusM,
    required double bufferM,
    required String source,
    required double confidence,
    double? height,
  }) = _RiskFeatureImpl;

  factory RiskFeature.fromJson(Map<String, dynamic> jsonSerialization) {
    return RiskFeature(
      id: jsonSerialization['id'] as int?,
      type: _iri8vaxa.FeatureType.fromJson(
        (jsonSerialization['type'] as String),
      ),
      name: jsonSerialization['name'] as String,
      latitude: (jsonSerialization['latitude'] as num).toDouble(),
      longitude: (jsonSerialization['longitude'] as num).toDouble(),
      radiusM: (jsonSerialization['radiusM'] as num).toDouble(),
      bufferM: (jsonSerialization['bufferM'] as num).toDouble(),
      source: jsonSerialization['source'] as String,
      confidence: (jsonSerialization['confidence'] as num).toDouble(),
      height: (jsonSerialization['height'] as num?)?.toDouble(),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _iri8vaxa.FeatureType type;

  String name;

  double latitude;

  double longitude;

  double radiusM;

  double bufferM;

  String source;

  double confidence;

  double? height;

  /// Returns a shallow copy of this [RiskFeature]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RiskFeature copyWith({
    int? id,
    _iri8vaxa.FeatureType? type,
    String? name,
    double? latitude,
    double? longitude,
    double? radiusM,
    double? bufferM,
    String? source,
    double? confidence,
    double? height,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RiskFeature',
      if (id != null) 'id': id,
      'type': type.toJson(),
      'name': name,
      'latitude': latitude,
      'longitude': longitude,
      'radiusM': radiusM,
      'bufferM': bufferM,
      'source': source,
      'confidence': confidence,
      if (height != null) 'height': height,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RiskFeature',
      if (id != null) 'id': id,
      'type': type.toJson(),
      'name': name,
      'latitude': latitude,
      'longitude': longitude,
      'radiusM': radiusM,
      'bufferM': bufferM,
      'source': source,
      'confidence': confidence,
      if (height != null) 'height': height,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RiskFeatureImpl extends RiskFeature {
  _RiskFeatureImpl({
    int? id,
    required _iri8vaxa.FeatureType type,
    required String name,
    required double latitude,
    required double longitude,
    required double radiusM,
    required double bufferM,
    required String source,
    required double confidence,
    double? height,
  }) : super._(
         id: id,
         type: type,
         name: name,
         latitude: latitude,
         longitude: longitude,
         radiusM: radiusM,
         bufferM: bufferM,
         source: source,
         confidence: confidence,
         height: height,
       );

  /// Returns a shallow copy of this [RiskFeature]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RiskFeature copyWith({
    Object? id = _Undefined,
    _iri8vaxa.FeatureType? type,
    String? name,
    double? latitude,
    double? longitude,
    double? radiusM,
    double? bufferM,
    String? source,
    double? confidence,
    Object? height = _Undefined,
  }) {
    return RiskFeature(
      id: id is int? ? id : this.id,
      type: type ?? this.type,
      name: name ?? this.name,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      radiusM: radiusM ?? this.radiusM,
      bufferM: bufferM ?? this.bufferM,
      source: source ?? this.source,
      confidence: confidence ?? this.confidence,
      height: height is double? ? height : this.height,
    );
  }
}
