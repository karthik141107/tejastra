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
import 'feature_type.dart' as _iri8vaxa;

abstract class RiskFeature
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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

  static final t = RiskFeatureTable();

  static const db = RiskFeatureRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RiskFeature]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static RiskFeatureInclude include() {
    return RiskFeatureInclude._();
  }

  static RiskFeatureIncludeList includeList({
    _is.WhereExpressionBuilder<RiskFeatureTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RiskFeatureTable>? orderBy,
    _is.OrderByListBuilder<RiskFeatureTable>? orderByList,
    RiskFeatureInclude? include,
  }) {
    return RiskFeatureIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RiskFeature.t),
      orderByList: orderByList?.call(RiskFeature.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class RiskFeatureUpdateTable extends _is.UpdateTable<RiskFeatureTable> {
  RiskFeatureUpdateTable(super.table);

  _is.ColumnValue<_iri8vaxa.FeatureType, _iri8vaxa.FeatureType> type(
    _iri8vaxa.FeatureType value,
  ) => _is.ColumnValue(
    table.type,
    value,
  );

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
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

  _is.ColumnValue<double, double> bufferM(double value) => _is.ColumnValue(
    table.bufferM,
    value,
  );

  _is.ColumnValue<String, String> source(String value) => _is.ColumnValue(
    table.source,
    value,
  );

  _is.ColumnValue<double, double> confidence(double value) => _is.ColumnValue(
    table.confidence,
    value,
  );

  _is.ColumnValue<double, double> height(double? value) => _is.ColumnValue(
    table.height,
    value,
  );
}

class RiskFeatureTable extends _is.Table<int?> {
  RiskFeatureTable({super.tableRelation}) : super(tableName: 'risk_feature') {
    updateTable = RiskFeatureUpdateTable(this);
    type = _is.ColumnEnum(
      'type',
      this,
      _is.EnumSerialization.byName,
    );
    name = _is.ColumnString(
      'name',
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
    bufferM = _is.ColumnDouble(
      'bufferM',
      this,
    );
    source = _is.ColumnString(
      'source',
      this,
    );
    confidence = _is.ColumnDouble(
      'confidence',
      this,
    );
    height = _is.ColumnDouble(
      'height',
      this,
    );
  }

  late final RiskFeatureUpdateTable updateTable;

  late final _is.ColumnEnum<_iri8vaxa.FeatureType> type;

  late final _is.ColumnString name;

  late final _is.ColumnDouble latitude;

  late final _is.ColumnDouble longitude;

  late final _is.ColumnDouble radiusM;

  late final _is.ColumnDouble bufferM;

  late final _is.ColumnString source;

  late final _is.ColumnDouble confidence;

  late final _is.ColumnDouble height;

  @override
  List<_is.Column> get columns => [
    id,
    type,
    name,
    latitude,
    longitude,
    radiusM,
    bufferM,
    source,
    confidence,
    height,
  ];
}

class RiskFeatureInclude extends _is.IncludeObject {
  RiskFeatureInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RiskFeature.t;
}

class RiskFeatureIncludeList extends _is.IncludeList {
  RiskFeatureIncludeList._({
    _is.WhereExpressionBuilder<RiskFeatureTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RiskFeature.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RiskFeature.t;
}

class RiskFeatureRepository {
  const RiskFeatureRepository._();

  /// Returns a list of [RiskFeature]s matching the given query parameters.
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
  Future<List<RiskFeature>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RiskFeatureTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RiskFeatureTable>? orderBy,
    _is.OrderByListBuilder<RiskFeatureTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RiskFeature>(
      where: where?.call(RiskFeature.t),
      orderBy: orderBy?.call(RiskFeature.t),
      orderByList: orderByList?.call(RiskFeature.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RiskFeature]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RiskFeature.t`.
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
  _ida.Stream<List<RiskFeature>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RiskFeatureTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RiskFeatureTable>? orderBy,
    _is.OrderByListBuilder<RiskFeatureTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RiskFeature>(
      where: where?.call(RiskFeature.t),
      orderBy: orderBy?.call(RiskFeature.t),
      orderByList: orderByList?.call(RiskFeature.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RiskFeature] matching the given query parameters.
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
  Future<RiskFeature?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RiskFeatureTable>? where,
    int? offset,
    _is.OrderByBuilder<RiskFeatureTable>? orderBy,
    _is.OrderByListBuilder<RiskFeatureTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RiskFeature>(
      where: where?.call(RiskFeature.t),
      orderBy: orderBy?.call(RiskFeature.t),
      orderByList: orderByList?.call(RiskFeature.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RiskFeature] by its [id] or null if no such row exists.
  Future<RiskFeature?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RiskFeature>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RiskFeature]s in the list and returns the inserted rows.
  ///
  /// The returned [RiskFeature]s will have their `id` fields set.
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
  Future<List<RiskFeature>> insert(
    _is.DatabaseSession session,
    List<RiskFeature> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RiskFeature>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RiskFeature] and returns the inserted row.
  ///
  /// The returned [RiskFeature] will have its `id` field set.
  Future<RiskFeature> insertRow(
    _is.DatabaseSession session,
    RiskFeature row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RiskFeature>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RiskFeature]s in the list and returns the resulting rows.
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
  /// The returned [RiskFeature]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RiskFeature>> upsert(
    _is.DatabaseSession session,
    List<RiskFeature> rows, {
    required _is.ColumnSelections<RiskFeatureTable> conflictColumns,
    _is.ColumnSelections<RiskFeatureTable>? updateColumns,
    _is.WhereExpressionBuilder<RiskFeatureTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RiskFeature>(
      rows,
      conflictColumns: conflictColumns(RiskFeature.t),
      updateColumns: updateColumns?.call(RiskFeature.t),
      updateWhere: updateWhere?.call(RiskFeature.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RiskFeature] and returns the resulting row.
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
  /// The returned [RiskFeature] will have its `id` field set.
  Future<RiskFeature?> upsertRow(
    _is.DatabaseSession session,
    RiskFeature row, {
    required _is.ColumnSelections<RiskFeatureTable> conflictColumns,
    _is.ColumnSelections<RiskFeatureTable>? updateColumns,
    _is.WhereExpressionBuilder<RiskFeatureTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RiskFeature>(
      row,
      conflictColumns: conflictColumns(RiskFeature.t),
      updateColumns: updateColumns?.call(RiskFeature.t),
      updateWhere: updateWhere?.call(RiskFeature.t),
      transaction: transaction,
    );
  }

  /// Updates all [RiskFeature]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RiskFeature>> update(
    _is.DatabaseSession session,
    List<RiskFeature> rows, {
    _is.ColumnSelections<RiskFeatureTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RiskFeature>(
      rows,
      columns: columns?.call(RiskFeature.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RiskFeature]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RiskFeature> updateRow(
    _is.DatabaseSession session,
    RiskFeature row, {
    _is.ColumnSelections<RiskFeatureTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RiskFeature>(
      row,
      columns: columns?.call(RiskFeature.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RiskFeature] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RiskFeature?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RiskFeatureUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RiskFeature>(
      id,
      columnValues: columnValues(RiskFeature.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RiskFeature]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RiskFeature>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RiskFeatureUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RiskFeatureTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RiskFeatureTable>? orderBy,
    _is.OrderByListBuilder<RiskFeatureTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RiskFeature>(
      columnValues: columnValues(RiskFeature.t.updateTable),
      where: where(RiskFeature.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RiskFeature.t),
      orderByList: orderByList?.call(RiskFeature.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RiskFeature]s in the list and returns the deleted rows.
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
  Future<List<RiskFeature>> delete(
    _is.DatabaseSession session,
    List<RiskFeature> rows, {
    _is.OrderByBuilder<RiskFeatureTable>? orderBy,
    _is.OrderByListBuilder<RiskFeatureTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RiskFeature>(
      rows,
      orderBy: orderBy?.call(RiskFeature.t),
      orderByList: orderByList?.call(RiskFeature.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RiskFeature].
  Future<RiskFeature> deleteRow(
    _is.DatabaseSession session,
    RiskFeature row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RiskFeature>(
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
  Future<List<RiskFeature>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RiskFeatureTable> where,
    _is.OrderByBuilder<RiskFeatureTable>? orderBy,
    _is.OrderByListBuilder<RiskFeatureTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RiskFeature>(
      where: where(RiskFeature.t),
      orderBy: orderBy?.call(RiskFeature.t),
      orderByList: orderByList?.call(RiskFeature.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RiskFeatureTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RiskFeature>(
      where: where?.call(RiskFeature.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RiskFeature] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RiskFeatureTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RiskFeature>(
      where: where(RiskFeature.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
