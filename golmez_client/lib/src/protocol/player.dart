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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class Player
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
    required _isc.UuidValue authUserId,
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
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      nickname: jsonSerialization['nickname'] as String,
      person: jsonSerialization['person'] as int,
      adultDeclaredAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['adultDeclaredAt'],
      ),
      stars: jsonSerialization['stars'] as int?,
      look: jsonSerialization['look'] as String?,
      chair: jsonSerialization['chair'] as String?,
      cup: jsonSerialization['cup'] as String?,
      hideShop: jsonSerialization['hideShop'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['hideShop']),
      textSize: jsonSerialization['textSize'] as int?,
      calm: jsonSerialization['calm'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['calm']),
      captions: jsonSerialization['captions'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['captions']),
      alwaysType: jsonSerialization['alwaysType'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['alwaysType']),
      keepWords: jsonSerialization['keepWords'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['keepWords']),
      nearby: jsonSerialization['nearby'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['nearby']),
      owlLanguage: jsonSerialization['owlLanguage'] as String?,
      restUntil: jsonSerialization['restUntil'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['restUntil']),
      warning: jsonSerialization['warning'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      lastSeenAt: jsonSerialization['lastSeenAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastSeenAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue authUserId;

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

  /// Returns a shallow copy of this [Player]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Player copyWith({
    int? id,
    _isc.UuidValue? authUserId,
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
    DateTime? restUntil = const _isc.$UndefinedDateTime(),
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PlayerImpl extends Player {
  _PlayerImpl({
    int? id,
    required _isc.UuidValue authUserId,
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
  @_isc.useResult
  @override
  Player copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId,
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
    DateTime? restUntil = const _isc.$UndefinedDateTime(),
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
      restUntil: restUntil is _isc.UndefinedSentinel
          ? this.restUntil
          : restUntil,
      warning: warning is String? ? warning : this.warning,
      createdAt: createdAt ?? this.createdAt,
      lastSeenAt: lastSeenAt ?? this.lastSeenAt,
    );
  }
}
