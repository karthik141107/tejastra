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

abstract class EarthquakeEvent
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  EarthquakeEvent._({
    this.id,
    required this.eventDate,
    required this.magnitude,
    required this.depthKm,
    required this.latitude,
    required this.longitude,
    required this.locationName,
    required this.source,
  });

  factory EarthquakeEvent({
    int? id,
    required DateTime eventDate,
    required double magnitude,
    required double depthKm,
    required double latitude,
    required double longitude,
    required String locationName,
    required String source,
  }) = _EarthquakeEventImpl;

  factory EarthquakeEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return EarthquakeEvent(
      id: jsonSerialization['id'] as int?,
      eventDate: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['eventDate'],
      ),
      magnitude: (jsonSerialization['magnitude'] as num).toDouble(),
      depthKm: (jsonSerialization['depthKm'] as num).toDouble(),
      latitude: (jsonSerialization['latitude'] as num).toDouble(),
      longitude: (jsonSerialization['longitude'] as num).toDouble(),
      locationName: jsonSerialization['locationName'] as String,
      source: jsonSerialization['source'] as String,
    );
  }

  static final t = EarthquakeEventTable();

  static const db = EarthquakeEventRepository._();

  @override
  int? id;

  DateTime eventDate;

  double magnitude;

  double depthKm;

  double latitude;

  double longitude;

  String locationName;

  String source;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [EarthquakeEvent]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  EarthquakeEvent copyWith({
    int? id,
    DateTime? eventDate,
    double? magnitude,
    double? depthKm,
    double? latitude,
    double? longitude,
    String? locationName,
    String? source,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'EarthquakeEvent',
      if (id != null) 'id': id,
      'eventDate': eventDate.toJson(),
      'magnitude': magnitude,
      'depthKm': depthKm,
      'latitude': latitude,
      'longitude': longitude,
      'locationName': locationName,
      'source': source,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'EarthquakeEvent',
      if (id != null) 'id': id,
      'eventDate': eventDate.toJson(),
      'magnitude': magnitude,
      'depthKm': depthKm,
      'latitude': latitude,
      'longitude': longitude,
      'locationName': locationName,
      'source': source,
    };
  }

  static EarthquakeEventInclude include() {
    return EarthquakeEventInclude._();
  }

  static EarthquakeEventIncludeList includeList({
    _is.WhereExpressionBuilder<EarthquakeEventTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EarthquakeEventTable>? orderBy,
    _is.OrderByListBuilder<EarthquakeEventTable>? orderByList,
    EarthquakeEventInclude? include,
  }) {
    return EarthquakeEventIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(EarthquakeEvent.t),
      orderByList: orderByList?.call(EarthquakeEvent.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _EarthquakeEventImpl extends EarthquakeEvent {
  _EarthquakeEventImpl({
    int? id,
    required DateTime eventDate,
    required double magnitude,
    required double depthKm,
    required double latitude,
    required double longitude,
    required String locationName,
    required String source,
  }) : super._(
         id: id,
         eventDate: eventDate,
         magnitude: magnitude,
         depthKm: depthKm,
         latitude: latitude,
         longitude: longitude,
         locationName: locationName,
         source: source,
       );

  /// Returns a shallow copy of this [EarthquakeEvent]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  EarthquakeEvent copyWith({
    Object? id = _Undefined,
    DateTime? eventDate,
    double? magnitude,
    double? depthKm,
    double? latitude,
    double? longitude,
    String? locationName,
    String? source,
  }) {
    return EarthquakeEvent(
      id: id is int? ? id : this.id,
      eventDate: eventDate ?? this.eventDate,
      magnitude: magnitude ?? this.magnitude,
      depthKm: depthKm ?? this.depthKm,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      locationName: locationName ?? this.locationName,
      source: source ?? this.source,
    );
  }
}

class EarthquakeEventUpdateTable extends _is.UpdateTable<EarthquakeEventTable> {
  EarthquakeEventUpdateTable(super.table);

  _is.ColumnValue<DateTime, DateTime> eventDate(DateTime value) =>
      _is.ColumnValue(
        table.eventDate,
        value,
      );

  _is.ColumnValue<double, double> magnitude(double value) => _is.ColumnValue(
    table.magnitude,
    value,
  );

  _is.ColumnValue<double, double> depthKm(double value) => _is.ColumnValue(
    table.depthKm,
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

  _is.ColumnValue<String, String> locationName(String value) => _is.ColumnValue(
    table.locationName,
    value,
  );

  _is.ColumnValue<String, String> source(String value) => _is.ColumnValue(
    table.source,
    value,
  );
}

class EarthquakeEventTable extends _is.Table<int?> {
  EarthquakeEventTable({super.tableRelation})
    : super(tableName: 'earthquake_event') {
    updateTable = EarthquakeEventUpdateTable(this);
    eventDate = _is.ColumnDateTime(
      'eventDate',
      this,
    );
    magnitude = _is.ColumnDouble(
      'magnitude',
      this,
    );
    depthKm = _is.ColumnDouble(
      'depthKm',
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
    locationName = _is.ColumnString(
      'locationName',
      this,
    );
    source = _is.ColumnString(
      'source',
      this,
    );
  }

  late final EarthquakeEventUpdateTable updateTable;

  late final _is.ColumnDateTime eventDate;

  late final _is.ColumnDouble magnitude;

  late final _is.ColumnDouble depthKm;

  late final _is.ColumnDouble latitude;

  late final _is.ColumnDouble longitude;

  late final _is.ColumnString locationName;

  late final _is.ColumnString source;

  @override
  List<_is.Column> get columns => [
    id,
    eventDate,
    magnitude,
    depthKm,
    latitude,
    longitude,
    locationName,
    source,
  ];
}

class EarthquakeEventInclude extends _is.IncludeObject {
  EarthquakeEventInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => EarthquakeEvent.t;
}

class EarthquakeEventIncludeList extends _is.IncludeList {
  EarthquakeEventIncludeList._({
    _is.WhereExpressionBuilder<EarthquakeEventTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(EarthquakeEvent.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => EarthquakeEvent.t;
}

class EarthquakeEventRepository {
  const EarthquakeEventRepository._();

  /// Returns a list of [EarthquakeEvent]s matching the given query parameters.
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
  Future<List<EarthquakeEvent>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EarthquakeEventTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EarthquakeEventTable>? orderBy,
    _is.OrderByListBuilder<EarthquakeEventTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<EarthquakeEvent>(
      where: where?.call(EarthquakeEvent.t),
      orderBy: orderBy?.call(EarthquakeEvent.t),
      orderByList: orderByList?.call(EarthquakeEvent.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [EarthquakeEvent]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `EarthquakeEvent.t`.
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
  _ida.Stream<List<EarthquakeEvent>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EarthquakeEventTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EarthquakeEventTable>? orderBy,
    _is.OrderByListBuilder<EarthquakeEventTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<EarthquakeEvent>(
      where: where?.call(EarthquakeEvent.t),
      orderBy: orderBy?.call(EarthquakeEvent.t),
      orderByList: orderByList?.call(EarthquakeEvent.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [EarthquakeEvent] matching the given query parameters.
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
  Future<EarthquakeEvent?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EarthquakeEventTable>? where,
    int? offset,
    _is.OrderByBuilder<EarthquakeEventTable>? orderBy,
    _is.OrderByListBuilder<EarthquakeEventTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<EarthquakeEvent>(
      where: where?.call(EarthquakeEvent.t),
      orderBy: orderBy?.call(EarthquakeEvent.t),
      orderByList: orderByList?.call(EarthquakeEvent.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [EarthquakeEvent] by its [id] or null if no such row exists.
  Future<EarthquakeEvent?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<EarthquakeEvent>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [EarthquakeEvent]s in the list and returns the inserted rows.
  ///
  /// The returned [EarthquakeEvent]s will have their `id` fields set.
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
  Future<List<EarthquakeEvent>> insert(
    _is.DatabaseSession session,
    List<EarthquakeEvent> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<EarthquakeEvent>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [EarthquakeEvent] and returns the inserted row.
  ///
  /// The returned [EarthquakeEvent] will have its `id` field set.
  Future<EarthquakeEvent> insertRow(
    _is.DatabaseSession session,
    EarthquakeEvent row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<EarthquakeEvent>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [EarthquakeEvent]s in the list and returns the resulting rows.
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
  /// The returned [EarthquakeEvent]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EarthquakeEvent>> upsert(
    _is.DatabaseSession session,
    List<EarthquakeEvent> rows, {
    required _is.ColumnSelections<EarthquakeEventTable> conflictColumns,
    _is.ColumnSelections<EarthquakeEventTable>? updateColumns,
    _is.WhereExpressionBuilder<EarthquakeEventTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<EarthquakeEvent>(
      rows,
      conflictColumns: conflictColumns(EarthquakeEvent.t),
      updateColumns: updateColumns?.call(EarthquakeEvent.t),
      updateWhere: updateWhere?.call(EarthquakeEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [EarthquakeEvent] and returns the resulting row.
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
  /// The returned [EarthquakeEvent] will have its `id` field set.
  Future<EarthquakeEvent?> upsertRow(
    _is.DatabaseSession session,
    EarthquakeEvent row, {
    required _is.ColumnSelections<EarthquakeEventTable> conflictColumns,
    _is.ColumnSelections<EarthquakeEventTable>? updateColumns,
    _is.WhereExpressionBuilder<EarthquakeEventTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<EarthquakeEvent>(
      row,
      conflictColumns: conflictColumns(EarthquakeEvent.t),
      updateColumns: updateColumns?.call(EarthquakeEvent.t),
      updateWhere: updateWhere?.call(EarthquakeEvent.t),
      transaction: transaction,
    );
  }

  /// Updates all [EarthquakeEvent]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EarthquakeEvent>> update(
    _is.DatabaseSession session,
    List<EarthquakeEvent> rows, {
    _is.ColumnSelections<EarthquakeEventTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<EarthquakeEvent>(
      rows,
      columns: columns?.call(EarthquakeEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [EarthquakeEvent]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<EarthquakeEvent> updateRow(
    _is.DatabaseSession session,
    EarthquakeEvent row, {
    _is.ColumnSelections<EarthquakeEventTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<EarthquakeEvent>(
      row,
      columns: columns?.call(EarthquakeEvent.t),
      transaction: transaction,
    );
  }

  /// Updates a single [EarthquakeEvent] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<EarthquakeEvent?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<EarthquakeEventUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<EarthquakeEvent>(
      id,
      columnValues: columnValues(EarthquakeEvent.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [EarthquakeEvent]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EarthquakeEvent>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<EarthquakeEventUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<EarthquakeEventTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EarthquakeEventTable>? orderBy,
    _is.OrderByListBuilder<EarthquakeEventTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<EarthquakeEvent>(
      columnValues: columnValues(EarthquakeEvent.t.updateTable),
      where: where(EarthquakeEvent.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(EarthquakeEvent.t),
      orderByList: orderByList?.call(EarthquakeEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [EarthquakeEvent]s in the list and returns the deleted rows.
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
  Future<List<EarthquakeEvent>> delete(
    _is.DatabaseSession session,
    List<EarthquakeEvent> rows, {
    _is.OrderByBuilder<EarthquakeEventTable>? orderBy,
    _is.OrderByListBuilder<EarthquakeEventTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<EarthquakeEvent>(
      rows,
      orderBy: orderBy?.call(EarthquakeEvent.t),
      orderByList: orderByList?.call(EarthquakeEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [EarthquakeEvent].
  Future<EarthquakeEvent> deleteRow(
    _is.DatabaseSession session,
    EarthquakeEvent row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<EarthquakeEvent>(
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
  Future<List<EarthquakeEvent>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<EarthquakeEventTable> where,
    _is.OrderByBuilder<EarthquakeEventTable>? orderBy,
    _is.OrderByListBuilder<EarthquakeEventTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<EarthquakeEvent>(
      where: where(EarthquakeEvent.t),
      orderBy: orderBy?.call(EarthquakeEvent.t),
      orderByList: orderByList?.call(EarthquakeEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EarthquakeEventTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<EarthquakeEvent>(
      where: where?.call(EarthquakeEvent.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [EarthquakeEvent] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<EarthquakeEventTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<EarthquakeEvent>(
      where: where(EarthquakeEvent.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
