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

abstract class Player implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Player._({
    this.id,
    required this.authUserId,
    required this.nickname,
    required this.person,
    required this.adultDeclaredAt,
    int? stars,
    String? look,
    String? chair,
    String? cup,
    bool? hideShop,
    int? textSize,
    bool? calm,
    bool? captions,
    bool? alwaysType,
    bool? keepWords,
    bool? nearby,
    String? owlLanguage,
    this.restUntil,
    this.warning,
    DateTime? createdAt,
    DateTime? lastSeenAt,
  }) : stars = stars ?? 0,
       look = look ?? 'roof',
       chair = chair ?? 'stool',
       cup = cup ?? 'glass',
       hideShop = hideShop ?? false,
       textSize = textSize ?? 0,
       calm = calm ?? false,
       captions = captions ?? true,
       alwaysType = alwaysType ?? false,
       keepWords = keepWords ?? true,
       nearby = nearby ?? true,
       owlLanguage = owlLanguage ?? 'english',
       createdAt = createdAt ?? DateTime.now(),
       lastSeenAt = lastSeenAt ?? DateTime.now();

  factory Player({
    int? id,
    required _is.UuidValue authUserId,
    required String nickname,
    required int person,
    required DateTime adultDeclaredAt,
    int? stars,
    String? look,
    String? chair,
    String? cup,
    bool? hideShop,
    int? textSize,
    bool? calm,
    bool? captions,
    bool? alwaysType,
    bool? keepWords,
    bool? nearby,
    String? owlLanguage,
    DateTime? restUntil,
    String? warning,
    DateTime? createdAt,
    DateTime? lastSeenAt,
  }) = _PlayerImpl;

  factory Player.fromJson(Map<String, dynamic> jsonSerialization) {
    return Player(
      id: jsonSerialization['id'] as int?,
      authUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      nickname: jsonSerialization['nickname'] as String,
      person: jsonSerialization['person'] as int,
      adultDeclaredAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['adultDeclaredAt'],
      ),
      stars: jsonSerialization['stars'] as int?,
      look: jsonSerialization['look'] as String?,
      chair: jsonSerialization['chair'] as String?,
      cup: jsonSerialization['cup'] as String?,
      hideShop: jsonSerialization['hideShop'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['hideShop']),
      textSize: jsonSerialization['textSize'] as int?,
      calm: jsonSerialization['calm'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['calm']),
      captions: jsonSerialization['captions'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['captions']),
      alwaysType: jsonSerialization['alwaysType'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['alwaysType']),
      keepWords: jsonSerialization['keepWords'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['keepWords']),
      nearby: jsonSerialization['nearby'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['nearby']),
      owlLanguage: jsonSerialization['owlLanguage'] as String?,
      restUntil: jsonSerialization['restUntil'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['restUntil']),
      warning: jsonSerialization['warning'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      lastSeenAt: jsonSerialization['lastSeenAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['lastSeenAt']),
    );
  }

  static final t = PlayerTable();

  static const db = PlayerRepository._();

  @override
  int? id;

  _is.UuidValue authUserId;

  String nickname;

  int person;

  DateTime adultDeclaredAt;

  int stars;

  /// The place of every table I start. My chair comes along to other tables.
  String look;

  String chair;

  String cup;

  /// Shows only what I own already.
  bool hideShop;

  /// 0 is standard, 1 and 2 are bigger.
  int textSize;

  bool calm;

  bool captions;

  bool alwaysType;

  /// Off: what I said is deleted with the sitting, not after thirty days.
  bool keepWords;

  /// Off: people on the same Wi-Fi do not see me, and I do not see them.
  bool nearby;

  String owlLanguage;

  DateTime? restUntil;

  String? warning;

  DateTime createdAt;

  DateTime lastSeenAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Player]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Player copyWith({
    int? id,
    _is.UuidValue? authUserId,
    String? nickname,
    int? person,
    DateTime? adultDeclaredAt,
    int? stars,
    String? look,
    String? chair,
    String? cup,
    bool? hideShop,
    int? textSize,
    bool? calm,
    bool? captions,
    bool? alwaysType,
    bool? keepWords,
    bool? nearby,
    String? owlLanguage,
    DateTime? restUntil = const _is.$UndefinedDateTime(),
    String? warning,
    DateTime? createdAt,
    DateTime? lastSeenAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Player',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      'nickname': nickname,
      'person': person,
      'adultDeclaredAt': adultDeclaredAt.toJson(),
      'stars': stars,
      'look': look,
      'chair': chair,
      'cup': cup,
      'hideShop': hideShop,
      'textSize': textSize,
      'calm': calm,
      'captions': captions,
      'alwaysType': alwaysType,
      'keepWords': keepWords,
      'nearby': nearby,
      'owlLanguage': owlLanguage,
      if (restUntil != null) 'restUntil': restUntil?.toJson(),
      if (warning != null) 'warning': warning,
      'createdAt': createdAt.toJson(),
      'lastSeenAt': lastSeenAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Player',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      'nickname': nickname,
      'person': person,
      'adultDeclaredAt': adultDeclaredAt.toJson(),
      'stars': stars,
      'look': look,
      'chair': chair,
      'cup': cup,
      'hideShop': hideShop,
      'textSize': textSize,
      'calm': calm,
      'captions': captions,
      'alwaysType': alwaysType,
      'keepWords': keepWords,
      'nearby': nearby,
      'owlLanguage': owlLanguage,
      if (restUntil != null) 'restUntil': restUntil?.toJson(),
      if (warning != null) 'warning': warning,
      'createdAt': createdAt.toJson(),
      'lastSeenAt': lastSeenAt.toJson(),
    };
  }

  static PlayerInclude include() {
    return PlayerInclude._();
  }

  static PlayerIncludeList includeList({
    _is.WhereExpressionBuilder<PlayerTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PlayerTable>? orderBy,
    _is.OrderByListBuilder<PlayerTable>? orderByList,
    PlayerInclude? include,
  }) {
    return PlayerIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Player.t),
      orderByList: orderByList?.call(Player.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PlayerImpl extends Player {
  _PlayerImpl({
    int? id,
    required _is.UuidValue authUserId,
    required String nickname,
    required int person,
    required DateTime adultDeclaredAt,
    int? stars,
    String? look,
    String? chair,
    String? cup,
    bool? hideShop,
    int? textSize,
    bool? calm,
    bool? captions,
    bool? alwaysType,
    bool? keepWords,
    bool? nearby,
    String? owlLanguage,
    DateTime? restUntil,
    String? warning,
    DateTime? createdAt,
    DateTime? lastSeenAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         nickname: nickname,
         person: person,
         adultDeclaredAt: adultDeclaredAt,
         stars: stars,
         look: look,
         chair: chair,
         cup: cup,
         hideShop: hideShop,
         textSize: textSize,
         calm: calm,
         captions: captions,
         alwaysType: alwaysType,
         keepWords: keepWords,
         nearby: nearby,
         owlLanguage: owlLanguage,
         restUntil: restUntil,
         warning: warning,
         createdAt: createdAt,
         lastSeenAt: lastSeenAt,
       );

  /// Returns a shallow copy of this [Player]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Player copyWith({
    Object? id = _Undefined,
    _is.UuidValue? authUserId,
    String? nickname,
    int? person,
    DateTime? adultDeclaredAt,
    int? stars,
    String? look,
    String? chair,
    String? cup,
    bool? hideShop,
    int? textSize,
    bool? calm,
    bool? captions,
    bool? alwaysType,
    bool? keepWords,
    bool? nearby,
    String? owlLanguage,
    DateTime? restUntil = const _is.$UndefinedDateTime(),
    Object? warning = _Undefined,
    DateTime? createdAt,
    DateTime? lastSeenAt,
  }) {
    return Player(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      nickname: nickname ?? this.nickname,
      person: person ?? this.person,
      adultDeclaredAt: adultDeclaredAt ?? this.adultDeclaredAt,
      stars: stars ?? this.stars,
      look: look ?? this.look,
      chair: chair ?? this.chair,
      cup: cup ?? this.cup,
      hideShop: hideShop ?? this.hideShop,
      textSize: textSize ?? this.textSize,
      calm: calm ?? this.calm,
      captions: captions ?? this.captions,
      alwaysType: alwaysType ?? this.alwaysType,
      keepWords: keepWords ?? this.keepWords,
      nearby: nearby ?? this.nearby,
      owlLanguage: owlLanguage ?? this.owlLanguage,
      restUntil: restUntil is _is.UndefinedSentinel
          ? this.restUntil
          : restUntil,
      warning: warning is String? ? warning : this.warning,
      createdAt: createdAt ?? this.createdAt,
      lastSeenAt: lastSeenAt ?? this.lastSeenAt,
    );
  }
}

class PlayerUpdateTable extends _is.UpdateTable<PlayerTable> {
  PlayerUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> authUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<String, String> nickname(String value) => _is.ColumnValue(
    table.nickname,
    value,
  );

  _is.ColumnValue<int, int> person(int value) => _is.ColumnValue(
    table.person,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> adultDeclaredAt(DateTime value) =>
      _is.ColumnValue(
        table.adultDeclaredAt,
        value,
      );

  _is.ColumnValue<int, int> stars(int value) => _is.ColumnValue(
    table.stars,
    value,
  );

  _is.ColumnValue<String, String> look(String value) => _is.ColumnValue(
    table.look,
    value,
  );

  _is.ColumnValue<String, String> chair(String value) => _is.ColumnValue(
    table.chair,
    value,
  );

  _is.ColumnValue<String, String> cup(String value) => _is.ColumnValue(
    table.cup,
    value,
  );

  _is.ColumnValue<bool, bool> hideShop(bool value) => _is.ColumnValue(
    table.hideShop,
    value,
  );

  _is.ColumnValue<int, int> textSize(int value) => _is.ColumnValue(
    table.textSize,
    value,
  );

  _is.ColumnValue<bool, bool> calm(bool value) => _is.ColumnValue(
    table.calm,
    value,
  );

  _is.ColumnValue<bool, bool> captions(bool value) => _is.ColumnValue(
    table.captions,
    value,
  );

  _is.ColumnValue<bool, bool> alwaysType(bool value) => _is.ColumnValue(
    table.alwaysType,
    value,
  );

  _is.ColumnValue<bool, bool> keepWords(bool value) => _is.ColumnValue(
    table.keepWords,
    value,
  );

  _is.ColumnValue<bool, bool> nearby(bool value) => _is.ColumnValue(
    table.nearby,
    value,
  );

  _is.ColumnValue<String, String> owlLanguage(String value) => _is.ColumnValue(
    table.owlLanguage,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> restUntil(DateTime? value) =>
      _is.ColumnValue(
        table.restUntil,
        value,
      );

  _is.ColumnValue<String, String> warning(String? value) => _is.ColumnValue(
    table.warning,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> lastSeenAt(DateTime value) =>
      _is.ColumnValue(
        table.lastSeenAt,
        value,
      );
}

class PlayerTable extends _is.Table<int?> {
  PlayerTable({super.tableRelation}) : super(tableName: 'player') {
    updateTable = PlayerUpdateTable(this);
    authUserId = _is.ColumnUuid(
      'authUserId',
      this,
    );
    nickname = _is.ColumnString(
      'nickname',
      this,
    );
    person = _is.ColumnInt(
      'person',
      this,
    );
    adultDeclaredAt = _is.ColumnDateTime(
      'adultDeclaredAt',
      this,
    );
    stars = _is.ColumnInt(
      'stars',
      this,
      hasDefault: true,
    );
    look = _is.ColumnString(
      'look',
      this,
      hasDefault: true,
    );
    chair = _is.ColumnString(
      'chair',
      this,
      hasDefault: true,
    );
    cup = _is.ColumnString(
      'cup',
      this,
      hasDefault: true,
    );
    hideShop = _is.ColumnBool(
      'hideShop',
      this,
      hasDefault: true,
    );
    textSize = _is.ColumnInt(
      'textSize',
      this,
      hasDefault: true,
    );
    calm = _is.ColumnBool(
      'calm',
      this,
      hasDefault: true,
    );
    captions = _is.ColumnBool(
      'captions',
      this,
      hasDefault: true,
    );
    alwaysType = _is.ColumnBool(
      'alwaysType',
      this,
      hasDefault: true,
    );
    keepWords = _is.ColumnBool(
      'keepWords',
      this,
      hasDefault: true,
    );
    nearby = _is.ColumnBool(
      'nearby',
      this,
      hasDefault: true,
    );
    owlLanguage = _is.ColumnString(
      'owlLanguage',
      this,
      hasDefault: true,
    );
    restUntil = _is.ColumnDateTime(
      'restUntil',
      this,
    );
    warning = _is.ColumnString(
      'warning',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    lastSeenAt = _is.ColumnDateTime(
      'lastSeenAt',
      this,
      hasDefault: true,
    );
  }

  late final PlayerUpdateTable updateTable;

  late final _is.ColumnUuid authUserId;

  late final _is.ColumnString nickname;

  late final _is.ColumnInt person;

  late final _is.ColumnDateTime adultDeclaredAt;

  late final _is.ColumnInt stars;

  /// The place of every table I start. My chair comes along to other tables.
  late final _is.ColumnString look;

  late final _is.ColumnString chair;

  late final _is.ColumnString cup;

  /// Shows only what I own already.
  late final _is.ColumnBool hideShop;

  /// 0 is standard, 1 and 2 are bigger.
  late final _is.ColumnInt textSize;

  late final _is.ColumnBool calm;

  late final _is.ColumnBool captions;

  late final _is.ColumnBool alwaysType;

  /// Off: what I said is deleted with the sitting, not after thirty days.
  late final _is.ColumnBool keepWords;

  /// Off: people on the same Wi-Fi do not see me, and I do not see them.
  late final _is.ColumnBool nearby;

  late final _is.ColumnString owlLanguage;

  late final _is.ColumnDateTime restUntil;

  late final _is.ColumnString warning;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime lastSeenAt;

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    nickname,
    person,
    adultDeclaredAt,
    stars,
    look,
    chair,
    cup,
    hideShop,
    textSize,
    calm,
    captions,
    alwaysType,
    keepWords,
    nearby,
    owlLanguage,
    restUntil,
    warning,
    createdAt,
    lastSeenAt,
  ];
}

class PlayerInclude extends _is.IncludeObject {
  PlayerInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Player.t;
}

class PlayerIncludeList extends _is.IncludeList {
  PlayerIncludeList._({
    _is.WhereExpressionBuilder<PlayerTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Player.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Player.t;
}

class PlayerRepository {
  const PlayerRepository._();

  /// Returns a list of [Player]s matching the given query parameters.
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
  Future<List<Player>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PlayerTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PlayerTable>? orderBy,
    _is.OrderByListBuilder<PlayerTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Player>(
      where: where?.call(Player.t),
      orderBy: orderBy?.call(Player.t),
      orderByList: orderByList?.call(Player.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Player]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Player.t`.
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
  _ida.Stream<List<Player>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PlayerTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PlayerTable>? orderBy,
    _is.OrderByListBuilder<PlayerTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Player>(
      where: where?.call(Player.t),
      orderBy: orderBy?.call(Player.t),
      orderByList: orderByList?.call(Player.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Player] matching the given query parameters.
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
  Future<Player?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PlayerTable>? where,
    int? offset,
    _is.OrderByBuilder<PlayerTable>? orderBy,
    _is.OrderByListBuilder<PlayerTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Player>(
      where: where?.call(Player.t),
      orderBy: orderBy?.call(Player.t),
      orderByList: orderByList?.call(Player.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Player] by its [id] or null if no such row exists.
  Future<Player?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Player>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Player]s in the list and returns the inserted rows.
  ///
  /// The returned [Player]s will have their `id` fields set.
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
  Future<List<Player>> insert(
    _is.DatabaseSession session,
    List<Player> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Player>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Player] and returns the inserted row.
  ///
  /// The returned [Player] will have its `id` field set.
  Future<Player> insertRow(
    _is.DatabaseSession session,
    Player row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Player>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Player]s in the list and returns the resulting rows.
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
  /// The returned [Player]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Player>> upsert(
    _is.DatabaseSession session,
    List<Player> rows, {
    required _is.ColumnSelections<PlayerTable> conflictColumns,
    _is.ColumnSelections<PlayerTable>? updateColumns,
    _is.WhereExpressionBuilder<PlayerTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Player>(
      rows,
      conflictColumns: conflictColumns(Player.t),
      updateColumns: updateColumns?.call(Player.t),
      updateWhere: updateWhere?.call(Player.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Player] and returns the resulting row.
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
  /// The returned [Player] will have its `id` field set.
  Future<Player?> upsertRow(
    _is.DatabaseSession session,
    Player row, {
    required _is.ColumnSelections<PlayerTable> conflictColumns,
    _is.ColumnSelections<PlayerTable>? updateColumns,
    _is.WhereExpressionBuilder<PlayerTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Player>(
      row,
      conflictColumns: conflictColumns(Player.t),
      updateColumns: updateColumns?.call(Player.t),
      updateWhere: updateWhere?.call(Player.t),
      transaction: transaction,
    );
  }

  /// Updates all [Player]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Player>> update(
    _is.DatabaseSession session,
    List<Player> rows, {
    _is.ColumnSelections<PlayerTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Player>(
      rows,
      columns: columns?.call(Player.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Player]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Player> updateRow(
    _is.DatabaseSession session,
    Player row, {
    _is.ColumnSelections<PlayerTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Player>(
      row,
      columns: columns?.call(Player.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Player] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Player?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<PlayerUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Player>(
      id,
      columnValues: columnValues(Player.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Player]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Player>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<PlayerUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<PlayerTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PlayerTable>? orderBy,
    _is.OrderByListBuilder<PlayerTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Player>(
      columnValues: columnValues(Player.t.updateTable),
      where: where(Player.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Player.t),
      orderByList: orderByList?.call(Player.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Player]s in the list and returns the deleted rows.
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
  Future<List<Player>> delete(
    _is.DatabaseSession session,
    List<Player> rows, {
    _is.OrderByBuilder<PlayerTable>? orderBy,
    _is.OrderByListBuilder<PlayerTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Player>(
      rows,
      orderBy: orderBy?.call(Player.t),
      orderByList: orderByList?.call(Player.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Player].
  Future<Player> deleteRow(
    _is.DatabaseSession session,
    Player row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Player>(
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
  Future<List<Player>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PlayerTable> where,
    _is.OrderByBuilder<PlayerTable>? orderBy,
    _is.OrderByListBuilder<PlayerTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Player>(
      where: where(Player.t),
      orderBy: orderBy?.call(Player.t),
      orderByList: orderByList?.call(Player.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PlayerTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Player>(
      where: where?.call(Player.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Player] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PlayerTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Player>(
      where: where(Player.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
