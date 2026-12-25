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

abstract class KeeperLog
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  KeeperLog._({
    this.id,
    required this.keeperId,
    required this.action,
    required this.ref,
    this.reason,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory KeeperLog({
    int? id,
    required int keeperId,
    required String action,
    required String ref,
    String? reason,
    DateTime? createdAt,
  }) = _KeeperLogImpl;

  factory KeeperLog.fromJson(Map<String, dynamic> jsonSerialization) {
    return KeeperLog(
      id: jsonSerialization['id'] as int?,
      keeperId: jsonSerialization['keeperId'] as int,
      action: jsonSerialization['action'] as String,
      ref: jsonSerialization['ref'] as String,
      reason: jsonSerialization['reason'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = KeeperLogTable();

  static const db = KeeperLogRepository._();

  @override
  int? id;

  int keeperId;

  String action;

  String ref;

  String? reason;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [KeeperLog]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  KeeperLog copyWith({
    int? id,
    int? keeperId,
    String? action,
    String? ref,
    String? reason,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'KeeperLog',
      if (id != null) 'id': id,
      'keeperId': keeperId,
      'action': action,
      'ref': ref,
      if (reason != null) 'reason': reason,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static KeeperLogInclude include() {
    return KeeperLogInclude._();
  }

  static KeeperLogIncludeList includeList({
    _is.WhereExpressionBuilder<KeeperLogTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<KeeperLogTable>? orderBy,
    _is.OrderByListBuilder<KeeperLogTable>? orderByList,
    KeeperLogInclude? include,
  }) {
    return KeeperLogIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(KeeperLog.t),
      orderByList: orderByList?.call(KeeperLog.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _KeeperLogImpl extends KeeperLog {
  _KeeperLogImpl({
    int? id,
    required int keeperId,
    required String action,
    required String ref,
    String? reason,
    DateTime? createdAt,
  }) : super._(
         id: id,
         keeperId: keeperId,
         action: action,
         ref: ref,
         reason: reason,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [KeeperLog]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  KeeperLog copyWith({
    Object? id = _Undefined,
    int? keeperId,
    String? action,
    String? ref,
    Object? reason = _Undefined,
    DateTime? createdAt,
  }) {
    return KeeperLog(
      id: id is int? ? id : this.id,
      keeperId: keeperId ?? this.keeperId,
      action: action ?? this.action,
      ref: ref ?? this.ref,
      reason: reason is String? ? reason : this.reason,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class KeeperLogUpdateTable extends _is.UpdateTable<KeeperLogTable> {
  KeeperLogUpdateTable(super.table);

  _is.ColumnValue<int, int> keeperId(int value) => _is.ColumnValue(
    table.keeperId,
    value,
  );

  _is.ColumnValue<String, String> action(String value) => _is.ColumnValue(
    table.action,
    value,
  );

  _is.ColumnValue<String, String> ref(String value) => _is.ColumnValue(
    table.ref,
    value,
  );

  _is.ColumnValue<String, String> reason(String? value) => _is.ColumnValue(
    table.reason,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class KeeperLogTable extends _is.Table<int?> {
  KeeperLogTable({super.tableRelation}) : super(tableName: 'keeper_log') {
    updateTable = KeeperLogUpdateTable(this);
    keeperId = _is.ColumnInt(
      'keeperId',
      this,
    );
    action = _is.ColumnString(
      'action',
      this,
    );
    ref = _is.ColumnString(
      'ref',
      this,
    );
    reason = _is.ColumnString(
      'reason',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final KeeperLogUpdateTable updateTable;

  late final _is.ColumnInt keeperId;

  late final _is.ColumnString action;

  late final _is.ColumnString ref;

  late final _is.ColumnString reason;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    keeperId,
    action,
    ref,
    reason,
    createdAt,
  ];
}

class KeeperLogInclude extends _is.IncludeObject {
  KeeperLogInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => KeeperLog.t;
}

class KeeperLogIncludeList extends _is.IncludeList {
  KeeperLogIncludeList._({
    _is.WhereExpressionBuilder<KeeperLogTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(KeeperLog.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => KeeperLog.t;
}

class KeeperLogRepository {
  const KeeperLogRepository._();

  /// Returns a list of [KeeperLog]s matching the given query parameters.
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
  Future<List<KeeperLog>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<KeeperLogTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<KeeperLogTable>? orderBy,
    _is.OrderByListBuilder<KeeperLogTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<KeeperLog>(
      where: where?.call(KeeperLog.t),
      orderBy: orderBy?.call(KeeperLog.t),
      orderByList: orderByList?.call(KeeperLog.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [KeeperLog]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `KeeperLog.t`.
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
  _ida.Stream<List<KeeperLog>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<KeeperLogTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<KeeperLogTable>? orderBy,
    _is.OrderByListBuilder<KeeperLogTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<KeeperLog>(
      where: where?.call(KeeperLog.t),
      orderBy: orderBy?.call(KeeperLog.t),
      orderByList: orderByList?.call(KeeperLog.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [KeeperLog] matching the given query parameters.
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
  Future<KeeperLog?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<KeeperLogTable>? where,
    int? offset,
    _is.OrderByBuilder<KeeperLogTable>? orderBy,
    _is.OrderByListBuilder<KeeperLogTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<KeeperLog>(
      where: where?.call(KeeperLog.t),
      orderBy: orderBy?.call(KeeperLog.t),
      orderByList: orderByList?.call(KeeperLog.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [KeeperLog] by its [id] or null if no such row exists.
  Future<KeeperLog?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<KeeperLog>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [KeeperLog]s in the list and returns the inserted rows.
  ///
  /// The returned [KeeperLog]s will have their `id` fields set.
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
  Future<List<KeeperLog>> insert(
    _is.DatabaseSession session,
    List<KeeperLog> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<KeeperLog>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [KeeperLog] and returns the inserted row.
  ///
  /// The returned [KeeperLog] will have its `id` field set.
  Future<KeeperLog> insertRow(
    _is.DatabaseSession session,
    KeeperLog row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<KeeperLog>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [KeeperLog]s in the list and returns the resulting rows.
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
  /// The returned [KeeperLog]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<KeeperLog>> upsert(
    _is.DatabaseSession session,
    List<KeeperLog> rows, {
    required _is.ColumnSelections<KeeperLogTable> conflictColumns,
    _is.ColumnSelections<KeeperLogTable>? updateColumns,
    _is.WhereExpressionBuilder<KeeperLogTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<KeeperLog>(
      rows,
      conflictColumns: conflictColumns(KeeperLog.t),
      updateColumns: updateColumns?.call(KeeperLog.t),
      updateWhere: updateWhere?.call(KeeperLog.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [KeeperLog] and returns the resulting row.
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
  /// The returned [KeeperLog] will have its `id` field set.
  Future<KeeperLog?> upsertRow(
    _is.DatabaseSession session,
    KeeperLog row, {
    required _is.ColumnSelections<KeeperLogTable> conflictColumns,
    _is.ColumnSelections<KeeperLogTable>? updateColumns,
    _is.WhereExpressionBuilder<KeeperLogTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<KeeperLog>(
      row,
      conflictColumns: conflictColumns(KeeperLog.t),
      updateColumns: updateColumns?.call(KeeperLog.t),
      updateWhere: updateWhere?.call(KeeperLog.t),
      transaction: transaction,
    );
  }

  /// Updates all [KeeperLog]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<KeeperLog>> update(
    _is.DatabaseSession session,
    List<KeeperLog> rows, {
    _is.ColumnSelections<KeeperLogTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<KeeperLog>(
      rows,
      columns: columns?.call(KeeperLog.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [KeeperLog]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<KeeperLog> updateRow(
    _is.DatabaseSession session,
    KeeperLog row, {
    _is.ColumnSelections<KeeperLogTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<KeeperLog>(
      row,
      columns: columns?.call(KeeperLog.t),
      transaction: transaction,
    );
  }

  /// Updates a single [KeeperLog] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<KeeperLog?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<KeeperLogUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<KeeperLog>(
      id,
      columnValues: columnValues(KeeperLog.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [KeeperLog]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<KeeperLog>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<KeeperLogUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<KeeperLogTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<KeeperLogTable>? orderBy,
    _is.OrderByListBuilder<KeeperLogTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<KeeperLog>(
      columnValues: columnValues(KeeperLog.t.updateTable),
      where: where(KeeperLog.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(KeeperLog.t),
      orderByList: orderByList?.call(KeeperLog.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [KeeperLog]s in the list and returns the deleted rows.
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
  Future<List<KeeperLog>> delete(
    _is.DatabaseSession session,
    List<KeeperLog> rows, {
    _is.OrderByBuilder<KeeperLogTable>? orderBy,
    _is.OrderByListBuilder<KeeperLogTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<KeeperLog>(
      rows,
      orderBy: orderBy?.call(KeeperLog.t),
      orderByList: orderByList?.call(KeeperLog.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [KeeperLog].
  Future<KeeperLog> deleteRow(
    _is.DatabaseSession session,
    KeeperLog row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<KeeperLog>(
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
  Future<List<KeeperLog>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<KeeperLogTable> where,
    _is.OrderByBuilder<KeeperLogTable>? orderBy,
    _is.OrderByListBuilder<KeeperLogTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<KeeperLog>(
      where: where(KeeperLog.t),
      orderBy: orderBy?.call(KeeperLog.t),
      orderByList: orderByList?.call(KeeperLog.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<KeeperLogTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<KeeperLog>(
      where: where?.call(KeeperLog.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [KeeperLog] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<KeeperLogTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<KeeperLog>(
      where: where(KeeperLog.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
