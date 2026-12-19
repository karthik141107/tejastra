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

abstract class LandPaper
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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

  static final t = LandPaperTable();

  static const db = LandPaperRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [LandPaper]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static LandPaperInclude include() {
    return LandPaperInclude._();
  }

  static LandPaperIncludeList includeList({
    _is.WhereExpressionBuilder<LandPaperTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LandPaperTable>? orderBy,
    _is.OrderByListBuilder<LandPaperTable>? orderByList,
    LandPaperInclude? include,
  }) {
    return LandPaperIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(LandPaper.t),
      orderByList: orderByList?.call(LandPaper.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class LandPaperUpdateTable extends _is.UpdateTable<LandPaperTable> {
  LandPaperUpdateTable(super.table);

  _is.ColumnValue<int, int> parcelId(int value) => _is.ColumnValue(
    table.parcelId,
    value,
  );

  _is.ColumnValue<int, int> year(int value) => _is.ColumnValue(
    table.year,
    value,
  );

  _is.ColumnValue<String, String> documentNo(String value) => _is.ColumnValue(
    table.documentNo,
    value,
  );

  _is.ColumnValue<String, String> documentType(String value) => _is.ColumnValue(
    table.documentType,
    value,
  );

  _is.ColumnValue<String, String> summary(String value) => _is.ColumnValue(
    table.summary,
    value,
  );

  _is.ColumnValue<String, String> fromParty(String value) => _is.ColumnValue(
    table.fromParty,
    value,
  );

  _is.ColumnValue<String, String> toParty(String value) => _is.ColumnValue(
    table.toParty,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> source(String value) => _is.ColumnValue(
    table.source,
    value,
  );
}

class LandPaperTable extends _is.Table<int?> {
  LandPaperTable({super.tableRelation}) : super(tableName: 'land_paper') {
    updateTable = LandPaperUpdateTable(this);
    parcelId = _is.ColumnInt(
      'parcelId',
      this,
    );
    year = _is.ColumnInt(
      'year',
      this,
    );
    documentNo = _is.ColumnString(
      'documentNo',
      this,
    );
    documentType = _is.ColumnString(
      'documentType',
      this,
    );
    summary = _is.ColumnString(
      'summary',
      this,
    );
    fromParty = _is.ColumnString(
      'fromParty',
      this,
    );
    toParty = _is.ColumnString(
      'toParty',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
    );
    source = _is.ColumnString(
      'source',
      this,
    );
  }

  late final LandPaperUpdateTable updateTable;

  late final _is.ColumnInt parcelId;

  late final _is.ColumnInt year;

  late final _is.ColumnString documentNo;

  late final _is.ColumnString documentType;

  late final _is.ColumnString summary;

  late final _is.ColumnString fromParty;

  late final _is.ColumnString toParty;

  late final _is.ColumnString status;

  late final _is.ColumnString source;

  @override
  List<_is.Column> get columns => [
    id,
    parcelId,
    year,
    documentNo,
    documentType,
    summary,
    fromParty,
    toParty,
    status,
    source,
  ];
}

class LandPaperInclude extends _is.IncludeObject {
  LandPaperInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => LandPaper.t;
}

class LandPaperIncludeList extends _is.IncludeList {
  LandPaperIncludeList._({
    _is.WhereExpressionBuilder<LandPaperTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(LandPaper.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => LandPaper.t;
}

class LandPaperRepository {
  const LandPaperRepository._();

  /// Returns a list of [LandPaper]s matching the given query parameters.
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
  Future<List<LandPaper>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LandPaperTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LandPaperTable>? orderBy,
    _is.OrderByListBuilder<LandPaperTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<LandPaper>(
      where: where?.call(LandPaper.t),
      orderBy: orderBy?.call(LandPaper.t),
      orderByList: orderByList?.call(LandPaper.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [LandPaper]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `LandPaper.t`.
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
  _ida.Stream<List<LandPaper>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LandPaperTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LandPaperTable>? orderBy,
    _is.OrderByListBuilder<LandPaperTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<LandPaper>(
      where: where?.call(LandPaper.t),
      orderBy: orderBy?.call(LandPaper.t),
      orderByList: orderByList?.call(LandPaper.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [LandPaper] matching the given query parameters.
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
  Future<LandPaper?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LandPaperTable>? where,
    int? offset,
    _is.OrderByBuilder<LandPaperTable>? orderBy,
    _is.OrderByListBuilder<LandPaperTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<LandPaper>(
      where: where?.call(LandPaper.t),
      orderBy: orderBy?.call(LandPaper.t),
      orderByList: orderByList?.call(LandPaper.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [LandPaper] by its [id] or null if no such row exists.
  Future<LandPaper?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<LandPaper>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [LandPaper]s in the list and returns the inserted rows.
  ///
  /// The returned [LandPaper]s will have their `id` fields set.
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
  Future<List<LandPaper>> insert(
    _is.DatabaseSession session,
    List<LandPaper> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<LandPaper>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [LandPaper] and returns the inserted row.
  ///
  /// The returned [LandPaper] will have its `id` field set.
  Future<LandPaper> insertRow(
    _is.DatabaseSession session,
    LandPaper row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<LandPaper>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [LandPaper]s in the list and returns the resulting rows.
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
  /// The returned [LandPaper]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LandPaper>> upsert(
    _is.DatabaseSession session,
    List<LandPaper> rows, {
    required _is.ColumnSelections<LandPaperTable> conflictColumns,
    _is.ColumnSelections<LandPaperTable>? updateColumns,
    _is.WhereExpressionBuilder<LandPaperTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<LandPaper>(
      rows,
      conflictColumns: conflictColumns(LandPaper.t),
      updateColumns: updateColumns?.call(LandPaper.t),
      updateWhere: updateWhere?.call(LandPaper.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [LandPaper] and returns the resulting row.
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
  /// The returned [LandPaper] will have its `id` field set.
  Future<LandPaper?> upsertRow(
    _is.DatabaseSession session,
    LandPaper row, {
    required _is.ColumnSelections<LandPaperTable> conflictColumns,
    _is.ColumnSelections<LandPaperTable>? updateColumns,
    _is.WhereExpressionBuilder<LandPaperTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<LandPaper>(
      row,
      conflictColumns: conflictColumns(LandPaper.t),
      updateColumns: updateColumns?.call(LandPaper.t),
      updateWhere: updateWhere?.call(LandPaper.t),
      transaction: transaction,
    );
  }

  /// Updates all [LandPaper]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LandPaper>> update(
    _is.DatabaseSession session,
    List<LandPaper> rows, {
    _is.ColumnSelections<LandPaperTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<LandPaper>(
      rows,
      columns: columns?.call(LandPaper.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [LandPaper]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<LandPaper> updateRow(
    _is.DatabaseSession session,
    LandPaper row, {
    _is.ColumnSelections<LandPaperTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<LandPaper>(
      row,
      columns: columns?.call(LandPaper.t),
      transaction: transaction,
    );
  }

  /// Updates a single [LandPaper] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<LandPaper?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<LandPaperUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<LandPaper>(
      id,
      columnValues: columnValues(LandPaper.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [LandPaper]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LandPaper>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<LandPaperUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<LandPaperTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LandPaperTable>? orderBy,
    _is.OrderByListBuilder<LandPaperTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<LandPaper>(
      columnValues: columnValues(LandPaper.t.updateTable),
      where: where(LandPaper.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(LandPaper.t),
      orderByList: orderByList?.call(LandPaper.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [LandPaper]s in the list and returns the deleted rows.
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
  Future<List<LandPaper>> delete(
    _is.DatabaseSession session,
    List<LandPaper> rows, {
    _is.OrderByBuilder<LandPaperTable>? orderBy,
    _is.OrderByListBuilder<LandPaperTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<LandPaper>(
      rows,
      orderBy: orderBy?.call(LandPaper.t),
      orderByList: orderByList?.call(LandPaper.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [LandPaper].
  Future<LandPaper> deleteRow(
    _is.DatabaseSession session,
    LandPaper row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<LandPaper>(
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
  Future<List<LandPaper>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<LandPaperTable> where,
    _is.OrderByBuilder<LandPaperTable>? orderBy,
    _is.OrderByListBuilder<LandPaperTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<LandPaper>(
      where: where(LandPaper.t),
      orderBy: orderBy?.call(LandPaper.t),
      orderByList: orderByList?.call(LandPaper.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LandPaperTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<LandPaper>(
      where: where?.call(LandPaper.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [LandPaper] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<LandPaperTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<LandPaper>(
      where: where(LandPaper.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
