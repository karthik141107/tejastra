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
import 'package:landpast_server/src/generated/lat_lng_point.dart' as _irgkjd20;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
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

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_ifwfe8h9.CommunityReport>,
          _is.getType<_ih91v2bc.EarthquakeEvent>,
          _is.getType<_iri8vaxa.FeatureType>,
          _is.getType<_i1q2r3va.Flag>,
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_itfmdfof.LandHistoryEvent>,
          _is.getType<_i2b9kgil.LandPaper>,
          _is.getType<_ip8o4dsi.LandReport>,
          _is.getType<_iq1qgrnc.LatLngPoint>,
          _is.getType<_i6d3gd9b.MapOverview>,
          _is.getType<_izd2u496.ParcelRecord>,
          _is.getType<_if9jvyp4.ParcelReport>,
          _is.getType<_iqrgko58.RiskFeature>,
          _is.getType<_ifwfe8h9.CommunityReport?>,
          _is.getType<_ih91v2bc.EarthquakeEvent?>,
          _is.getType<_iri8vaxa.FeatureType?>,
          _is.getType<_i1q2r3va.Flag?>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_itfmdfof.LandHistoryEvent?>,
          _is.getType<_i2b9kgil.LandPaper?>,
          _is.getType<_ip8o4dsi.LandReport?>,
          _is.getType<_iq1qgrnc.LatLngPoint?>,
          _is.getType<_i6d3gd9b.MapOverview?>,
          _is.getType<_izd2u496.ParcelRecord?>,
          _is.getType<_if9jvyp4.ParcelReport?>,
          _is.getType<_iqrgko58.RiskFeature?>,
          _is.getType<List<_i1q2r3va.Flag>>,
          _is.getType<List<String>>,
          _is.getType<List<_iqrgko58.RiskFeature>>,
          _is.getType<List<_izd2u496.ParcelRecord>>,
          _is.getType<List<_ih91v2bc.EarthquakeEvent>>,
          _is.getType<List<_iq1qgrnc.LatLngPoint>>,
          _is.getType<List<_i2b9kgil.LandPaper>>,
          _is.getType<List<_itfmdfof.LandHistoryEvent>>,
          _is.getType<List<_irgkjd20.LatLngPoint>>,
        ],
        modules: const [_isp.Protocol.new],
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

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'community_report',
      dartName: 'CommunityReport',
      schema: 'public',
      module: 'landpast',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'type',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:FeatureType',
        ),
        _isp.ColumnDefinition(
          name: 'note',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'latitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'longitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'earthquake_event',
      dartName: 'EarthquakeEvent',
      schema: 'public',
      module: 'landpast',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'eventDate',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'magnitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'depthKm',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'latitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'longitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'locationName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'source',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'land_paper',
      dartName: 'LandPaper',
      schema: 'public',
      module: 'landpast',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'parcelId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'year',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'documentNo',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'documentType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'summary',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'fromParty',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'toParty',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'source',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'parcel_record',
      dartName: 'ParcelRecord',
      schema: 'public',
      module: 'landpast',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'surveyNo',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'district',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'mandal',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'village',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'latitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'longitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'radiusM',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'zone',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'authority',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'permittedFloors',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'maxHeightM',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'floorGuidance',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'roadWidthM',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'fsiNote',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'soilType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'groundwaterNote',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'seismicZone',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'currentHolderName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'ownershipType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'khataNo',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'landClassification',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'mutationStatus',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'extentLabel',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'historySummary',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'dataSource',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'risk_feature',
      dartName: 'RiskFeature',
      schema: 'public',
      module: 'landpast',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'type',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:FeatureType',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'latitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'longitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'radiusM',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'bufferM',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'source',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'confidence',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'height',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _is.getType<_ifwfe8h9.CommunityReport?>()) {
      return (data != null ? _ifwfe8h9.CommunityReport.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ih91v2bc.EarthquakeEvent?>()) {
      return (data != null ? _ih91v2bc.EarthquakeEvent.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iri8vaxa.FeatureType?>()) {
      return (data != null ? _iri8vaxa.FeatureType.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i1q2r3va.Flag?>()) {
      return (data != null ? _i1q2r3va.Flag.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_itfmdfof.LandHistoryEvent?>()) {
      return (data != null ? _itfmdfof.LandHistoryEvent.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i2b9kgil.LandPaper?>()) {
      return (data != null ? _i2b9kgil.LandPaper.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ip8o4dsi.LandReport?>()) {
      return (data != null ? _ip8o4dsi.LandReport.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iq1qgrnc.LatLngPoint?>()) {
      return (data != null ? _iq1qgrnc.LatLngPoint.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i6d3gd9b.MapOverview?>()) {
      return (data != null ? _i6d3gd9b.MapOverview.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_izd2u496.ParcelRecord?>()) {
      return (data != null ? _izd2u496.ParcelRecord.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_if9jvyp4.ParcelReport?>()) {
      return (data != null ? _if9jvyp4.ParcelReport.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iqrgko58.RiskFeature?>()) {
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
    if (t == List<_irgkjd20.LatLngPoint>) {
      return (data as List)
              .map((e) => deserialize<_irgkjd20.LatLngPoint>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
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
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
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
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _ifwfe8h9.CommunityReport:
        return _ifwfe8h9.CommunityReport.t;
      case _ih91v2bc.EarthquakeEvent:
        return _ih91v2bc.EarthquakeEvent.t;
      case _i2b9kgil.LandPaper:
        return _i2b9kgil.LandPaper.t;
      case _izd2u496.ParcelRecord:
        return _izd2u496.ParcelRecord.t;
      case _iqrgko58.RiskFeature:
        return _iqrgko58.RiskFeature.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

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
    try {
      return _isp.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
