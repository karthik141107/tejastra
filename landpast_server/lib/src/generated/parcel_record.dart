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
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;

abstract class ParcelRecord
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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

  static final t = ParcelRecordTable();

  static const db = ParcelRecordRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ParcelRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static ParcelRecordInclude include() {
    return ParcelRecordInclude._();
  }

  static ParcelRecordIncludeList includeList({
    _is.WhereExpressionBuilder<ParcelRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ParcelRecordTable>? orderBy,
    _is.OrderByListBuilder<ParcelRecordTable>? orderByList,
    ParcelRecordInclude? include,
  }) {
    return ParcelRecordIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ParcelRecord.t),
      orderByList: orderByList?.call(ParcelRecord.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class ParcelRecordUpdateTable extends _is.UpdateTable<ParcelRecordTable> {
  ParcelRecordUpdateTable(super.table);

  _is.ColumnValue<String, String> surveyNo(String value) => _is.ColumnValue(
    table.surveyNo,
    value,
  );

  _is.ColumnValue<String, String> district(String value) => _is.ColumnValue(
    table.district,
    value,
  );

  _is.ColumnValue<String, String> mandal(String value) => _is.ColumnValue(
    table.mandal,
    value,
  );

  _is.ColumnValue<String, String> village(String value) => _is.ColumnValue(
    table.village,
    value,
  );

  _is.ColumnValue<double, double> latitude(double value) => _is.ColumnValue(
    table.latitude,
    value,
  );

  _is.ColumnValue<double, double> longitude(double value) => _is.ColumnValue(
    table.longitude,
    value,
  );

  _is.ColumnValue<double, double> radiusM(double value) => _is.ColumnValue(
    table.radiusM,
    value,
  );

  _is.ColumnValue<String, String> zone(String value) => _is.ColumnValue(
    table.zone,
    value,
  );

  _is.ColumnValue<String, String> authority(String value) => _is.ColumnValue(
    table.authority,
    value,
  );

  _is.ColumnValue<int, int> permittedFloors(int value) => _is.ColumnValue(
    table.permittedFloors,
    value,
  );

  _is.ColumnValue<double, double> maxHeightM(double value) => _is.ColumnValue(
    table.maxHeightM,
    value,
  );

  _is.ColumnValue<String, String> floorGuidance(String value) =>
      _is.ColumnValue(
        table.floorGuidance,
        value,
      );

  _is.ColumnValue<double, double> roadWidthM(double value) => _is.ColumnValue(
    table.roadWidthM,
    value,
  );

  _is.ColumnValue<String, String> fsiNote(String value) => _is.ColumnValue(
    table.fsiNote,
    value,
  );

  _is.ColumnValue<String, String> soilType(String value) => _is.ColumnValue(
    table.soilType,
    value,
  );

  _is.ColumnValue<String, String> groundwaterNote(String value) =>
      _is.ColumnValue(
        table.groundwaterNote,
        value,
      );

  _is.ColumnValue<String, String> seismicZone(String value) => _is.ColumnValue(
    table.seismicZone,
    value,
  );

  _is.ColumnValue<String, String> currentHolderName(String value) =>
      _is.ColumnValue(
        table.currentHolderName,
        value,
      );

  _is.ColumnValue<String, String> ownershipType(String value) =>
      _is.ColumnValue(
        table.ownershipType,
        value,
      );

  _is.ColumnValue<String, String> khataNo(String value) => _is.ColumnValue(
    table.khataNo,
    value,
  );

  _is.ColumnValue<String, String> landClassification(String value) =>
      _is.ColumnValue(
        table.landClassification,
        value,
      );

  _is.ColumnValue<String, String> mutationStatus(String value) =>
      _is.ColumnValue(
        table.mutationStatus,
        value,
      );

  _is.ColumnValue<String, String> extentLabel(String value) => _is.ColumnValue(
    table.extentLabel,
    value,
  );

  _is.ColumnValue<String, String> historySummary(String value) =>
      _is.ColumnValue(
        table.historySummary,
        value,
      );

  _is.ColumnValue<String, String> dataSource(String value) => _is.ColumnValue(
    table.dataSource,
    value,
  );
}

class ParcelRecordTable extends _is.Table<int?> {
  ParcelRecordTable({super.tableRelation}) : super(tableName: 'parcel_record') {
    updateTable = ParcelRecordUpdateTable(this);
    surveyNo = _is.ColumnString(
      'surveyNo',
      this,
    );
    district = _is.ColumnString(
      'district',
      this,
    );
    mandal = _is.ColumnString(
      'mandal',
      this,
    );
    village = _is.ColumnString(
      'village',
      this,
    );
    latitude = _is.ColumnDouble(
      'latitude',
      this,
    );
    longitude = _is.ColumnDouble(
      'longitude',
      this,
    );
    radiusM = _is.ColumnDouble(
      'radiusM',
      this,
    );
    zone = _is.ColumnString(
      'zone',
      this,
    );
    authority = _is.ColumnString(
      'authority',
      this,
    );
    permittedFloors = _is.ColumnInt(
      'permittedFloors',
      this,
    );
    maxHeightM = _is.ColumnDouble(
      'maxHeightM',
      this,
    );
    floorGuidance = _is.ColumnString(
      'floorGuidance',
      this,
    );
    roadWidthM = _is.ColumnDouble(
      'roadWidthM',
      this,
    );
    fsiNote = _is.ColumnString(
      'fsiNote',
      this,
    );
    soilType = _is.ColumnString(
      'soilType',
      this,
    );
    groundwaterNote = _is.ColumnString(
      'groundwaterNote',
      this,
    );
    seismicZone = _is.ColumnString(
      'seismicZone',
      this,
    );
    currentHolderName = _is.ColumnString(
      'currentHolderName',
      this,
    );
    ownershipType = _is.ColumnString(
      'ownershipType',
      this,
    );
    khataNo = _is.ColumnString(
      'khataNo',
      this,
    );
    landClassification = _is.ColumnString(
      'landClassification',
      this,
    );
    mutationStatus = _is.ColumnString(
      'mutationStatus',
      this,
    );
    extentLabel = _is.ColumnString(
      'extentLabel',
      this,
    );
    historySummary = _is.ColumnString(
      'historySummary',
      this,
    );
    dataSource = _is.ColumnString(
      'dataSource',
      this,
    );
  }

  late final ParcelRecordUpdateTable updateTable;

  late final _is.ColumnString surveyNo;

  late final _is.ColumnString district;

  late final _is.ColumnString mandal;

  late final _is.ColumnString village;

  late final _is.ColumnDouble latitude;

  late final _is.ColumnDouble longitude;

  late final _is.ColumnDouble radiusM;

  late final _is.ColumnString zone;

  late final _is.ColumnString authority;

  late final _is.ColumnInt permittedFloors;

  late final _is.ColumnDouble maxHeightM;

  late final _is.ColumnString floorGuidance;

  late final _is.ColumnDouble roadWidthM;

  late final _is.ColumnString fsiNote;

  late final _is.ColumnString soilType;

  late final _is.ColumnString groundwaterNote;

  late final _is.ColumnString seismicZone;

  late final _is.ColumnString currentHolderName;

  late final _is.ColumnString ownershipType;

  late final _is.ColumnString khataNo;

  late final _is.ColumnString landClassification;

  late final _is.ColumnString mutationStatus;

  late final _is.ColumnString extentLabel;

  late final _is.ColumnString historySummary;

  late final _is.ColumnString dataSource;

  @override
  List<_is.Column> get columns => [
    id,
    surveyNo,
    district,
    mandal,
    village,
    latitude,
    longitude,
    radiusM,
    zone,
    authority,
    permittedFloors,
    maxHeightM,
    floorGuidance,
    roadWidthM,
    fsiNote,
    soilType,
    groundwaterNote,
    seismicZone,
    currentHolderName,
    ownershipType,
    khataNo,
    landClassification,
    mutationStatus,
    extentLabel,
    historySummary,
    dataSource,
  ];
}

class ParcelRecordInclude extends _is.IncludeObject {
  ParcelRecordInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ParcelRecord.t;
}

class ParcelRecordIncludeList extends _is.IncludeList {
  ParcelRecordIncludeList._({
    _is.WhereExpressionBuilder<ParcelRecordTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ParcelRecord.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ParcelRecord.t;
}

class ParcelRecordRepository {
  const ParcelRecordRepository._();

  /// Returns a list of [ParcelRecord]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<ParcelRecord>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ParcelRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ParcelRecordTable>? orderBy,
    _is.OrderByListBuilder<ParcelRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ParcelRecord>(
      where: where?.call(ParcelRecord.t),
      orderBy: orderBy?.call(ParcelRecord.t),
      orderByList: orderByList?.call(ParcelRecord.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ParcelRecord]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `ParcelRecord.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<ParcelRecord>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ParcelRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ParcelRecordTable>? orderBy,
    _is.OrderByListBuilder<ParcelRecordTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ParcelRecord>(
      where: where?.call(ParcelRecord.t),
      orderBy: orderBy?.call(ParcelRecord.t),
      orderByList: orderByList?.call(ParcelRecord.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ParcelRecord] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<ParcelRecord?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ParcelRecordTable>? where,
    int? offset,
    _is.OrderByBuilder<ParcelRecordTable>? orderBy,
    _is.OrderByListBuilder<ParcelRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ParcelRecord>(
      where: where?.call(ParcelRecord.t),
      orderBy: orderBy?.call(ParcelRecord.t),
      orderByList: orderByList?.call(ParcelRecord.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ParcelRecord] by its [id] or null if no such row exists.
  Future<ParcelRecord?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ParcelRecord>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ParcelRecord]s in the list and returns the inserted rows.
  ///
  /// The returned [ParcelRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ParcelRecord>> insert(
    _is.DatabaseSession session,
    List<ParcelRecord> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ParcelRecord>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ParcelRecord] and returns the inserted row.
  ///
  /// The returned [ParcelRecord] will have its `id` field set.
  Future<ParcelRecord> insertRow(
    _is.DatabaseSession session,
    ParcelRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ParcelRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ParcelRecord]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [ParcelRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ParcelRecord>> upsert(
    _is.DatabaseSession session,
    List<ParcelRecord> rows, {
    required _is.ColumnSelections<ParcelRecordTable> conflictColumns,
    _is.ColumnSelections<ParcelRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<ParcelRecordTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ParcelRecord>(
      rows,
      conflictColumns: conflictColumns(ParcelRecord.t),
      updateColumns: updateColumns?.call(ParcelRecord.t),
      updateWhere: updateWhere?.call(ParcelRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ParcelRecord] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [ParcelRecord] will have its `id` field set.
  Future<ParcelRecord?> upsertRow(
    _is.DatabaseSession session,
    ParcelRecord row, {
    required _is.ColumnSelections<ParcelRecordTable> conflictColumns,
    _is.ColumnSelections<ParcelRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<ParcelRecordTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ParcelRecord>(
      row,
      conflictColumns: conflictColumns(ParcelRecord.t),
      updateColumns: updateColumns?.call(ParcelRecord.t),
      updateWhere: updateWhere?.call(ParcelRecord.t),
      transaction: transaction,
    );
  }

  /// Updates all [ParcelRecord]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ParcelRecord>> update(
    _is.DatabaseSession session,
    List<ParcelRecord> rows, {
    _is.ColumnSelections<ParcelRecordTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ParcelRecord>(
      rows,
      columns: columns?.call(ParcelRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ParcelRecord]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ParcelRecord> updateRow(
    _is.DatabaseSession session,
    ParcelRecord row, {
    _is.ColumnSelections<ParcelRecordTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ParcelRecord>(
      row,
      columns: columns?.call(ParcelRecord.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ParcelRecord] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ParcelRecord?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ParcelRecordUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ParcelRecord>(
      id,
      columnValues: columnValues(ParcelRecord.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ParcelRecord]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ParcelRecord>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ParcelRecordUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ParcelRecordTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ParcelRecordTable>? orderBy,
    _is.OrderByListBuilder<ParcelRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ParcelRecord>(
      columnValues: columnValues(ParcelRecord.t.updateTable),
      where: where(ParcelRecord.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ParcelRecord.t),
      orderByList: orderByList?.call(ParcelRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ParcelRecord]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ParcelRecord>> delete(
    _is.DatabaseSession session,
    List<ParcelRecord> rows, {
    _is.OrderByBuilder<ParcelRecordTable>? orderBy,
    _is.OrderByListBuilder<ParcelRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ParcelRecord>(
      rows,
      orderBy: orderBy?.call(ParcelRecord.t),
      orderByList: orderByList?.call(ParcelRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ParcelRecord].
  Future<ParcelRecord> deleteRow(
    _is.DatabaseSession session,
    ParcelRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ParcelRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ParcelRecord>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ParcelRecordTable> where,
    _is.OrderByBuilder<ParcelRecordTable>? orderBy,
    _is.OrderByListBuilder<ParcelRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ParcelRecord>(
      where: where(ParcelRecord.t),
      orderBy: orderBy?.call(ParcelRecord.t),
      orderByList: orderByList?.call(ParcelRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ParcelRecordTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ParcelRecord>(
      where: where?.call(ParcelRecord.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ParcelRecord] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ParcelRecordTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ParcelRecord>(
      where: where(ParcelRecord.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
