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

abstract class PlanMember
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  PlanMember._({
    this.id,
    required this.planId,
    required this.playerId,
  });

  factory PlanMember({
    int? id,
    required int planId,
    required int playerId,
  }) = _PlanMemberImpl;

  factory PlanMember.fromJson(Map<String, dynamic> jsonSerialization) {
    return PlanMember(
      id: jsonSerialization['id'] as int?,
      planId: jsonSerialization['planId'] as int,
      playerId: jsonSerialization['playerId'] as int,
    );
  }

  static final t = PlanMemberTable();

  static const db = PlanMemberRepository._();

  @override
  int? id;

  int planId;

  int playerId;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [PlanMember]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  PlanMember copyWith({
    int? id,
    int? planId,
    int? playerId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PlanMember',
      if (id != null) 'id': id,
      'planId': planId,
      'playerId': playerId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PlanMember',
      if (id != null) 'id': id,
      'planId': planId,
      'playerId': playerId,
    };
  }

  static PlanMemberInclude include() {
    return PlanMemberInclude._();
  }

  static PlanMemberIncludeList includeList({
    _is.WhereExpressionBuilder<PlanMemberTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PlanMemberTable>? orderBy,
    _is.OrderByListBuilder<PlanMemberTable>? orderByList,
    PlanMemberInclude? include,
  }) {
    return PlanMemberIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PlanMember.t),
      orderByList: orderByList?.call(PlanMember.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PlanMemberImpl extends PlanMember {
  _PlanMemberImpl({
    int? id,
    required int planId,
    required int playerId,
  }) : super._(
         id: id,
         planId: planId,
         playerId: playerId,
       );

  /// Returns a shallow copy of this [PlanMember]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  PlanMember copyWith({
    Object? id = _Undefined,
    int? planId,
    int? playerId,
  }) {
    return PlanMember(
      id: id is int? ? id : this.id,
      planId: planId ?? this.planId,
      playerId: playerId ?? this.playerId,
    );
  }
}

class PlanMemberUpdateTable extends _is.UpdateTable<PlanMemberTable> {
  PlanMemberUpdateTable(super.table);

  _is.ColumnValue<int, int> planId(int value) => _is.ColumnValue(
    table.planId,
    value,
  );

  _is.ColumnValue<int, int> playerId(int value) => _is.ColumnValue(
    table.playerId,
    value,
  );
}

class PlanMemberTable extends _is.Table<int?> {
  PlanMemberTable({super.tableRelation}) : super(tableName: 'plan_member') {
    updateTable = PlanMemberUpdateTable(this);
    planId = _is.ColumnInt(
      'planId',
      this,
    );
    playerId = _is.ColumnInt(
      'playerId',
      this,
    );
  }

  late final PlanMemberUpdateTable updateTable;

  late final _is.ColumnInt planId;

  late final _is.ColumnInt playerId;

  @override
  List<_is.Column> get columns => [
    id,
    planId,
    playerId,
  ];
}

class PlanMemberInclude extends _is.IncludeObject {
  PlanMemberInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => PlanMember.t;
}

class PlanMemberIncludeList extends _is.IncludeList {
  PlanMemberIncludeList._({
    _is.WhereExpressionBuilder<PlanMemberTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(PlanMember.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => PlanMember.t;
}

class PlanMemberRepository {
  const PlanMemberRepository._();

  /// Returns a list of [PlanMember]s matching the given query parameters.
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
  Future<List<PlanMember>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PlanMemberTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PlanMemberTable>? orderBy,
    _is.OrderByListBuilder<PlanMemberTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<PlanMember>(
      where: where?.call(PlanMember.t),
      orderBy: orderBy?.call(PlanMember.t),
      orderByList: orderByList?.call(PlanMember.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [PlanMember]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `PlanMember.t`.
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
  _ida.Stream<List<PlanMember>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PlanMemberTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PlanMemberTable>? orderBy,
    _is.OrderByListBuilder<PlanMemberTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<PlanMember>(
      where: where?.call(PlanMember.t),
      orderBy: orderBy?.call(PlanMember.t),
      orderByList: orderByList?.call(PlanMember.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [PlanMember] matching the given query parameters.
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
  Future<PlanMember?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PlanMemberTable>? where,
    int? offset,
    _is.OrderByBuilder<PlanMemberTable>? orderBy,
    _is.OrderByListBuilder<PlanMemberTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<PlanMember>(
      where: where?.call(PlanMember.t),
      orderBy: orderBy?.call(PlanMember.t),
      orderByList: orderByList?.call(PlanMember.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [PlanMember] by its [id] or null if no such row exists.
  Future<PlanMember?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<PlanMember>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [PlanMember]s in the list and returns the inserted rows.
  ///
  /// The returned [PlanMember]s will have their `id` fields set.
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
  Future<List<PlanMember>> insert(
    _is.DatabaseSession session,
    List<PlanMember> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<PlanMember>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [PlanMember] and returns the inserted row.
  ///
  /// The returned [PlanMember] will have its `id` field set.
  Future<PlanMember> insertRow(
    _is.DatabaseSession session,
    PlanMember row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<PlanMember>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [PlanMember]s in the list and returns the resulting rows.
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
  /// The returned [PlanMember]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PlanMember>> upsert(
    _is.DatabaseSession session,
    List<PlanMember> rows, {
    required _is.ColumnSelections<PlanMemberTable> conflictColumns,
    _is.ColumnSelections<PlanMemberTable>? updateColumns,
    _is.WhereExpressionBuilder<PlanMemberTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<PlanMember>(
      rows,
      conflictColumns: conflictColumns(PlanMember.t),
      updateColumns: updateColumns?.call(PlanMember.t),
      updateWhere: updateWhere?.call(PlanMember.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [PlanMember] and returns the resulting row.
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
  /// The returned [PlanMember] will have its `id` field set.
  Future<PlanMember?> upsertRow(
    _is.DatabaseSession session,
    PlanMember row, {
    required _is.ColumnSelections<PlanMemberTable> conflictColumns,
    _is.ColumnSelections<PlanMemberTable>? updateColumns,
    _is.WhereExpressionBuilder<PlanMemberTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<PlanMember>(
      row,
      conflictColumns: conflictColumns(PlanMember.t),
      updateColumns: updateColumns?.call(PlanMember.t),
      updateWhere: updateWhere?.call(PlanMember.t),
      transaction: transaction,
    );
  }

  /// Updates all [PlanMember]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PlanMember>> update(
    _is.DatabaseSession session,
    List<PlanMember> rows, {
    _is.ColumnSelections<PlanMemberTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<PlanMember>(
      rows,
      columns: columns?.call(PlanMember.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [PlanMember]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<PlanMember> updateRow(
    _is.DatabaseSession session,
    PlanMember row, {
    _is.ColumnSelections<PlanMemberTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<PlanMember>(
      row,
      columns: columns?.call(PlanMember.t),
      transaction: transaction,
    );
  }

  /// Updates a single [PlanMember] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<PlanMember?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<PlanMemberUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<PlanMember>(
      id,
      columnValues: columnValues(PlanMember.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [PlanMember]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PlanMember>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<PlanMemberUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<PlanMemberTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PlanMemberTable>? orderBy,
    _is.OrderByListBuilder<PlanMemberTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<PlanMember>(
      columnValues: columnValues(PlanMember.t.updateTable),
      where: where(PlanMember.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PlanMember.t),
      orderByList: orderByList?.call(PlanMember.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [PlanMember]s in the list and returns the deleted rows.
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
  Future<List<PlanMember>> delete(
    _is.DatabaseSession session,
    List<PlanMember> rows, {
    _is.OrderByBuilder<PlanMemberTable>? orderBy,
    _is.OrderByListBuilder<PlanMemberTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<PlanMember>(
      rows,
      orderBy: orderBy?.call(PlanMember.t),
      orderByList: orderByList?.call(PlanMember.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [PlanMember].
  Future<PlanMember> deleteRow(
    _is.DatabaseSession session,
    PlanMember row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<PlanMember>(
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
  Future<List<PlanMember>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PlanMemberTable> where,
    _is.OrderByBuilder<PlanMemberTable>? orderBy,
    _is.OrderByListBuilder<PlanMemberTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<PlanMember>(
      where: where(PlanMember.t),
      orderBy: orderBy?.call(PlanMember.t),
      orderByList: orderByList?.call(PlanMember.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PlanMemberTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<PlanMember>(
      where: where?.call(PlanMember.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [PlanMember] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PlanMemberTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<PlanMember>(
      where: where(PlanMember.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
