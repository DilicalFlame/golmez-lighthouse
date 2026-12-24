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
import 'phase.dart' as _i5289tap;

abstract class Sitting
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Sitting._({
    this.id,
    required this.code,
    required this.hostId,
    required this.phase,
    this.snapshot,
    DateTime? createdAt,
    DateTime? updatedAt,
    this.closedAt,
  }) : createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Sitting({
    int? id,
    required String code,
    required int hostId,
    required _i5289tap.Phase phase,
    String? snapshot,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? closedAt,
  }) = _SittingImpl;

  factory Sitting.fromJson(Map<String, dynamic> jsonSerialization) {
    return Sitting(
      id: jsonSerialization['id'] as int?,
      code: jsonSerialization['code'] as String,
      hostId: jsonSerialization['hostId'] as int,
      phase: _i5289tap.Phase.fromJson((jsonSerialization['phase'] as String)),
      snapshot: jsonSerialization['snapshot'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
      closedAt: jsonSerialization['closedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['closedAt']),
    );
  }

  static final t = SittingTable();

  static const db = SittingRepository._();

  @override
  int? id;

  String code;

  int hostId;

  _i5289tap.Phase phase;

  String? snapshot;

  DateTime createdAt;

  DateTime updatedAt;

  DateTime? closedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Sitting]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Sitting copyWith({
    int? id,
    String? code,
    int? hostId,
    _i5289tap.Phase? phase,
    String? snapshot,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? closedAt = const _is.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Sitting',
      if (id != null) 'id': id,
      'code': code,
      'hostId': hostId,
      'phase': phase.toJson(),
      if (snapshot != null) 'snapshot': snapshot,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (closedAt != null) 'closedAt': closedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Sitting',
      if (id != null) 'id': id,
      'code': code,
      'hostId': hostId,
      'phase': phase.toJson(),
      if (snapshot != null) 'snapshot': snapshot,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (closedAt != null) 'closedAt': closedAt?.toJson(),
    };
  }

  static SittingInclude include() {
    return SittingInclude._();
  }

  static SittingIncludeList includeList({
    _is.WhereExpressionBuilder<SittingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SittingTable>? orderBy,
    _is.OrderByListBuilder<SittingTable>? orderByList,
    SittingInclude? include,
  }) {
    return SittingIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Sitting.t),
      orderByList: orderByList?.call(Sitting.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SittingImpl extends Sitting {
  _SittingImpl({
    int? id,
    required String code,
    required int hostId,
    required _i5289tap.Phase phase,
    String? snapshot,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? closedAt,
  }) : super._(
         id: id,
         code: code,
         hostId: hostId,
         phase: phase,
         snapshot: snapshot,
         createdAt: createdAt,
         updatedAt: updatedAt,
         closedAt: closedAt,
       );

  /// Returns a shallow copy of this [Sitting]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Sitting copyWith({
    Object? id = _Undefined,
    String? code,
    int? hostId,
    _i5289tap.Phase? phase,
    Object? snapshot = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? closedAt = const _is.$UndefinedDateTime(),
  }) {
    return Sitting(
      id: id is int? ? id : this.id,
      code: code ?? this.code,
      hostId: hostId ?? this.hostId,
      phase: phase ?? this.phase,
      snapshot: snapshot is String? ? snapshot : this.snapshot,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      closedAt: closedAt is _is.UndefinedSentinel ? this.closedAt : closedAt,
    );
  }
}

class SittingUpdateTable extends _is.UpdateTable<SittingTable> {
  SittingUpdateTable(super.table);

  _is.ColumnValue<String, String> code(String value) => _is.ColumnValue(
    table.code,
    value,
  );

  _is.ColumnValue<int, int> hostId(int value) => _is.ColumnValue(
    table.hostId,
    value,
  );

  _is.ColumnValue<_i5289tap.Phase, _i5289tap.Phase> phase(
    _i5289tap.Phase value,
  ) => _is.ColumnValue(
    table.phase,
    value,
  );

  _is.ColumnValue<String, String> snapshot(String? value) => _is.ColumnValue(
    table.snapshot,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> closedAt(DateTime? value) =>
      _is.ColumnValue(
        table.closedAt,
        value,
      );
}

class SittingTable extends _is.Table<int?> {
  SittingTable({super.tableRelation}) : super(tableName: 'sitting') {
    updateTable = SittingUpdateTable(this);
    code = _is.ColumnString(
      'code',
      this,
    );
    hostId = _is.ColumnInt(
      'hostId',
      this,
    );
    phase = _is.ColumnEnum(
      'phase',
      this,
      _is.EnumSerialization.byName,
    );
    snapshot = _is.ColumnString(
      'snapshot',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
    closedAt = _is.ColumnDateTime(
      'closedAt',
      this,
    );
  }

  late final SittingUpdateTable updateTable;

  late final _is.ColumnString code;

  late final _is.ColumnInt hostId;

  late final _is.ColumnEnum<_i5289tap.Phase> phase;

  late final _is.ColumnString snapshot;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  late final _is.ColumnDateTime closedAt;

  @override
  List<_is.Column> get columns => [
    id,
    code,
    hostId,
    phase,
    snapshot,
    createdAt,
    updatedAt,
    closedAt,
  ];
}

class SittingInclude extends _is.IncludeObject {
  SittingInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Sitting.t;
}

class SittingIncludeList extends _is.IncludeList {
  SittingIncludeList._({
    _is.WhereExpressionBuilder<SittingTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Sitting.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Sitting.t;
}

class SittingRepository {
  const SittingRepository._();

  /// Returns a list of [Sitting]s matching the given query parameters.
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
  Future<List<Sitting>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SittingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SittingTable>? orderBy,
    _is.OrderByListBuilder<SittingTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Sitting>(
      where: where?.call(Sitting.t),
      orderBy: orderBy?.call(Sitting.t),
      orderByList: orderByList?.call(Sitting.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Sitting]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Sitting.t`.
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
  _ida.Stream<List<Sitting>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SittingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SittingTable>? orderBy,
    _is.OrderByListBuilder<SittingTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Sitting>(
      where: where?.call(Sitting.t),
      orderBy: orderBy?.call(Sitting.t),
      orderByList: orderByList?.call(Sitting.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Sitting] matching the given query parameters.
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
  Future<Sitting?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SittingTable>? where,
    int? offset,
    _is.OrderByBuilder<SittingTable>? orderBy,
    _is.OrderByListBuilder<SittingTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Sitting>(
      where: where?.call(Sitting.t),
      orderBy: orderBy?.call(Sitting.t),
      orderByList: orderByList?.call(Sitting.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Sitting] by its [id] or null if no such row exists.
  Future<Sitting?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Sitting>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Sitting]s in the list and returns the inserted rows.
  ///
  /// The returned [Sitting]s will have their `id` fields set.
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
  Future<List<Sitting>> insert(
    _is.DatabaseSession session,
    List<Sitting> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Sitting>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Sitting] and returns the inserted row.
  ///
  /// The returned [Sitting] will have its `id` field set.
  Future<Sitting> insertRow(
    _is.DatabaseSession session,
    Sitting row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Sitting>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Sitting]s in the list and returns the resulting rows.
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
  /// The returned [Sitting]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Sitting>> upsert(
    _is.DatabaseSession session,
    List<Sitting> rows, {
    required _is.ColumnSelections<SittingTable> conflictColumns,
    _is.ColumnSelections<SittingTable>? updateColumns,
    _is.WhereExpressionBuilder<SittingTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Sitting>(
      rows,
      conflictColumns: conflictColumns(Sitting.t),
      updateColumns: updateColumns?.call(Sitting.t),
      updateWhere: updateWhere?.call(Sitting.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Sitting] and returns the resulting row.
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
  /// The returned [Sitting] will have its `id` field set.
  Future<Sitting?> upsertRow(
    _is.DatabaseSession session,
    Sitting row, {
    required _is.ColumnSelections<SittingTable> conflictColumns,
    _is.ColumnSelections<SittingTable>? updateColumns,
    _is.WhereExpressionBuilder<SittingTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Sitting>(
      row,
      conflictColumns: conflictColumns(Sitting.t),
      updateColumns: updateColumns?.call(Sitting.t),
      updateWhere: updateWhere?.call(Sitting.t),
      transaction: transaction,
    );
  }

  /// Updates all [Sitting]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Sitting>> update(
    _is.DatabaseSession session,
    List<Sitting> rows, {
    _is.ColumnSelections<SittingTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Sitting>(
      rows,
      columns: columns?.call(Sitting.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Sitting]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Sitting> updateRow(
    _is.DatabaseSession session,
    Sitting row, {
    _is.ColumnSelections<SittingTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Sitting>(
      row,
      columns: columns?.call(Sitting.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Sitting] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Sitting?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<SittingUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Sitting>(
      id,
      columnValues: columnValues(Sitting.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Sitting]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Sitting>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<SittingUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<SittingTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SittingTable>? orderBy,
    _is.OrderByListBuilder<SittingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Sitting>(
      columnValues: columnValues(Sitting.t.updateTable),
      where: where(Sitting.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Sitting.t),
      orderByList: orderByList?.call(Sitting.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Sitting]s in the list and returns the deleted rows.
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
  Future<List<Sitting>> delete(
    _is.DatabaseSession session,
    List<Sitting> rows, {
    _is.OrderByBuilder<SittingTable>? orderBy,
    _is.OrderByListBuilder<SittingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Sitting>(
      rows,
      orderBy: orderBy?.call(Sitting.t),
      orderByList: orderByList?.call(Sitting.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Sitting].
  Future<Sitting> deleteRow(
    _is.DatabaseSession session,
    Sitting row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Sitting>(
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
  Future<List<Sitting>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SittingTable> where,
    _is.OrderByBuilder<SittingTable>? orderBy,
    _is.OrderByListBuilder<SittingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Sitting>(
      where: where(Sitting.t),
      orderBy: orderBy?.call(Sitting.t),
      orderByList: orderByList?.call(Sitting.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SittingTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Sitting>(
      where: where?.call(Sitting.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Sitting] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SittingTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Sitting>(
      where: where(Sitting.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
