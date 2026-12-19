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
import 'parcel_record.dart' as _izd2u496;
import 'risk_feature.dart' as _iqrgko58;

abstract class MapOverview
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MapOverview._({
    required this.riskFeatures,
    required this.sampleParcels,
    required this.earthquakes,
  });

  factory MapOverview({
    required List<_iqrgko58.RiskFeature> riskFeatures,
    required List<_izd2u496.ParcelRecord> sampleParcels,
    required List<_ih91v2bc.EarthquakeEvent> earthquakes,
  }) = _MapOverviewImpl;

  factory MapOverview.fromJson(Map<String, dynamic> jsonSerialization) {
    return MapOverview(
      riskFeatures: _iza05d32.Protocol()
          .deserialize<List<_iqrgko58.RiskFeature>>(
            jsonSerialization['riskFeatures'],
          ),
      sampleParcels: _iza05d32.Protocol()
          .deserialize<List<_izd2u496.ParcelRecord>>(
            jsonSerialization['sampleParcels'],
          ),
      earthquakes: _iza05d32.Protocol()
          .deserialize<List<_ih91v2bc.EarthquakeEvent>>(
            jsonSerialization['earthquakes'],
          ),
    );
  }

  List<_iqrgko58.RiskFeature> riskFeatures;

  List<_izd2u496.ParcelRecord> sampleParcels;

  List<_ih91v2bc.EarthquakeEvent> earthquakes;

  /// Returns a shallow copy of this [MapOverview]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MapOverview copyWith({
    List<_iqrgko58.RiskFeature>? riskFeatures,
    List<_izd2u496.ParcelRecord>? sampleParcels,
    List<_ih91v2bc.EarthquakeEvent>? earthquakes,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MapOverview',
      'riskFeatures': riskFeatures.toJson(valueToJson: (v) => v.toJson()),
      'sampleParcels': sampleParcels.toJson(valueToJson: (v) => v.toJson()),
      'earthquakes': earthquakes.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MapOverview',
      'riskFeatures': riskFeatures.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'sampleParcels': sampleParcels.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'earthquakes': earthquakes.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _MapOverviewImpl extends MapOverview {
  _MapOverviewImpl({
    required List<_iqrgko58.RiskFeature> riskFeatures,
    required List<_izd2u496.ParcelRecord> sampleParcels,
    required List<_ih91v2bc.EarthquakeEvent> earthquakes,
  }) : super._(
         riskFeatures: riskFeatures,
         sampleParcels: sampleParcels,
         earthquakes: earthquakes,
       );

  /// Returns a shallow copy of this [MapOverview]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MapOverview copyWith({
    List<_iqrgko58.RiskFeature>? riskFeatures,
    List<_izd2u496.ParcelRecord>? sampleParcels,
    List<_ih91v2bc.EarthquakeEvent>? earthquakes,
  }) {
    return MapOverview(
      riskFeatures:
          riskFeatures ?? this.riskFeatures.map((e0) => e0.copyWith()).toList(),
      sampleParcels:
          sampleParcels ??
          this.sampleParcels.map((e0) => e0.copyWith()).toList(),
      earthquakes:
          earthquakes ?? this.earthquakes.map((e0) => e0.copyWith()).toList(),
    );
  }
}
