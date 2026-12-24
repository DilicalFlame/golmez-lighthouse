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
    DateTime? createdAt,
    DateTime? lastSeenAt,
  }) : stars = stars ?? 0,
       createdAt = createdAt ?? DateTime.now(),
       lastSeenAt = lastSeenAt ?? DateTime.now();

  factory Player({
    int? id,
    required _isc.UuidValue authUserId,
    required String nickname,
    required int person,
    required DateTime adultDeclaredAt,
    int? stars,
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
    DateTime? createdAt,
    DateTime? lastSeenAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         nickname: nickname,
         person: person,
         adultDeclaredAt: adultDeclaredAt,
         stars: stars,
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
      createdAt: createdAt ?? this.createdAt,
      lastSeenAt: lastSeenAt ?? this.lastSeenAt,
    );
  }
}
