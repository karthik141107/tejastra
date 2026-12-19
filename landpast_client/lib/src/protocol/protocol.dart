/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:landpast_client/src/protocol/lat_lng_point.dart' as _ijch4aam;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'community_report.dart' as _ifwfe8h9;
import 'earthquake_event.dart' as _ih91v2bc;
import 'feature_type.dart' as _iri8vaxa;
import 'flag.dart' as _i1q2r3va;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'land_history_event.dart' as _itfmdfof;
import 'land_paper.dart' as _i2b9kgil;
import 'land_report.dart' as _ip8o4dsi;
import 'lat_lng_point.dart' as _iq1qgrnc;
import 'map_overview.dart' as _i6d3gd9b;
import 'parcel_record.dart' as _izd2u496;
import 'parcel_report.dart' as _if9jvyp4;
import 'risk_feature.dart' as _iqrgko58;
export 'community_report.dart';
export 'earthquake_event.dart';
export 'feature_type.dart';
export 'flag.dart';
export 'greetings/greeting.dart';
export 'land_history_event.dart';
export 'land_paper.dart';
export 'land_report.dart';
export 'lat_lng_point.dart';
export 'map_overview.dart';
export 'parcel_record.dart';
export 'parcel_report.dart';
export 'risk_feature.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_ifwfe8h9.CommunityReport>,
          _isc.getType<_ih91v2bc.EarthquakeEvent>,
          _isc.getType<_iri8vaxa.FeatureType>,
          _isc.getType<_i1q2r3va.Flag>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_itfmdfof.LandHistoryEvent>,
          _isc.getType<_i2b9kgil.LandPaper>,
          _isc.getType<_ip8o4dsi.LandReport>,
          _isc.getType<_iq1qgrnc.LatLngPoint>,
          _isc.getType<_i6d3gd9b.MapOverview>,
          _isc.getType<_izd2u496.ParcelRecord>,
          _isc.getType<_if9jvyp4.ParcelReport>,
          _isc.getType<_iqrgko58.RiskFeature>,
          _isc.getType<_ifwfe8h9.CommunityReport?>,
          _isc.getType<_ih91v2bc.EarthquakeEvent?>,
          _isc.getType<_iri8vaxa.FeatureType?>,
          _isc.getType<_i1q2r3va.Flag?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_itfmdfof.LandHistoryEvent?>,
          _isc.getType<_i2b9kgil.LandPaper?>,
          _isc.getType<_ip8o4dsi.LandReport?>,
          _isc.getType<_iq1qgrnc.LatLngPoint?>,
          _isc.getType<_i6d3gd9b.MapOverview?>,
          _isc.getType<_izd2u496.ParcelRecord?>,
          _isc.getType<_if9jvyp4.ParcelReport?>,
          _isc.getType<_iqrgko58.RiskFeature?>,
          _isc.getType<List<_i1q2r3va.Flag>>,
          _isc.getType<List<String>>,
          _isc.getType<List<_iqrgko58.RiskFeature>>,
          _isc.getType<List<_izd2u496.ParcelRecord>>,
          _isc.getType<List<_ih91v2bc.EarthquakeEvent>>,
          _isc.getType<List<_iq1qgrnc.LatLngPoint>>,
          _isc.getType<List<_i2b9kgil.LandPaper>>,
          _isc.getType<List<_itfmdfof.LandHistoryEvent>>,
          _isc.getType<List<_ijch4aam.LatLngPoint>>,
        ],
        modules: const [],
        classNames: const [
          'CommunityReport',
          'EarthquakeEvent',
          'FeatureType',
          'Flag',
          'Greeting',
          'LandHistoryEvent',
          'LandPaper',
          'LandReport',
          'LatLngPoint',
          'MapOverview',
          'ParcelRecord',
          'ParcelReport',
          'RiskFeature',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _ifwfe8h9.CommunityReport) {
      return _ifwfe8h9.CommunityReport.fromJson(data) as T;
    }
    if (t == _ih91v2bc.EarthquakeEvent) {
      return _ih91v2bc.EarthquakeEvent.fromJson(data) as T;
    }
    if (t == _iri8vaxa.FeatureType) {
      return _iri8vaxa.FeatureType.fromJson(data) as T;
    }
    if (t == _i1q2r3va.Flag) {
      return _i1q2r3va.Flag.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _itfmdfof.LandHistoryEvent) {
      return _itfmdfof.LandHistoryEvent.fromJson(data) as T;
    }
    if (t == _i2b9kgil.LandPaper) {
      return _i2b9kgil.LandPaper.fromJson(data) as T;
    }
    if (t == _ip8o4dsi.LandReport) {
      return _ip8o4dsi.LandReport.fromJson(data) as T;
    }
    if (t == _iq1qgrnc.LatLngPoint) {
      return _iq1qgrnc.LatLngPoint.fromJson(data) as T;
    }
    if (t == _i6d3gd9b.MapOverview) {
      return _i6d3gd9b.MapOverview.fromJson(data) as T;
    }
    if (t == _izd2u496.ParcelRecord) {
      return _izd2u496.ParcelRecord.fromJson(data) as T;
    }
    if (t == _if9jvyp4.ParcelReport) {
      return _if9jvyp4.ParcelReport.fromJson(data) as T;
    }
    if (t == _iqrgko58.RiskFeature) {
      return _iqrgko58.RiskFeature.fromJson(data) as T;
    }
    if (t == _isc.getType<_ifwfe8h9.CommunityReport?>()) {
      return (data != null ? _ifwfe8h9.CommunityReport.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ih91v2bc.EarthquakeEvent?>()) {
      return (data != null ? _ih91v2bc.EarthquakeEvent.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iri8vaxa.FeatureType?>()) {
      return (data != null ? _iri8vaxa.FeatureType.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i1q2r3va.Flag?>()) {
      return (data != null ? _i1q2r3va.Flag.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_itfmdfof.LandHistoryEvent?>()) {
      return (data != null ? _itfmdfof.LandHistoryEvent.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i2b9kgil.LandPaper?>()) {
      return (data != null ? _i2b9kgil.LandPaper.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ip8o4dsi.LandReport?>()) {
      return (data != null ? _ip8o4dsi.LandReport.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iq1qgrnc.LatLngPoint?>()) {
      return (data != null ? _iq1qgrnc.LatLngPoint.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i6d3gd9b.MapOverview?>()) {
      return (data != null ? _i6d3gd9b.MapOverview.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_izd2u496.ParcelRecord?>()) {
      return (data != null ? _izd2u496.ParcelRecord.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_if9jvyp4.ParcelReport?>()) {
      return (data != null ? _if9jvyp4.ParcelReport.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iqrgko58.RiskFeature?>()) {
      return (data != null ? _iqrgko58.RiskFeature.fromJson(data) : null) as T;
    }
    if (t == List<_i1q2r3va.Flag>) {
      return (data as List).map((e) => deserialize<_i1q2r3va.Flag>(e)).toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_iqrgko58.RiskFeature>) {
      return (data as List)
              .map((e) => deserialize<_iqrgko58.RiskFeature>(e))
              .toList()
          as T;
    }
    if (t == List<_izd2u496.ParcelRecord>) {
      return (data as List)
              .map((e) => deserialize<_izd2u496.ParcelRecord>(e))
              .toList()
          as T;
    }
    if (t == List<_ih91v2bc.EarthquakeEvent>) {
      return (data as List)
              .map((e) => deserialize<_ih91v2bc.EarthquakeEvent>(e))
              .toList()
          as T;
    }
    if (t == List<_iq1qgrnc.LatLngPoint>) {
      return (data as List)
              .map((e) => deserialize<_iq1qgrnc.LatLngPoint>(e))
              .toList()
          as T;
    }
    if (t == List<_i2b9kgil.LandPaper>) {
      return (data as List)
              .map((e) => deserialize<_i2b9kgil.LandPaper>(e))
              .toList()
          as T;
    }
    if (t == List<_itfmdfof.LandHistoryEvent>) {
      return (data as List)
              .map((e) => deserialize<_itfmdfof.LandHistoryEvent>(e))
              .toList()
          as T;
    }
    if (t == List<_ijch4aam.LatLngPoint>) {
      return (data as List)
              .map((e) => deserialize<_ijch4aam.LatLngPoint>(e))
              .toList()
          as T;
    }
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _ifwfe8h9.CommunityReport => 'CommunityReport',
      _ih91v2bc.EarthquakeEvent => 'EarthquakeEvent',
      _iri8vaxa.FeatureType => 'FeatureType',
      _i1q2r3va.Flag => 'Flag',
      _izw8z7ou.Greeting => 'Greeting',
      _itfmdfof.LandHistoryEvent => 'LandHistoryEvent',
      _i2b9kgil.LandPaper => 'LandPaper',
      _ip8o4dsi.LandReport => 'LandReport',
      _iq1qgrnc.LatLngPoint => 'LatLngPoint',
      _i6d3gd9b.MapOverview => 'MapOverview',
      _izd2u496.ParcelRecord => 'ParcelRecord',
      _if9jvyp4.ParcelReport => 'ParcelReport',
      _iqrgko58.RiskFeature => 'RiskFeature',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('landpast.', '');
    }

    switch (data) {
      case _ifwfe8h9.CommunityReport():
        return 'CommunityReport';
      case _ih91v2bc.EarthquakeEvent():
        return 'EarthquakeEvent';
      case _iri8vaxa.FeatureType():
        return 'FeatureType';
      case _i1q2r3va.Flag():
        return 'Flag';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _itfmdfof.LandHistoryEvent():
        return 'LandHistoryEvent';
      case _i2b9kgil.LandPaper():
        return 'LandPaper';
      case _ip8o4dsi.LandReport():
        return 'LandReport';
      case _iq1qgrnc.LatLngPoint():
        return 'LatLngPoint';
      case _i6d3gd9b.MapOverview():
        return 'MapOverview';
      case _izd2u496.ParcelRecord():
        return 'ParcelRecord';
      case _if9jvyp4.ParcelReport():
        return 'ParcelReport';
      case _iqrgko58.RiskFeature():
        return 'RiskFeature';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'CommunityReport') {
      return deserialize<_ifwfe8h9.CommunityReport>(data['data']);
    }
    if (dataClassName == 'EarthquakeEvent') {
      return deserialize<_ih91v2bc.EarthquakeEvent>(data['data']);
    }
    if (dataClassName == 'FeatureType') {
      return deserialize<_iri8vaxa.FeatureType>(data['data']);
    }
    if (dataClassName == 'Flag') {
      return deserialize<_i1q2r3va.Flag>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'LandHistoryEvent') {
      return deserialize<_itfmdfof.LandHistoryEvent>(data['data']);
    }
    if (dataClassName == 'LandPaper') {
      return deserialize<_i2b9kgil.LandPaper>(data['data']);
    }
    if (dataClassName == 'LandReport') {
      return deserialize<_ip8o4dsi.LandReport>(data['data']);
    }
    if (dataClassName == 'LatLngPoint') {
      return deserialize<_iq1qgrnc.LatLngPoint>(data['data']);
    }
    if (dataClassName == 'MapOverview') {
      return deserialize<_i6d3gd9b.MapOverview>(data['data']);
    }
    if (dataClassName == 'ParcelRecord') {
      return deserialize<_izd2u496.ParcelRecord>(data['data']);
    }
    if (dataClassName == 'ParcelReport') {
      return deserialize<_if9jvyp4.ParcelReport>(data['data']);
    }
    if (dataClassName == 'RiskFeature') {
      return deserialize<_iqrgko58.RiskFeature>(data['data']);
    }
    return super.deserializeByClassName(data);
  }

  @override
  String getModuleName() => 'landpast';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
