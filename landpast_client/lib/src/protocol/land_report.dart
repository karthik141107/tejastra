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
import 'flag.dart' as _i1q2r3va;

abstract class LandReport
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  LandReport._({
    required this.latitude,
    required this.longitude,
    required this.overallScore,
    required this.verdict,
    required this.waterScore,
    required this.floodScore,
    required this.industrialScore,
    required this.landfillScore,
    required this.flags,
    required this.checklist,
    required this.generatedAt,
  });

  factory LandReport({
    required double latitude,
    required double longitude,
    required int overallScore,
    required String verdict,
    required int waterScore,
    required int floodScore,
    required int industrialScore,
    required int landfillScore,
    required List<_i1q2r3va.Flag> flags,
    required List<String> checklist,
    required DateTime generatedAt,
  }) = _LandReportImpl;

  factory LandReport.fromJson(Map<String, dynamic> jsonSerialization) {
    return LandReport(
      latitude: (jsonSerialization['latitude'] as num).toDouble(),
      longitude: (jsonSerialization['longitude'] as num).toDouble(),
      overallScore: jsonSerialization['overallScore'] as int,
      verdict: jsonSerialization['verdict'] as String,
      waterScore: jsonSerialization['waterScore'] as int,
      floodScore: jsonSerialization['floodScore'] as int,
      industrialScore: jsonSerialization['industrialScore'] as int,
      landfillScore: jsonSerialization['landfillScore'] as int,
      flags: _iza05d32.Protocol().deserialize<List<_i1q2r3va.Flag>>(
        jsonSerialization['flags'],
      ),
      checklist: _iza05d32.Protocol().deserialize<List<String>>(
        jsonSerialization['checklist'],
      ),
      generatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['generatedAt'],
      ),
    );
  }

  double latitude;

  double longitude;

  int overallScore;

  String verdict;

  int waterScore;

  int floodScore;

  int industrialScore;

  int landfillScore;

  List<_i1q2r3va.Flag> flags;

  List<String> checklist;

  DateTime generatedAt;

  /// Returns a shallow copy of this [LandReport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  LandReport copyWith({
    double? latitude,
    double? longitude,
    int? overallScore,
    String? verdict,
    int? waterScore,
    int? floodScore,
    int? industrialScore,
    int? landfillScore,
    List<_i1q2r3va.Flag>? flags,
    List<String>? checklist,
    DateTime? generatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LandReport',
      'latitude': latitude,
      'longitude': longitude,
      'overallScore': overallScore,
      'verdict': verdict,
      'waterScore': waterScore,
      'floodScore': floodScore,
      'industrialScore': industrialScore,
      'landfillScore': landfillScore,
      'flags': flags.toJson(valueToJson: (v) => v.toJson()),
      'checklist': checklist.toJson(),
      'generatedAt': generatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LandReport',
      'latitude': latitude,
      'longitude': longitude,
      'overallScore': overallScore,
      'verdict': verdict,
      'waterScore': waterScore,
      'floodScore': floodScore,
      'industrialScore': industrialScore,
      'landfillScore': landfillScore,
      'flags': flags.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'checklist': checklist.toJson(),
      'generatedAt': generatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _LandReportImpl extends LandReport {
  _LandReportImpl({
    required double latitude,
    required double longitude,
    required int overallScore,
    required String verdict,
    required int waterScore,
    required int floodScore,
    required int industrialScore,
    required int landfillScore,
    required List<_i1q2r3va.Flag> flags,
    required List<String> checklist,
    required DateTime generatedAt,
  }) : super._(
         latitude: latitude,
         longitude: longitude,
         overallScore: overallScore,
         verdict: verdict,
         waterScore: waterScore,
         floodScore: floodScore,
         industrialScore: industrialScore,
         landfillScore: landfillScore,
         flags: flags,
         checklist: checklist,
         generatedAt: generatedAt,
       );

  /// Returns a shallow copy of this [LandReport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  LandReport copyWith({
    double? latitude,
    double? longitude,
    int? overallScore,
    String? verdict,
    int? waterScore,
    int? floodScore,
    int? industrialScore,
    int? landfillScore,
    List<_i1q2r3va.Flag>? flags,
    List<String>? checklist,
    DateTime? generatedAt,
  }) {
    return LandReport(
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      overallScore: overallScore ?? this.overallScore,
      verdict: verdict ?? this.verdict,
      waterScore: waterScore ?? this.waterScore,
      floodScore: floodScore ?? this.floodScore,
      industrialScore: industrialScore ?? this.industrialScore,
      landfillScore: landfillScore ?? this.landfillScore,
      flags: flags ?? this.flags.map((e0) => e0.copyWith()).toList(),
      checklist: checklist ?? this.checklist.map((e0) => e0).toList(),
      generatedAt: generatedAt ?? this.generatedAt,
    );
  }
}
