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

abstract class PlanMark
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  PlanMark._({
    this.id,
    required this.planId,
    required this.keeperId,
    required this.score,
  });

  factory PlanMark({
    int? id,
    required int planId,
    required int keeperId,
    required int score,
  }) = _PlanMarkImpl;

  factory PlanMark.fromJson(Map<String, dynamic> jsonSerialization) {
    return PlanMark(
      id: jsonSerialization['id'] as int?,
      planId: jsonSerialization['planId'] as int,
      keeperId: jsonSerialization['keeperId'] as int,
      score: jsonSerialization['score'] as int,
    );
  }

  static final t = PlanMarkTable();

  static const db = PlanMarkRepository._();

  @override
  int? id;

  int planId;

  int keeperId;

  int score;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [PlanMark]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  PlanMark copyWith({
    int? id,
    int? planId,
    int? keeperId,
    int? score,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PlanMark',
      if (id != null) 'id': id,
      'planId': planId,
      'keeperId': keeperId,
      'score': score,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static PlanMarkInclude include() {
    return PlanMarkInclude._();
  }

  static PlanMarkIncludeList includeList({
    _is.WhereExpressionBuilder<PlanMarkTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PlanMarkTable>? orderBy,
    _is.OrderByListBuilder<PlanMarkTable>? orderByList,
    PlanMarkInclude? include,
  }) {
    return PlanMarkIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PlanMark.t),
      orderByList: orderByList?.call(PlanMark.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PlanMarkImpl extends PlanMark {
  _PlanMarkImpl({
    int? id,
    required int planId,
    required int keeperId,
    required int score,
  }) : super._(
         id: id,
         planId: planId,
         keeperId: keeperId,
         score: score,
       );

  /// Returns a shallow copy of this [PlanMark]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  PlanMark copyWith({
    Object? id = _Undefined,
    int? planId,
    int? keeperId,
    int? score,
  }) {
    return PlanMark(
      id: id is int? ? id : this.id,
      planId: planId ?? this.planId,
      keeperId: keeperId ?? this.keeperId,
      score: score ?? this.score,
    );
  }
}

class PlanMarkUpdateTable extends _is.UpdateTable<PlanMarkTable> {
  PlanMarkUpdateTable(super.table);

  _is.ColumnValue<int, int> planId(int value) => _is.ColumnValue(
    table.planId,
    value,
  );

  _is.ColumnValue<int, int> keeperId(int value) => _is.ColumnValue(
    table.keeperId,
    value,
  );

  _is.ColumnValue<int, int> score(int value) => _is.ColumnValue(
    table.score,
    value,
  );
}

class PlanMarkTable extends _is.Table<int?> {
  PlanMarkTable({super.tableRelation}) : super(tableName: 'plan_mark') {
    updateTable = PlanMarkUpdateTable(this);
    planId = _is.ColumnInt(
      'planId',
      this,
    );
    keeperId = _is.ColumnInt(
      'keeperId',
      this,
    );
    score = _is.ColumnInt(
      'score',
      this,
    );
  }

  late final PlanMarkUpdateTable updateTable;

  late final _is.ColumnInt planId;

  late final _is.ColumnInt keeperId;

  late final _is.ColumnInt score;

  @override
  List<_is.Column> get columns => [
    id,
    planId,
    keeperId,
    score,
  ];
}

class PlanMarkInclude extends _is.IncludeObject {
  PlanMarkInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => PlanMark.t;
}

class PlanMarkIncludeList extends _is.IncludeList {
  PlanMarkIncludeList._({
    _is.WhereExpressionBuilder<PlanMarkTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(PlanMark.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => PlanMark.t;
}

class PlanMarkRepository {
  const PlanMarkRepository._();

  /// Returns a list of [PlanMark]s matching the given query parameters.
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
  Future<List<PlanMark>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PlanMarkTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PlanMarkTable>? orderBy,
    _is.OrderByListBuilder<PlanMarkTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<PlanMark>(
      where: where?.call(PlanMark.t),
      orderBy: orderBy?.call(PlanMark.t),
      orderByList: orderByList?.call(PlanMark.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [PlanMark]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `PlanMark.t`.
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
  _ida.Stream<List<PlanMark>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PlanMarkTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PlanMarkTable>? orderBy,
    _is.OrderByListBuilder<PlanMarkTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<PlanMark>(
      where: where?.call(PlanMark.t),
      orderBy: orderBy?.call(PlanMark.t),
      orderByList: orderByList?.call(PlanMark.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [PlanMark] matching the given query parameters.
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
  Future<PlanMark?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PlanMarkTable>? where,
    int? offset,
    _is.OrderByBuilder<PlanMarkTable>? orderBy,
    _is.OrderByListBuilder<PlanMarkTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<PlanMark>(
      where: where?.call(PlanMark.t),
      orderBy: orderBy?.call(PlanMark.t),
      orderByList: orderByList?.call(PlanMark.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [PlanMark] by its [id] or null if no such row exists.
  Future<PlanMark?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<PlanMark>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [PlanMark]s in the list and returns the inserted rows.
  ///
  /// The returned [PlanMark]s will have their `id` fields set.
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
  Future<List<PlanMark>> insert(
    _is.DatabaseSession session,
    List<PlanMark> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<PlanMark>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [PlanMark] and returns the inserted row.
  ///
  /// The returned [PlanMark] will have its `id` field set.
  Future<PlanMark> insertRow(
    _is.DatabaseSession session,
    PlanMark row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<PlanMark>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [PlanMark]s in the list and returns the resulting rows.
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
  /// The returned [PlanMark]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PlanMark>> upsert(
    _is.DatabaseSession session,
    List<PlanMark> rows, {
    required _is.ColumnSelections<PlanMarkTable> conflictColumns,
    _is.ColumnSelections<PlanMarkTable>? updateColumns,
    _is.WhereExpressionBuilder<PlanMarkTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<PlanMark>(
      rows,
      conflictColumns: conflictColumns(PlanMark.t),
      updateColumns: updateColumns?.call(PlanMark.t),
      updateWhere: updateWhere?.call(PlanMark.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [PlanMark] and returns the resulting row.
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
  /// The returned [PlanMark] will have its `id` field set.
  Future<PlanMark?> upsertRow(
    _is.DatabaseSession session,
    PlanMark row, {
    required _is.ColumnSelections<PlanMarkTable> conflictColumns,
    _is.ColumnSelections<PlanMarkTable>? updateColumns,
    _is.WhereExpressionBuilder<PlanMarkTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<PlanMark>(
      row,
      conflictColumns: conflictColumns(PlanMark.t),
      updateColumns: updateColumns?.call(PlanMark.t),
      updateWhere: updateWhere?.call(PlanMark.t),
      transaction: transaction,
    );
  }

  /// Updates all [PlanMark]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PlanMark>> update(
    _is.DatabaseSession session,
    List<PlanMark> rows, {
    _is.ColumnSelections<PlanMarkTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<PlanMark>(
      rows,
      columns: columns?.call(PlanMark.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [PlanMark]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<PlanMark> updateRow(
    _is.DatabaseSession session,
    PlanMark row, {
    _is.ColumnSelections<PlanMarkTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<PlanMark>(
      row,
      columns: columns?.call(PlanMark.t),
      transaction: transaction,
    );
  }

  /// Updates a single [PlanMark] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<PlanMark?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<PlanMarkUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<PlanMark>(
      id,
      columnValues: columnValues(PlanMark.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [PlanMark]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PlanMark>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<PlanMarkUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<PlanMarkTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PlanMarkTable>? orderBy,
    _is.OrderByListBuilder<PlanMarkTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<PlanMark>(
      columnValues: columnValues(PlanMark.t.updateTable),
      where: where(PlanMark.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PlanMark.t),
      orderByList: orderByList?.call(PlanMark.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [PlanMark]s in the list and returns the deleted rows.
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
  Future<List<PlanMark>> delete(
    _is.DatabaseSession session,
    List<PlanMark> rows, {
    _is.OrderByBuilder<PlanMarkTable>? orderBy,
    _is.OrderByListBuilder<PlanMarkTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<PlanMark>(
      rows,
      orderBy: orderBy?.call(PlanMark.t),
      orderByList: orderByList?.call(PlanMark.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [PlanMark].
  Future<PlanMark> deleteRow(
    _is.DatabaseSession session,
    PlanMark row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<PlanMark>(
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
  Future<List<PlanMark>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PlanMarkTable> where,
    _is.OrderByBuilder<PlanMarkTable>? orderBy,
    _is.OrderByListBuilder<PlanMarkTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<PlanMark>(
      where: where(PlanMark.t),
      orderBy: orderBy?.call(PlanMark.t),
      orderByList: orderByList?.call(PlanMark.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PlanMarkTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<PlanMark>(
      where: where?.call(PlanMark.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [PlanMark] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PlanMarkTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<PlanMark>(
      where: where(PlanMark.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
