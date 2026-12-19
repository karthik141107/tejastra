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

abstract class LandPaper
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  LandPaper._({
    this.id,
    required this.parcelId,
    required this.year,
    required this.documentNo,
    required this.documentType,
    required this.summary,
    required this.fromParty,
    required this.toParty,
    required this.status,
    required this.source,
  });

  factory LandPaper({
    int? id,
    required int parcelId,
    required int year,
    required String documentNo,
    required String documentType,
    required String summary,
    required String fromParty,
    required String toParty,
    required String status,
    required String source,
  }) = _LandPaperImpl;

  factory LandPaper.fromJson(Map<String, dynamic> jsonSerialization) {
    return LandPaper(
      id: jsonSerialization['id'] as int?,
      parcelId: jsonSerialization['parcelId'] as int,
      year: jsonSerialization['year'] as int,
      documentNo: jsonSerialization['documentNo'] as String,
      documentType: jsonSerialization['documentType'] as String,
      summary: jsonSerialization['summary'] as String,
      fromParty: jsonSerialization['fromParty'] as String,
      toParty: jsonSerialization['toParty'] as String,
      status: jsonSerialization['status'] as String,
      source: jsonSerialization['source'] as String,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int parcelId;

  int year;

  String documentNo;

  String documentType;

  String summary;

  String fromParty;

  String toParty;

  String status;

  String source;

  /// Returns a shallow copy of this [LandPaper]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  LandPaper copyWith({
    int? id,
    int? parcelId,
    int? year,
    String? documentNo,
    String? documentType,
    String? summary,
    String? fromParty,
    String? toParty,
    String? status,
    String? source,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LandPaper',
      if (id != null) 'id': id,
      'parcelId': parcelId,
      'year': year,
      'documentNo': documentNo,
      'documentType': documentType,
      'summary': summary,
      'fromParty': fromParty,
      'toParty': toParty,
      'status': status,
      'source': source,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LandPaper',
      if (id != null) 'id': id,
      'parcelId': parcelId,
      'year': year,
      'documentNo': documentNo,
      'documentType': documentType,
      'summary': summary,
      'fromParty': fromParty,
      'toParty': toParty,
      'status': status,
      'source': source,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LandPaperImpl extends LandPaper {
  _LandPaperImpl({
    int? id,
    required int parcelId,
    required int year,
    required String documentNo,
    required String documentType,
    required String summary,
    required String fromParty,
    required String toParty,
    required String status,
    required String source,
  }) : super._(
         id: id,
         parcelId: parcelId,
         year: year,
         documentNo: documentNo,
         documentType: documentType,
         summary: summary,
         fromParty: fromParty,
         toParty: toParty,
         status: status,
         source: source,
       );

  /// Returns a shallow copy of this [LandPaper]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  LandPaper copyWith({
    Object? id = _Undefined,
    int? parcelId,
    int? year,
    String? documentNo,
    String? documentType,
    String? summary,
    String? fromParty,
    String? toParty,
    String? status,
    String? source,
  }) {
    return LandPaper(
      id: id is int? ? id : this.id,
      parcelId: parcelId ?? this.parcelId,
      year: year ?? this.year,
      documentNo: documentNo ?? this.documentNo,
      documentType: documentType ?? this.documentType,
      summary: summary ?? this.summary,
      fromParty: fromParty ?? this.fromParty,
      toParty: toParty ?? this.toParty,
      status: status ?? this.status,
      source: source ?? this.source,
    );
  }
}
