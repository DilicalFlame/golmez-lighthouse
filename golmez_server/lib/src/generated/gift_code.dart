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

abstract class GiftCode
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  GiftCode._({
    this.id,
    required this.code,
    required this.sku,
    required this.left,
    this.note,
    this.fromName,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory GiftCode({
    int? id,
    required String code,
    required String sku,
    required int left,
    String? note,
    String? fromName,
    DateTime? createdAt,
  }) = _GiftCodeImpl;

  factory GiftCode.fromJson(Map<String, dynamic> jsonSerialization) {
    return GiftCode(
      id: jsonSerialization['id'] as int?,
      code: jsonSerialization['code'] as String,
      sku: jsonSerialization['sku'] as String,
      left: jsonSerialization['left'] as int,
      note: jsonSerialization['note'] as String?,
      fromName: jsonSerialization['fromName'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = GiftCodeTable();

  static const db = GiftCodeRepository._();

  @override
  int? id;

  String code;

  String sku;

  int left;

  /// A present carries a line from whoever sent it.
  String? note;

  String? fromName;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [GiftCode]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  GiftCode copyWith({
    int? id,
    String? code,
    String? sku,
    int? left,
    String? note,
    String? fromName,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GiftCode',
      if (id != null) 'id': id,
      'code': code,
      'sku': sku,
      'left': left,
      if (note != null) 'note': note,
      if (fromName != null) 'fromName': fromName,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GiftCode',
      if (id != null) 'id': id,
      'code': code,
      'sku': sku,
      'left': left,
      if (note != null) 'note': note,
      if (fromName != null) 'fromName': fromName,
      'createdAt': createdAt.toJson(),
    };
  }

  static GiftCodeInclude include() {
    return GiftCodeInclude._();
  }

  static GiftCodeIncludeList includeList({
    _is.WhereExpressionBuilder<GiftCodeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GiftCodeTable>? orderBy,
    _is.OrderByListBuilder<GiftCodeTable>? orderByList,
    GiftCodeInclude? include,
  }) {
    return GiftCodeIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(GiftCode.t),
      orderByList: orderByList?.call(GiftCode.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _GiftCodeImpl extends GiftCode {
  _GiftCodeImpl({
    int? id,
    required String code,
    required String sku,
    required int left,
    String? note,
    String? fromName,
    DateTime? createdAt,
  }) : super._(
         id: id,
         code: code,
         sku: sku,
         left: left,
         note: note,
         fromName: fromName,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [GiftCode]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  GiftCode copyWith({
    Object? id = _Undefined,
    String? code,
    String? sku,
    int? left,
    Object? note = _Undefined,
    Object? fromName = _Undefined,
    DateTime? createdAt,
  }) {
    return GiftCode(
      id: id is int? ? id : this.id,
      code: code ?? this.code,
      sku: sku ?? this.sku,
      left: left ?? this.left,
      note: note is String? ? note : this.note,
      fromName: fromName is String? ? fromName : this.fromName,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class GiftCodeUpdateTable extends _is.UpdateTable<GiftCodeTable> {
  GiftCodeUpdateTable(super.table);

  _is.ColumnValue<String, String> code(String value) => _is.ColumnValue(
    table.code,
    value,
  );

  _is.ColumnValue<String, String> sku(String value) => _is.ColumnValue(
    table.sku,
    value,
  );

  _is.ColumnValue<int, int> left(int value) => _is.ColumnValue(
    table.left,
    value,
  );

  _is.ColumnValue<String, String> note(String? value) => _is.ColumnValue(
    table.note,
    value,
  );

  _is.ColumnValue<String, String> fromName(String? value) => _is.ColumnValue(
    table.fromName,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class GiftCodeTable extends _is.Table<int?> {
  GiftCodeTable({super.tableRelation}) : super(tableName: 'gift_code') {
    updateTable = GiftCodeUpdateTable(this);
    code = _is.ColumnString(
      'code',
      this,
    );
    sku = _is.ColumnString(
      'sku',
      this,
    );
    left = _is.ColumnInt(
      'left',
      this,
    );
    note = _is.ColumnString(
      'note',
      this,
    );
    fromName = _is.ColumnString(
      'fromName',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final GiftCodeUpdateTable updateTable;

  late final _is.ColumnString code;

  late final _is.ColumnString sku;

  late final _is.ColumnInt left;

  /// A present carries a line from whoever sent it.
  late final _is.ColumnString note;

  late final _is.ColumnString fromName;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    code,
    sku,
    left,
    note,
    fromName,
    createdAt,
  ];
}

class GiftCodeInclude extends _is.IncludeObject {
  GiftCodeInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => GiftCode.t;
}

class GiftCodeIncludeList extends _is.IncludeList {
  GiftCodeIncludeList._({
    _is.WhereExpressionBuilder<GiftCodeTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(GiftCode.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => GiftCode.t;
}

class GiftCodeRepository {
  const GiftCodeRepository._();

  /// Returns a list of [GiftCode]s matching the given query parameters.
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
  Future<List<GiftCode>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GiftCodeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GiftCodeTable>? orderBy,
    _is.OrderByListBuilder<GiftCodeTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<GiftCode>(
      where: where?.call(GiftCode.t),
      orderBy: orderBy?.call(GiftCode.t),
      orderByList: orderByList?.call(GiftCode.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [GiftCode]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `GiftCode.t`.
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
  _ida.Stream<List<GiftCode>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GiftCodeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GiftCodeTable>? orderBy,
    _is.OrderByListBuilder<GiftCodeTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<GiftCode>(
      where: where?.call(GiftCode.t),
      orderBy: orderBy?.call(GiftCode.t),
      orderByList: orderByList?.call(GiftCode.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [GiftCode] matching the given query parameters.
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
  Future<GiftCode?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GiftCodeTable>? where,
    int? offset,
    _is.OrderByBuilder<GiftCodeTable>? orderBy,
    _is.OrderByListBuilder<GiftCodeTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<GiftCode>(
      where: where?.call(GiftCode.t),
      orderBy: orderBy?.call(GiftCode.t),
      orderByList: orderByList?.call(GiftCode.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [GiftCode] by its [id] or null if no such row exists.
  Future<GiftCode?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<GiftCode>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [GiftCode]s in the list and returns the inserted rows.
  ///
  /// The returned [GiftCode]s will have their `id` fields set.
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
  Future<List<GiftCode>> insert(
    _is.DatabaseSession session,
    List<GiftCode> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<GiftCode>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [GiftCode] and returns the inserted row.
  ///
  /// The returned [GiftCode] will have its `id` field set.
  Future<GiftCode> insertRow(
    _is.DatabaseSession session,
    GiftCode row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<GiftCode>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [GiftCode]s in the list and returns the resulting rows.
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
  /// The returned [GiftCode]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<GiftCode>> upsert(
    _is.DatabaseSession session,
    List<GiftCode> rows, {
    required _is.ColumnSelections<GiftCodeTable> conflictColumns,
    _is.ColumnSelections<GiftCodeTable>? updateColumns,
    _is.WhereExpressionBuilder<GiftCodeTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<GiftCode>(
      rows,
      conflictColumns: conflictColumns(GiftCode.t),
      updateColumns: updateColumns?.call(GiftCode.t),
      updateWhere: updateWhere?.call(GiftCode.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [GiftCode] and returns the resulting row.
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
  /// The returned [GiftCode] will have its `id` field set.
  Future<GiftCode?> upsertRow(
    _is.DatabaseSession session,
    GiftCode row, {
    required _is.ColumnSelections<GiftCodeTable> conflictColumns,
    _is.ColumnSelections<GiftCodeTable>? updateColumns,
    _is.WhereExpressionBuilder<GiftCodeTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<GiftCode>(
      row,
      conflictColumns: conflictColumns(GiftCode.t),
      updateColumns: updateColumns?.call(GiftCode.t),
      updateWhere: updateWhere?.call(GiftCode.t),
      transaction: transaction,
    );
  }

  /// Updates all [GiftCode]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<GiftCode>> update(
    _is.DatabaseSession session,
    List<GiftCode> rows, {
    _is.ColumnSelections<GiftCodeTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<GiftCode>(
      rows,
      columns: columns?.call(GiftCode.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [GiftCode]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<GiftCode> updateRow(
    _is.DatabaseSession session,
    GiftCode row, {
    _is.ColumnSelections<GiftCodeTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<GiftCode>(
      row,
      columns: columns?.call(GiftCode.t),
      transaction: transaction,
    );
  }

  /// Updates a single [GiftCode] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<GiftCode?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<GiftCodeUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<GiftCode>(
      id,
      columnValues: columnValues(GiftCode.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [GiftCode]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<GiftCode>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<GiftCodeUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<GiftCodeTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GiftCodeTable>? orderBy,
    _is.OrderByListBuilder<GiftCodeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<GiftCode>(
      columnValues: columnValues(GiftCode.t.updateTable),
      where: where(GiftCode.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(GiftCode.t),
      orderByList: orderByList?.call(GiftCode.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [GiftCode]s in the list and returns the deleted rows.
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
  Future<List<GiftCode>> delete(
    _is.DatabaseSession session,
    List<GiftCode> rows, {
    _is.OrderByBuilder<GiftCodeTable>? orderBy,
    _is.OrderByListBuilder<GiftCodeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<GiftCode>(
      rows,
      orderBy: orderBy?.call(GiftCode.t),
      orderByList: orderByList?.call(GiftCode.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [GiftCode].
  Future<GiftCode> deleteRow(
    _is.DatabaseSession session,
    GiftCode row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<GiftCode>(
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
  Future<List<GiftCode>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<GiftCodeTable> where,
    _is.OrderByBuilder<GiftCodeTable>? orderBy,
    _is.OrderByListBuilder<GiftCodeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<GiftCode>(
      where: where(GiftCode.t),
      orderBy: orderBy?.call(GiftCode.t),
      orderByList: orderByList?.call(GiftCode.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GiftCodeTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<GiftCode>(
      where: where?.call(GiftCode.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [GiftCode] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<GiftCodeTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<GiftCode>(
      where: where(GiftCode.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
