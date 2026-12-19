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

abstract class Flag
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Flag._({
    required this.category,
    required this.title,
    required this.detail,
    required this.distanceM,
    required this.severity,
    required this.source,
    required this.confidence,
  });

  factory Flag({
    required _iri8vaxa.FeatureType category,
    required String title,
    required String detail,
    required double distanceM,
    required int severity,
    required String source,
    required double confidence,
  }) = _FlagImpl;

  factory Flag.fromJson(Map<String, dynamic> jsonSerialization) {
    return Flag(
      category: _iri8vaxa.FeatureType.fromJson(
        (jsonSerialization['category'] as String),
      ),
      title: jsonSerialization['title'] as String,
      detail: jsonSerialization['detail'] as String,
      distanceM: (jsonSerialization['distanceM'] as num).toDouble(),
      severity: jsonSerialization['severity'] as int,
      source: jsonSerialization['source'] as String,
      confidence: (jsonSerialization['confidence'] as num).toDouble(),
    );
  }

  _iri8vaxa.FeatureType category;

  String title;

  String detail;

  double distanceM;

  int severity;

  String source;

  double confidence;

  /// Returns a shallow copy of this [Flag]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Flag copyWith({
    _iri8vaxa.FeatureType? category,
    String? title,
    String? detail,
    double? distanceM,
    int? severity,
    String? source,
    double? confidence,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Flag',
      'category': category.toJson(),
      'title': title,
      'detail': detail,
      'distanceM': distanceM,
      'severity': severity,
      'source': source,
      'confidence': confidence,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Flag',
      'category': category.toJson(),
      'title': title,
      'detail': detail,
      'distanceM': distanceM,
      'severity': severity,
      'source': source,
      'confidence': confidence,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _FlagImpl extends Flag {
  _FlagImpl({
    required _iri8vaxa.FeatureType category,
    required String title,
    required String detail,
    required double distanceM,
    required int severity,
    required String source,
    required double confidence,
  }) : super._(
         category: category,
         title: title,
         detail: detail,
         distanceM: distanceM,
         severity: severity,
         source: source,
         confidence: confidence,
       );

  /// Returns a shallow copy of this [Flag]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Flag copyWith({
    _iri8vaxa.FeatureType? category,
    String? title,
    String? detail,
    double? distanceM,
    int? severity,
    String? source,
    double? confidence,
  }) {
    return Flag(
      category: category ?? this.category,
      title: title ?? this.title,
      detail: detail ?? this.detail,
      distanceM: distanceM ?? this.distanceM,
      severity: severity ?? this.severity,
      source: source ?? this.source,
      confidence: confidence ?? this.confidence,
    );
  }
}
