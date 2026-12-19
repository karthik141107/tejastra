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

abstract class LandHistoryEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  LandHistoryEvent._({
    required this.year,
    required this.landUse,
    required this.note,
    required this.source,
  });

  factory LandHistoryEvent({
    required int year,
    required String landUse,
    required String note,
    required String source,
  }) = _LandHistoryEventImpl;

  factory LandHistoryEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return LandHistoryEvent(
      year: jsonSerialization['year'] as int,
      landUse: jsonSerialization['landUse'] as String,
      note: jsonSerialization['note'] as String,
      source: jsonSerialization['source'] as String,
    );
  }

  int year;

  String landUse;

  String note;

  String source;

  /// Returns a shallow copy of this [LandHistoryEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  LandHistoryEvent copyWith({
    int? year,
    String? landUse,
    String? note,
    String? source,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LandHistoryEvent',
      'year': year,
      'landUse': landUse,
      'note': note,
      'source': source,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LandHistoryEvent',
      'year': year,
      'landUse': landUse,
      'note': note,
      'source': source,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _LandHistoryEventImpl extends LandHistoryEvent {
  _LandHistoryEventImpl({
    required int year,
    required String landUse,
    required String note,
    required String source,
  }) : super._(
         year: year,
         landUse: landUse,
         note: note,
         source: source,
       );

  /// Returns a shallow copy of this [LandHistoryEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  LandHistoryEvent copyWith({
    int? year,
    String? landUse,
    String? note,
    String? source,
  }) {
    return LandHistoryEvent(
      year: year ?? this.year,
      landUse: landUse ?? this.landUse,
      note: note ?? this.note,
      source: source ?? this.source,
    );
  }
}
