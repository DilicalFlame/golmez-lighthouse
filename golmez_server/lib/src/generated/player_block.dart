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

abstract class PlayerBlock
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  PlayerBlock._({
    this.id,
    required this.playerId,
    required this.blockedId,
  });

  factory PlayerBlock({
    int? id,
    required int playerId,
    required int blockedId,
  }) = _PlayerBlockImpl;

  factory PlayerBlock.fromJson(Map<String, dynamic> jsonSerialization) {
    return PlayerBlock(
      id: jsonSerialization['id'] as int?,
      playerId: jsonSerialization['playerId'] as int,
      blockedId: jsonSerialization['blockedId'] as int,
    );
  }

  static final t = PlayerBlockTable();

  static const db = PlayerBlockRepository._();

  @override
  int? id;

  int playerId;

  int blockedId;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [PlayerBlock]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  PlayerBlock copyWith({
    int? id,
    int? playerId,
    int? blockedId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PlayerBlock',
      if (id != null) 'id': id,
      'playerId': playerId,
      'blockedId': blockedId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static PlayerBlockInclude include() {
    return PlayerBlockInclude._();
  }

  static PlayerBlockIncludeList includeList({
    _is.WhereExpressionBuilder<PlayerBlockTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PlayerBlockTable>? orderBy,
    _is.OrderByListBuilder<PlayerBlockTable>? orderByList,
    PlayerBlockInclude? include,
  }) {
    return PlayerBlockIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PlayerBlock.t),
      orderByList: orderByList?.call(PlayerBlock.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PlayerBlockImpl extends PlayerBlock {
  _PlayerBlockImpl({
    int? id,
    required int playerId,
    required int blockedId,
  }) : super._(
         id: id,
         playerId: playerId,
         blockedId: blockedId,
       );

  /// Returns a shallow copy of this [PlayerBlock]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  PlayerBlock copyWith({
    Object? id = _Undefined,
    int? playerId,
    int? blockedId,
  }) {
    return PlayerBlock(
      id: id is int? ? id : this.id,
      playerId: playerId ?? this.playerId,
      blockedId: blockedId ?? this.blockedId,
    );
  }
}

class PlayerBlockUpdateTable extends _is.UpdateTable<PlayerBlockTable> {
  PlayerBlockUpdateTable(super.table);

  _is.ColumnValue<int, int> playerId(int value) => _is.ColumnValue(
    table.playerId,
    value,
  );

  _is.ColumnValue<int, int> blockedId(int value) => _is.ColumnValue(
    table.blockedId,
    value,
  );
}

class PlayerBlockTable extends _is.Table<int?> {
  PlayerBlockTable({super.tableRelation}) : super(tableName: 'player_block') {
    updateTable = PlayerBlockUpdateTable(this);
    playerId = _is.ColumnInt(
      'playerId',
      this,
    );
    blockedId = _is.ColumnInt(
      'blockedId',
      this,
    );
  }

  late final PlayerBlockUpdateTable updateTable;

  late final _is.ColumnInt playerId;

  late final _is.ColumnInt blockedId;

  @override
  List<_is.Column> get columns => [
    id,
    playerId,
    blockedId,
  ];
}

class PlayerBlockInclude extends _is.IncludeObject {
  PlayerBlockInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => PlayerBlock.t;
}

class PlayerBlockIncludeList extends _is.IncludeList {
  PlayerBlockIncludeList._({
    _is.WhereExpressionBuilder<PlayerBlockTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(PlayerBlock.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => PlayerBlock.t;
}

class PlayerBlockRepository {
  const PlayerBlockRepository._();

  /// Returns a list of [PlayerBlock]s matching the given query parameters.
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
  Future<List<PlayerBlock>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PlayerBlockTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PlayerBlockTable>? orderBy,
    _is.OrderByListBuilder<PlayerBlockTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<PlayerBlock>(
      where: where?.call(PlayerBlock.t),
      orderBy: orderBy?.call(PlayerBlock.t),
      orderByList: orderByList?.call(PlayerBlock.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [PlayerBlock]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `PlayerBlock.t`.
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
  _ida.Stream<List<PlayerBlock>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PlayerBlockTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PlayerBlockTable>? orderBy,
    _is.OrderByListBuilder<PlayerBlockTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<PlayerBlock>(
      where: where?.call(PlayerBlock.t),
      orderBy: orderBy?.call(PlayerBlock.t),
      orderByList: orderByList?.call(PlayerBlock.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [PlayerBlock] matching the given query parameters.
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
  Future<PlayerBlock?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PlayerBlockTable>? where,
    int? offset,
    _is.OrderByBuilder<PlayerBlockTable>? orderBy,
    _is.OrderByListBuilder<PlayerBlockTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<PlayerBlock>(
      where: where?.call(PlayerBlock.t),
      orderBy: orderBy?.call(PlayerBlock.t),
      orderByList: orderByList?.call(PlayerBlock.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [PlayerBlock] by its [id] or null if no such row exists.
  Future<PlayerBlock?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<PlayerBlock>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [PlayerBlock]s in the list and returns the inserted rows.
  ///
  /// The returned [PlayerBlock]s will have their `id` fields set.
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
  Future<List<PlayerBlock>> insert(
    _is.DatabaseSession session,
    List<PlayerBlock> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<PlayerBlock>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [PlayerBlock] and returns the inserted row.
  ///
  /// The returned [PlayerBlock] will have its `id` field set.
  Future<PlayerBlock> insertRow(
    _is.DatabaseSession session,
    PlayerBlock row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<PlayerBlock>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [PlayerBlock]s in the list and returns the resulting rows.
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
  /// The returned [PlayerBlock]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PlayerBlock>> upsert(
    _is.DatabaseSession session,
    List<PlayerBlock> rows, {
    required _is.ColumnSelections<PlayerBlockTable> conflictColumns,
    _is.ColumnSelections<PlayerBlockTable>? updateColumns,
    _is.WhereExpressionBuilder<PlayerBlockTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<PlayerBlock>(
      rows,
      conflictColumns: conflictColumns(PlayerBlock.t),
      updateColumns: updateColumns?.call(PlayerBlock.t),
      updateWhere: updateWhere?.call(PlayerBlock.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [PlayerBlock] and returns the resulting row.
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
  /// The returned [PlayerBlock] will have its `id` field set.
  Future<PlayerBlock?> upsertRow(
    _is.DatabaseSession session,
    PlayerBlock row, {
    required _is.ColumnSelections<PlayerBlockTable> conflictColumns,
    _is.ColumnSelections<PlayerBlockTable>? updateColumns,
    _is.WhereExpressionBuilder<PlayerBlockTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<PlayerBlock>(
      row,
      conflictColumns: conflictColumns(PlayerBlock.t),
      updateColumns: updateColumns?.call(PlayerBlock.t),
      updateWhere: updateWhere?.call(PlayerBlock.t),
      transaction: transaction,
    );
  }

  /// Updates all [PlayerBlock]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PlayerBlock>> update(
    _is.DatabaseSession session,
    List<PlayerBlock> rows, {
    _is.ColumnSelections<PlayerBlockTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<PlayerBlock>(
      rows,
      columns: columns?.call(PlayerBlock.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [PlayerBlock]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<PlayerBlock> updateRow(
    _is.DatabaseSession session,
    PlayerBlock row, {
    _is.ColumnSelections<PlayerBlockTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<PlayerBlock>(
      row,
      columns: columns?.call(PlayerBlock.t),
      transaction: transaction,
    );
  }

  /// Updates a single [PlayerBlock] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<PlayerBlock?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<PlayerBlockUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<PlayerBlock>(
      id,
      columnValues: columnValues(PlayerBlock.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [PlayerBlock]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PlayerBlock>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<PlayerBlockUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<PlayerBlockTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PlayerBlockTable>? orderBy,
    _is.OrderByListBuilder<PlayerBlockTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<PlayerBlock>(
      columnValues: columnValues(PlayerBlock.t.updateTable),
      where: where(PlayerBlock.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PlayerBlock.t),
      orderByList: orderByList?.call(PlayerBlock.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [PlayerBlock]s in the list and returns the deleted rows.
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
  Future<List<PlayerBlock>> delete(
    _is.DatabaseSession session,
    List<PlayerBlock> rows, {
    _is.OrderByBuilder<PlayerBlockTable>? orderBy,
    _is.OrderByListBuilder<PlayerBlockTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<PlayerBlock>(
      rows,
      orderBy: orderBy?.call(PlayerBlock.t),
      orderByList: orderByList?.call(PlayerBlock.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [PlayerBlock].
  Future<PlayerBlock> deleteRow(
    _is.DatabaseSession session,
    PlayerBlock row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<PlayerBlock>(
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
  Future<List<PlayerBlock>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PlayerBlockTable> where,
    _is.OrderByBuilder<PlayerBlockTable>? orderBy,
    _is.OrderByListBuilder<PlayerBlockTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<PlayerBlock>(
      where: where(PlayerBlock.t),
      orderBy: orderBy?.call(PlayerBlock.t),
      orderByList: orderByList?.call(PlayerBlock.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PlayerBlockTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<PlayerBlock>(
      where: where?.call(PlayerBlock.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [PlayerBlock] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PlayerBlockTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<PlayerBlock>(
      where: where(PlayerBlock.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
