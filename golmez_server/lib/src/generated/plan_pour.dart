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

abstract class PlanPour
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  PlanPour._({
    this.id,
    required this.planId,
    required this.playerId,
    required this.value,
  });

  factory PlanPour({
    int? id,
    required int planId,
    required int playerId,
    required int value,
  }) = _PlanPourImpl;

  factory PlanPour.fromJson(Map<String, dynamic> jsonSerialization) {
    return PlanPour(
      id: jsonSerialization['id'] as int?,
      planId: jsonSerialization['planId'] as int,
      playerId: jsonSerialization['playerId'] as int,
      value: jsonSerialization['value'] as int,
    );
  }

  static final t = PlanPourTable();

  static const db = PlanPourRepository._();

  @override
  int? id;

  /// Chai for a public plan, from anyone who did not make it.
  int planId;

  int playerId;

  int value;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [PlanPour]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  PlanPour copyWith({
    int? id,
    int? planId,
    int? playerId,
    int? value,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PlanPour',
      if (id != null) 'id': id,
      'planId': planId,
      'playerId': playerId,
      'value': value,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static PlanPourInclude include() {
    return PlanPourInclude._();
  }

  static PlanPourIncludeList includeList({
    _is.WhereExpressionBuilder<PlanPourTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PlanPourTable>? orderBy,
    _is.OrderByListBuilder<PlanPourTable>? orderByList,
    PlanPourInclude? include,
  }) {
    return PlanPourIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PlanPour.t),
      orderByList: orderByList?.call(PlanPour.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PlanPourImpl extends PlanPour {
  _PlanPourImpl({
    int? id,
    required int planId,
    required int playerId,
    required int value,
  }) : super._(
         id: id,
         planId: planId,
         playerId: playerId,
         value: value,
       );

  /// Returns a shallow copy of this [PlanPour]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  PlanPour copyWith({
    Object? id = _Undefined,
    int? planId,
    int? playerId,
    int? value,
  }) {
    return PlanPour(
      id: id is int? ? id : this.id,
      planId: planId ?? this.planId,
      playerId: playerId ?? this.playerId,
      value: value ?? this.value,
    );
  }
}

class PlanPourUpdateTable extends _is.UpdateTable<PlanPourTable> {
  PlanPourUpdateTable(super.table);

  _is.ColumnValue<int, int> planId(int value) => _is.ColumnValue(
    table.planId,
    value,
  );

  _is.ColumnValue<int, int> playerId(int value) => _is.ColumnValue(
    table.playerId,
    value,
  );

  _is.ColumnValue<int, int> value(int value) => _is.ColumnValue(
    table.value,
    value,
  );
}

class PlanPourTable extends _is.Table<int?> {
  PlanPourTable({super.tableRelation}) : super(tableName: 'plan_pour') {
    updateTable = PlanPourUpdateTable(this);
    planId = _is.ColumnInt(
      'planId',
      this,
    );
    playerId = _is.ColumnInt(
      'playerId',
      this,
    );
    value = _is.ColumnInt(
      'value',
      this,
    );
  }

  late final PlanPourUpdateTable updateTable;

  /// Chai for a public plan, from anyone who did not make it.
  late final _is.ColumnInt planId;

  late final _is.ColumnInt playerId;

  late final _is.ColumnInt value;

  @override
  List<_is.Column> get columns => [
    id,
    planId,
    playerId,
    value,
  ];
}

class PlanPourInclude extends _is.IncludeObject {
  PlanPourInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => PlanPour.t;
}

class PlanPourIncludeList extends _is.IncludeList {
  PlanPourIncludeList._({
    _is.WhereExpressionBuilder<PlanPourTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(PlanPour.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => PlanPour.t;
}

class PlanPourRepository {
  const PlanPourRepository._();

  /// Returns a list of [PlanPour]s matching the given query parameters.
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
  Future<List<PlanPour>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PlanPourTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PlanPourTable>? orderBy,
    _is.OrderByListBuilder<PlanPourTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<PlanPour>(
      where: where?.call(PlanPour.t),
      orderBy: orderBy?.call(PlanPour.t),
      orderByList: orderByList?.call(PlanPour.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [PlanPour]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `PlanPour.t`.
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
  _ida.Stream<List<PlanPour>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PlanPourTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PlanPourTable>? orderBy,
    _is.OrderByListBuilder<PlanPourTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<PlanPour>(
      where: where?.call(PlanPour.t),
      orderBy: orderBy?.call(PlanPour.t),
      orderByList: orderByList?.call(PlanPour.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [PlanPour] matching the given query parameters.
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
  Future<PlanPour?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PlanPourTable>? where,
    int? offset,
    _is.OrderByBuilder<PlanPourTable>? orderBy,
    _is.OrderByListBuilder<PlanPourTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<PlanPour>(
      where: where?.call(PlanPour.t),
      orderBy: orderBy?.call(PlanPour.t),
      orderByList: orderByList?.call(PlanPour.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [PlanPour] by its [id] or null if no such row exists.
  Future<PlanPour?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<PlanPour>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [PlanPour]s in the list and returns the inserted rows.
  ///
  /// The returned [PlanPour]s will have their `id` fields set.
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
  Future<List<PlanPour>> insert(
    _is.DatabaseSession session,
    List<PlanPour> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<PlanPour>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [PlanPour] and returns the inserted row.
  ///
  /// The returned [PlanPour] will have its `id` field set.
  Future<PlanPour> insertRow(
    _is.DatabaseSession session,
    PlanPour row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<PlanPour>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [PlanPour]s in the list and returns the resulting rows.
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
  /// The returned [PlanPour]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PlanPour>> upsert(
    _is.DatabaseSession session,
    List<PlanPour> rows, {
    required _is.ColumnSelections<PlanPourTable> conflictColumns,
    _is.ColumnSelections<PlanPourTable>? updateColumns,
    _is.WhereExpressionBuilder<PlanPourTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<PlanPour>(
      rows,
      conflictColumns: conflictColumns(PlanPour.t),
      updateColumns: updateColumns?.call(PlanPour.t),
      updateWhere: updateWhere?.call(PlanPour.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [PlanPour] and returns the resulting row.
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
  /// The returned [PlanPour] will have its `id` field set.
  Future<PlanPour?> upsertRow(
    _is.DatabaseSession session,
    PlanPour row, {
    required _is.ColumnSelections<PlanPourTable> conflictColumns,
    _is.ColumnSelections<PlanPourTable>? updateColumns,
    _is.WhereExpressionBuilder<PlanPourTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<PlanPour>(
      row,
      conflictColumns: conflictColumns(PlanPour.t),
      updateColumns: updateColumns?.call(PlanPour.t),
      updateWhere: updateWhere?.call(PlanPour.t),
      transaction: transaction,
    );
  }

  /// Updates all [PlanPour]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PlanPour>> update(
    _is.DatabaseSession session,
    List<PlanPour> rows, {
    _is.ColumnSelections<PlanPourTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<PlanPour>(
      rows,
      columns: columns?.call(PlanPour.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [PlanPour]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<PlanPour> updateRow(
    _is.DatabaseSession session,
    PlanPour row, {
    _is.ColumnSelections<PlanPourTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<PlanPour>(
      row,
      columns: columns?.call(PlanPour.t),
      transaction: transaction,
    );
  }

  /// Updates a single [PlanPour] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<PlanPour?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<PlanPourUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<PlanPour>(
      id,
      columnValues: columnValues(PlanPour.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [PlanPour]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PlanPour>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<PlanPourUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<PlanPourTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PlanPourTable>? orderBy,
    _is.OrderByListBuilder<PlanPourTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<PlanPour>(
      columnValues: columnValues(PlanPour.t.updateTable),
      where: where(PlanPour.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PlanPour.t),
      orderByList: orderByList?.call(PlanPour.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [PlanPour]s in the list and returns the deleted rows.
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
  Future<List<PlanPour>> delete(
    _is.DatabaseSession session,
    List<PlanPour> rows, {
    _is.OrderByBuilder<PlanPourTable>? orderBy,
    _is.OrderByListBuilder<PlanPourTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<PlanPour>(
      rows,
      orderBy: orderBy?.call(PlanPour.t),
      orderByList: orderByList?.call(PlanPour.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [PlanPour].
  Future<PlanPour> deleteRow(
    _is.DatabaseSession session,
    PlanPour row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<PlanPour>(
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
  Future<List<PlanPour>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PlanPourTable> where,
    _is.OrderByBuilder<PlanPourTable>? orderBy,
    _is.OrderByListBuilder<PlanPourTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<PlanPour>(
      where: where(PlanPour.t),
      orderBy: orderBy?.call(PlanPour.t),
      orderByList: orderByList?.call(PlanPour.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PlanPourTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<PlanPour>(
      where: where?.call(PlanPour.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [PlanPour] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PlanPourTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<PlanPour>(
      where: where(PlanPour.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
