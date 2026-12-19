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

abstract class CommunityReport
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CommunityReport._({
    this.id,
    required this.type,
    required this.note,
    required this.latitude,
    required this.longitude,
    required this.createdAt,
  });

  factory CommunityReport({
    int? id,
    required _iri8vaxa.FeatureType type,
    required String note,
    required double latitude,
    required double longitude,
    required DateTime createdAt,
  }) = _CommunityReportImpl;

  factory CommunityReport.fromJson(Map<String, dynamic> jsonSerialization) {
    return CommunityReport(
      id: jsonSerialization['id'] as int?,
      type: _iri8vaxa.FeatureType.fromJson(
        (jsonSerialization['type'] as String),
      ),
      note: jsonSerialization['note'] as String,
      latitude: (jsonSerialization['latitude'] as num).toDouble(),
      longitude: (jsonSerialization['longitude'] as num).toDouble(),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = CommunityReportTable();

  static const db = CommunityReportRepository._();

  @override
  int? id;

  _iri8vaxa.FeatureType type;

  String note;

  double latitude;

  double longitude;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CommunityReport]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CommunityReport copyWith({
    int? id,
    _iri8vaxa.FeatureType? type,
    String? note,
    double? latitude,
    double? longitude,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CommunityReport',
      if (id != null) 'id': id,
      'type': type.toJson(),
      'note': note,
      'latitude': latitude,
      'longitude': longitude,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CommunityReport',
      if (id != null) 'id': id,
      'type': type.toJson(),
      'note': note,
      'latitude': latitude,
      'longitude': longitude,
      'createdAt': createdAt.toJson(),
    };
  }

  static CommunityReportInclude include() {
    return CommunityReportInclude._();
  }

  static CommunityReportIncludeList includeList({
    _is.WhereExpressionBuilder<CommunityReportTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CommunityReportTable>? orderBy,
    _is.OrderByListBuilder<CommunityReportTable>? orderByList,
    CommunityReportInclude? include,
  }) {
    return CommunityReportIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CommunityReport.t),
      orderByList: orderByList?.call(CommunityReport.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CommunityReportImpl extends CommunityReport {
  _CommunityReportImpl({
    int? id,
    required _iri8vaxa.FeatureType type,
    required String note,
    required double latitude,
    required double longitude,
    required DateTime createdAt,
  }) : super._(
         id: id,
         type: type,
         note: note,
         latitude: latitude,
         longitude: longitude,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CommunityReport]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CommunityReport copyWith({
    Object? id = _Undefined,
    _iri8vaxa.FeatureType? type,
    String? note,
    double? latitude,
    double? longitude,
    DateTime? createdAt,
  }) {
    return CommunityReport(
      id: id is int? ? id : this.id,
      type: type ?? this.type,
      note: note ?? this.note,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class CommunityReportUpdateTable extends _is.UpdateTable<CommunityReportTable> {
  CommunityReportUpdateTable(super.table);

  _is.ColumnValue<_iri8vaxa.FeatureType, _iri8vaxa.FeatureType> type(
    _iri8vaxa.FeatureType value,
  ) => _is.ColumnValue(
    table.type,
    value,
  );

  _is.ColumnValue<String, String> note(String value) => _is.ColumnValue(
    table.note,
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

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class CommunityReportTable extends _is.Table<int?> {
  CommunityReportTable({super.tableRelation})
    : super(tableName: 'community_report') {
    updateTable = CommunityReportUpdateTable(this);
    type = _is.ColumnEnum(
      'type',
      this,
      _is.EnumSerialization.byName,
    );
    note = _is.ColumnString(
      'note',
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
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final CommunityReportUpdateTable updateTable;

  late final _is.ColumnEnum<_iri8vaxa.FeatureType> type;

  late final _is.ColumnString note;

  late final _is.ColumnDouble latitude;

  late final _is.ColumnDouble longitude;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    type,
    note,
    latitude,
    longitude,
    createdAt,
  ];
}

class CommunityReportInclude extends _is.IncludeObject {
  CommunityReportInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CommunityReport.t;
}

class CommunityReportIncludeList extends _is.IncludeList {
  CommunityReportIncludeList._({
    _is.WhereExpressionBuilder<CommunityReportTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CommunityReport.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CommunityReport.t;
}

class CommunityReportRepository {
  const CommunityReportRepository._();

  /// Returns a list of [CommunityReport]s matching the given query parameters.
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
  Future<List<CommunityReport>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CommunityReportTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CommunityReportTable>? orderBy,
    _is.OrderByListBuilder<CommunityReportTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CommunityReport>(
      where: where?.call(CommunityReport.t),
      orderBy: orderBy?.call(CommunityReport.t),
      orderByList: orderByList?.call(CommunityReport.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CommunityReport]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CommunityReport.t`.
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
  _ida.Stream<List<CommunityReport>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CommunityReportTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CommunityReportTable>? orderBy,
    _is.OrderByListBuilder<CommunityReportTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CommunityReport>(
      where: where?.call(CommunityReport.t),
      orderBy: orderBy?.call(CommunityReport.t),
      orderByList: orderByList?.call(CommunityReport.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CommunityReport] matching the given query parameters.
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
  Future<CommunityReport?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CommunityReportTable>? where,
    int? offset,
    _is.OrderByBuilder<CommunityReportTable>? orderBy,
    _is.OrderByListBuilder<CommunityReportTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CommunityReport>(
      where: where?.call(CommunityReport.t),
      orderBy: orderBy?.call(CommunityReport.t),
      orderByList: orderByList?.call(CommunityReport.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CommunityReport] by its [id] or null if no such row exists.
  Future<CommunityReport?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CommunityReport>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CommunityReport]s in the list and returns the inserted rows.
  ///
  /// The returned [CommunityReport]s will have their `id` fields set.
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
  Future<List<CommunityReport>> insert(
    _is.DatabaseSession session,
    List<CommunityReport> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CommunityReport>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CommunityReport] and returns the inserted row.
  ///
  /// The returned [CommunityReport] will have its `id` field set.
  Future<CommunityReport> insertRow(
    _is.DatabaseSession session,
    CommunityReport row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CommunityReport>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CommunityReport]s in the list and returns the resulting rows.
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
  /// The returned [CommunityReport]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CommunityReport>> upsert(
    _is.DatabaseSession session,
    List<CommunityReport> rows, {
    required _is.ColumnSelections<CommunityReportTable> conflictColumns,
    _is.ColumnSelections<CommunityReportTable>? updateColumns,
    _is.WhereExpressionBuilder<CommunityReportTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CommunityReport>(
      rows,
      conflictColumns: conflictColumns(CommunityReport.t),
      updateColumns: updateColumns?.call(CommunityReport.t),
      updateWhere: updateWhere?.call(CommunityReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CommunityReport] and returns the resulting row.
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
  /// The returned [CommunityReport] will have its `id` field set.
  Future<CommunityReport?> upsertRow(
    _is.DatabaseSession session,
    CommunityReport row, {
    required _is.ColumnSelections<CommunityReportTable> conflictColumns,
    _is.ColumnSelections<CommunityReportTable>? updateColumns,
    _is.WhereExpressionBuilder<CommunityReportTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CommunityReport>(
      row,
      conflictColumns: conflictColumns(CommunityReport.t),
      updateColumns: updateColumns?.call(CommunityReport.t),
      updateWhere: updateWhere?.call(CommunityReport.t),
      transaction: transaction,
    );
  }

  /// Updates all [CommunityReport]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CommunityReport>> update(
    _is.DatabaseSession session,
    List<CommunityReport> rows, {
    _is.ColumnSelections<CommunityReportTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CommunityReport>(
      rows,
      columns: columns?.call(CommunityReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CommunityReport]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CommunityReport> updateRow(
    _is.DatabaseSession session,
    CommunityReport row, {
    _is.ColumnSelections<CommunityReportTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CommunityReport>(
      row,
      columns: columns?.call(CommunityReport.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CommunityReport] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CommunityReport?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CommunityReportUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CommunityReport>(
      id,
      columnValues: columnValues(CommunityReport.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CommunityReport]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CommunityReport>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CommunityReportUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<CommunityReportTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CommunityReportTable>? orderBy,
    _is.OrderByListBuilder<CommunityReportTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CommunityReport>(
      columnValues: columnValues(CommunityReport.t.updateTable),
      where: where(CommunityReport.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CommunityReport.t),
      orderByList: orderByList?.call(CommunityReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CommunityReport]s in the list and returns the deleted rows.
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
  Future<List<CommunityReport>> delete(
    _is.DatabaseSession session,
    List<CommunityReport> rows, {
    _is.OrderByBuilder<CommunityReportTable>? orderBy,
    _is.OrderByListBuilder<CommunityReportTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CommunityReport>(
      rows,
      orderBy: orderBy?.call(CommunityReport.t),
      orderByList: orderByList?.call(CommunityReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CommunityReport].
  Future<CommunityReport> deleteRow(
    _is.DatabaseSession session,
    CommunityReport row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CommunityReport>(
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
  Future<List<CommunityReport>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CommunityReportTable> where,
    _is.OrderByBuilder<CommunityReportTable>? orderBy,
    _is.OrderByListBuilder<CommunityReportTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CommunityReport>(
      where: where(CommunityReport.t),
      orderBy: orderBy?.call(CommunityReport.t),
      orderByList: orderByList?.call(CommunityReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CommunityReportTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CommunityReport>(
      where: where?.call(CommunityReport.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CommunityReport] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CommunityReportTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CommunityReport>(
      where: where(CommunityReport.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
