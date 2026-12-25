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

abstract class ProblemVote
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ProblemVote._({
    this.id,
    required this.problemId,
    required this.entryId,
    required this.keeperId,
    required this.reason,
  });

  factory ProblemVote({
    int? id,
    required int problemId,
    required int entryId,
    required int keeperId,
    required String reason,
  }) = _ProblemVoteImpl;

  factory ProblemVote.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProblemVote(
      id: jsonSerialization['id'] as int?,
      problemId: jsonSerialization['problemId'] as int,
      entryId: jsonSerialization['entryId'] as int,
      keeperId: jsonSerialization['keeperId'] as int,
      reason: jsonSerialization['reason'] as String,
    );
  }

  static final t = ProblemVoteTable();

  static const db = ProblemVoteRepository._();

  @override
  int? id;

  int problemId;

  int entryId;

  int keeperId;

  String reason;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ProblemVote]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ProblemVote copyWith({
    int? id,
    int? problemId,
    int? entryId,
    int? keeperId,
    String? reason,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProblemVote',
      if (id != null) 'id': id,
      'problemId': problemId,
      'entryId': entryId,
      'keeperId': keeperId,
      'reason': reason,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static ProblemVoteInclude include() {
    return ProblemVoteInclude._();
  }

  static ProblemVoteIncludeList includeList({
    _is.WhereExpressionBuilder<ProblemVoteTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProblemVoteTable>? orderBy,
    _is.OrderByListBuilder<ProblemVoteTable>? orderByList,
    ProblemVoteInclude? include,
  }) {
    return ProblemVoteIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ProblemVote.t),
      orderByList: orderByList?.call(ProblemVote.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ProblemVoteImpl extends ProblemVote {
  _ProblemVoteImpl({
    int? id,
    required int problemId,
    required int entryId,
    required int keeperId,
    required String reason,
  }) : super._(
         id: id,
         problemId: problemId,
         entryId: entryId,
         keeperId: keeperId,
         reason: reason,
       );

  /// Returns a shallow copy of this [ProblemVote]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ProblemVote copyWith({
    Object? id = _Undefined,
    int? problemId,
    int? entryId,
    int? keeperId,
    String? reason,
  }) {
    return ProblemVote(
      id: id is int? ? id : this.id,
      problemId: problemId ?? this.problemId,
      entryId: entryId ?? this.entryId,
      keeperId: keeperId ?? this.keeperId,
      reason: reason ?? this.reason,
    );
  }
}

class ProblemVoteUpdateTable extends _is.UpdateTable<ProblemVoteTable> {
  ProblemVoteUpdateTable(super.table);

  _is.ColumnValue<int, int> problemId(int value) => _is.ColumnValue(
    table.problemId,
    value,
  );

  _is.ColumnValue<int, int> entryId(int value) => _is.ColumnValue(
    table.entryId,
    value,
  );

  _is.ColumnValue<int, int> keeperId(int value) => _is.ColumnValue(
    table.keeperId,
    value,
  );

  _is.ColumnValue<String, String> reason(String value) => _is.ColumnValue(
    table.reason,
    value,
  );
}

class ProblemVoteTable extends _is.Table<int?> {
  ProblemVoteTable({super.tableRelation}) : super(tableName: 'problem_vote') {
    updateTable = ProblemVoteUpdateTable(this);
    problemId = _is.ColumnInt(
      'problemId',
      this,
    );
    entryId = _is.ColumnInt(
      'entryId',
      this,
    );
    keeperId = _is.ColumnInt(
      'keeperId',
      this,
    );
    reason = _is.ColumnString(
      'reason',
      this,
    );
  }

  late final ProblemVoteUpdateTable updateTable;

  late final _is.ColumnInt problemId;

  late final _is.ColumnInt entryId;

  late final _is.ColumnInt keeperId;

  late final _is.ColumnString reason;

  @override
  List<_is.Column> get columns => [
    id,
    problemId,
    entryId,
    keeperId,
    reason,
  ];
}

class ProblemVoteInclude extends _is.IncludeObject {
  ProblemVoteInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ProblemVote.t;
}

class ProblemVoteIncludeList extends _is.IncludeList {
  ProblemVoteIncludeList._({
    _is.WhereExpressionBuilder<ProblemVoteTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ProblemVote.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ProblemVote.t;
}

class ProblemVoteRepository {
  const ProblemVoteRepository._();

  /// Returns a list of [ProblemVote]s matching the given query parameters.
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
  Future<List<ProblemVote>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProblemVoteTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProblemVoteTable>? orderBy,
    _is.OrderByListBuilder<ProblemVoteTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ProblemVote>(
      where: where?.call(ProblemVote.t),
      orderBy: orderBy?.call(ProblemVote.t),
      orderByList: orderByList?.call(ProblemVote.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ProblemVote]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ProblemVote.t`.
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
  _ida.Stream<List<ProblemVote>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProblemVoteTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProblemVoteTable>? orderBy,
    _is.OrderByListBuilder<ProblemVoteTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ProblemVote>(
      where: where?.call(ProblemVote.t),
      orderBy: orderBy?.call(ProblemVote.t),
      orderByList: orderByList?.call(ProblemVote.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ProblemVote] matching the given query parameters.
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
  Future<ProblemVote?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProblemVoteTable>? where,
    int? offset,
    _is.OrderByBuilder<ProblemVoteTable>? orderBy,
    _is.OrderByListBuilder<ProblemVoteTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ProblemVote>(
      where: where?.call(ProblemVote.t),
      orderBy: orderBy?.call(ProblemVote.t),
      orderByList: orderByList?.call(ProblemVote.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ProblemVote] by its [id] or null if no such row exists.
  Future<ProblemVote?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ProblemVote>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ProblemVote]s in the list and returns the inserted rows.
  ///
  /// The returned [ProblemVote]s will have their `id` fields set.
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
  Future<List<ProblemVote>> insert(
    _is.DatabaseSession session,
    List<ProblemVote> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ProblemVote>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ProblemVote] and returns the inserted row.
  ///
  /// The returned [ProblemVote] will have its `id` field set.
  Future<ProblemVote> insertRow(
    _is.DatabaseSession session,
    ProblemVote row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ProblemVote>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ProblemVote]s in the list and returns the resulting rows.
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
  /// The returned [ProblemVote]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProblemVote>> upsert(
    _is.DatabaseSession session,
    List<ProblemVote> rows, {
    required _is.ColumnSelections<ProblemVoteTable> conflictColumns,
    _is.ColumnSelections<ProblemVoteTable>? updateColumns,
    _is.WhereExpressionBuilder<ProblemVoteTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ProblemVote>(
      rows,
      conflictColumns: conflictColumns(ProblemVote.t),
      updateColumns: updateColumns?.call(ProblemVote.t),
      updateWhere: updateWhere?.call(ProblemVote.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ProblemVote] and returns the resulting row.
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
  /// The returned [ProblemVote] will have its `id` field set.
  Future<ProblemVote?> upsertRow(
    _is.DatabaseSession session,
    ProblemVote row, {
    required _is.ColumnSelections<ProblemVoteTable> conflictColumns,
    _is.ColumnSelections<ProblemVoteTable>? updateColumns,
    _is.WhereExpressionBuilder<ProblemVoteTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ProblemVote>(
      row,
      conflictColumns: conflictColumns(ProblemVote.t),
      updateColumns: updateColumns?.call(ProblemVote.t),
      updateWhere: updateWhere?.call(ProblemVote.t),
      transaction: transaction,
    );
  }

  /// Updates all [ProblemVote]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProblemVote>> update(
    _is.DatabaseSession session,
    List<ProblemVote> rows, {
    _is.ColumnSelections<ProblemVoteTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ProblemVote>(
      rows,
      columns: columns?.call(ProblemVote.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ProblemVote]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ProblemVote> updateRow(
    _is.DatabaseSession session,
    ProblemVote row, {
    _is.ColumnSelections<ProblemVoteTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ProblemVote>(
      row,
      columns: columns?.call(ProblemVote.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ProblemVote] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ProblemVote?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ProblemVoteUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ProblemVote>(
      id,
      columnValues: columnValues(ProblemVote.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ProblemVote]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProblemVote>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ProblemVoteUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ProblemVoteTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProblemVoteTable>? orderBy,
    _is.OrderByListBuilder<ProblemVoteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ProblemVote>(
      columnValues: columnValues(ProblemVote.t.updateTable),
      where: where(ProblemVote.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ProblemVote.t),
      orderByList: orderByList?.call(ProblemVote.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ProblemVote]s in the list and returns the deleted rows.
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
  Future<List<ProblemVote>> delete(
    _is.DatabaseSession session,
    List<ProblemVote> rows, {
    _is.OrderByBuilder<ProblemVoteTable>? orderBy,
    _is.OrderByListBuilder<ProblemVoteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ProblemVote>(
      rows,
      orderBy: orderBy?.call(ProblemVote.t),
      orderByList: orderByList?.call(ProblemVote.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ProblemVote].
  Future<ProblemVote> deleteRow(
    _is.DatabaseSession session,
    ProblemVote row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ProblemVote>(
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
  Future<List<ProblemVote>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ProblemVoteTable> where,
    _is.OrderByBuilder<ProblemVoteTable>? orderBy,
    _is.OrderByListBuilder<ProblemVoteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ProblemVote>(
      where: where(ProblemVote.t),
      orderBy: orderBy?.call(ProblemVote.t),
      orderByList: orderByList?.call(ProblemVote.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProblemVoteTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ProblemVote>(
      where: where?.call(ProblemVote.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ProblemVote] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ProblemVoteTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ProblemVote>(
      where: where(ProblemVote.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
