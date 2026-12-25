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

abstract class UsageDay
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  UsageDay._({
    this.id,
    required this.day,
    int? seconds,
    int? readings,
  }) : seconds = seconds ?? 0,
       readings = readings ?? 0;

  factory UsageDay({
    int? id,
    required String day,
    int? seconds,
    int? readings,
  }) = _UsageDayImpl;

  factory UsageDay.fromJson(Map<String, dynamic> jsonSerialization) {
    return UsageDay(
      id: jsonSerialization['id'] as int?,
      day: jsonSerialization['day'] as String,
      seconds: jsonSerialization['seconds'] as int?,
      readings: jsonSerialization['readings'] as int?,
    );
  }

  static final t = UsageDayTable();

  static const db = UsageDayRepository._();

  @override
  int? id;

  /// As 2026-12-25, in India's time.
  String day;

  int seconds;

  int readings;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [UsageDay]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  UsageDay copyWith({
    int? id,
    String? day,
    int? seconds,
    int? readings,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UsageDay',
      if (id != null) 'id': id,
      'day': day,
      'seconds': seconds,
      'readings': readings,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UsageDay',
      if (id != null) 'id': id,
      'day': day,
      'seconds': seconds,
      'readings': readings,
    };
  }

  static UsageDayInclude include() {
    return UsageDayInclude._();
  }

  static UsageDayIncludeList includeList({
    _is.WhereExpressionBuilder<UsageDayTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UsageDayTable>? orderBy,
    _is.OrderByListBuilder<UsageDayTable>? orderByList,
    UsageDayInclude? include,
  }) {
    return UsageDayIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(UsageDay.t),
      orderByList: orderByList?.call(UsageDay.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UsageDayImpl extends UsageDay {
  _UsageDayImpl({
    int? id,
    required String day,
    int? seconds,
    int? readings,
  }) : super._(
         id: id,
         day: day,
         seconds: seconds,
         readings: readings,
       );

  /// Returns a shallow copy of this [UsageDay]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  UsageDay copyWith({
    Object? id = _Undefined,
    String? day,
    int? seconds,
    int? readings,
  }) {
    return UsageDay(
      id: id is int? ? id : this.id,
      day: day ?? this.day,
      seconds: seconds ?? this.seconds,
      readings: readings ?? this.readings,
    );
  }
}

class UsageDayUpdateTable extends _is.UpdateTable<UsageDayTable> {
  UsageDayUpdateTable(super.table);

  _is.ColumnValue<String, String> day(String value) => _is.ColumnValue(
    table.day,
    value,
  );

  _is.ColumnValue<int, int> seconds(int value) => _is.ColumnValue(
    table.seconds,
    value,
  );

  _is.ColumnValue<int, int> readings(int value) => _is.ColumnValue(
    table.readings,
    value,
  );
}

class UsageDayTable extends _is.Table<int?> {
  UsageDayTable({super.tableRelation}) : super(tableName: 'usage_day') {
    updateTable = UsageDayUpdateTable(this);
    day = _is.ColumnString(
      'day',
      this,
    );
    seconds = _is.ColumnInt(
      'seconds',
      this,
      hasDefault: true,
    );
    readings = _is.ColumnInt(
      'readings',
      this,
      hasDefault: true,
    );
  }

  late final UsageDayUpdateTable updateTable;

  /// As 2026-12-25, in India's time.
  late final _is.ColumnString day;

  late final _is.ColumnInt seconds;

  late final _is.ColumnInt readings;

  @override
  List<_is.Column> get columns => [
    id,
    day,
    seconds,
    readings,
  ];
}

class UsageDayInclude extends _is.IncludeObject {
  UsageDayInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => UsageDay.t;
}

class UsageDayIncludeList extends _is.IncludeList {
  UsageDayIncludeList._({
    _is.WhereExpressionBuilder<UsageDayTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(UsageDay.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => UsageDay.t;
}

class UsageDayRepository {
  const UsageDayRepository._();

  /// Returns a list of [UsageDay]s matching the given query parameters.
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
  Future<List<UsageDay>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UsageDayTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UsageDayTable>? orderBy,
    _is.OrderByListBuilder<UsageDayTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<UsageDay>(
      where: where?.call(UsageDay.t),
      orderBy: orderBy?.call(UsageDay.t),
      orderByList: orderByList?.call(UsageDay.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [UsageDay]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `UsageDay.t`.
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
  _ida.Stream<List<UsageDay>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UsageDayTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UsageDayTable>? orderBy,
    _is.OrderByListBuilder<UsageDayTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<UsageDay>(
      where: where?.call(UsageDay.t),
      orderBy: orderBy?.call(UsageDay.t),
      orderByList: orderByList?.call(UsageDay.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [UsageDay] matching the given query parameters.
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
  Future<UsageDay?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UsageDayTable>? where,
    int? offset,
    _is.OrderByBuilder<UsageDayTable>? orderBy,
    _is.OrderByListBuilder<UsageDayTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<UsageDay>(
      where: where?.call(UsageDay.t),
      orderBy: orderBy?.call(UsageDay.t),
      orderByList: orderByList?.call(UsageDay.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [UsageDay] by its [id] or null if no such row exists.
  Future<UsageDay?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<UsageDay>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [UsageDay]s in the list and returns the inserted rows.
  ///
  /// The returned [UsageDay]s will have their `id` fields set.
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
  Future<List<UsageDay>> insert(
    _is.DatabaseSession session,
    List<UsageDay> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<UsageDay>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [UsageDay] and returns the inserted row.
  ///
  /// The returned [UsageDay] will have its `id` field set.
  Future<UsageDay> insertRow(
    _is.DatabaseSession session,
    UsageDay row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<UsageDay>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [UsageDay]s in the list and returns the resulting rows.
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
  /// The returned [UsageDay]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UsageDay>> upsert(
    _is.DatabaseSession session,
    List<UsageDay> rows, {
    required _is.ColumnSelections<UsageDayTable> conflictColumns,
    _is.ColumnSelections<UsageDayTable>? updateColumns,
    _is.WhereExpressionBuilder<UsageDayTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<UsageDay>(
      rows,
      conflictColumns: conflictColumns(UsageDay.t),
      updateColumns: updateColumns?.call(UsageDay.t),
      updateWhere: updateWhere?.call(UsageDay.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [UsageDay] and returns the resulting row.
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
  /// The returned [UsageDay] will have its `id` field set.
  Future<UsageDay?> upsertRow(
    _is.DatabaseSession session,
    UsageDay row, {
    required _is.ColumnSelections<UsageDayTable> conflictColumns,
    _is.ColumnSelections<UsageDayTable>? updateColumns,
    _is.WhereExpressionBuilder<UsageDayTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<UsageDay>(
      row,
      conflictColumns: conflictColumns(UsageDay.t),
      updateColumns: updateColumns?.call(UsageDay.t),
      updateWhere: updateWhere?.call(UsageDay.t),
      transaction: transaction,
    );
  }

  /// Updates all [UsageDay]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UsageDay>> update(
    _is.DatabaseSession session,
    List<UsageDay> rows, {
    _is.ColumnSelections<UsageDayTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<UsageDay>(
      rows,
      columns: columns?.call(UsageDay.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [UsageDay]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<UsageDay> updateRow(
    _is.DatabaseSession session,
    UsageDay row, {
    _is.ColumnSelections<UsageDayTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<UsageDay>(
      row,
      columns: columns?.call(UsageDay.t),
      transaction: transaction,
    );
  }

  /// Updates a single [UsageDay] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<UsageDay?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<UsageDayUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<UsageDay>(
      id,
      columnValues: columnValues(UsageDay.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [UsageDay]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UsageDay>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<UsageDayUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<UsageDayTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UsageDayTable>? orderBy,
    _is.OrderByListBuilder<UsageDayTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<UsageDay>(
      columnValues: columnValues(UsageDay.t.updateTable),
      where: where(UsageDay.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(UsageDay.t),
      orderByList: orderByList?.call(UsageDay.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [UsageDay]s in the list and returns the deleted rows.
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
  Future<List<UsageDay>> delete(
    _is.DatabaseSession session,
    List<UsageDay> rows, {
    _is.OrderByBuilder<UsageDayTable>? orderBy,
    _is.OrderByListBuilder<UsageDayTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<UsageDay>(
      rows,
      orderBy: orderBy?.call(UsageDay.t),
      orderByList: orderByList?.call(UsageDay.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [UsageDay].
  Future<UsageDay> deleteRow(
    _is.DatabaseSession session,
    UsageDay row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<UsageDay>(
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
  Future<List<UsageDay>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<UsageDayTable> where,
    _is.OrderByBuilder<UsageDayTable>? orderBy,
    _is.OrderByListBuilder<UsageDayTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<UsageDay>(
      where: where(UsageDay.t),
      orderBy: orderBy?.call(UsageDay.t),
      orderByList: orderByList?.call(UsageDay.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UsageDayTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<UsageDay>(
      where: where?.call(UsageDay.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [UsageDay] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<UsageDayTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<UsageDay>(
      where: where(UsageDay.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
