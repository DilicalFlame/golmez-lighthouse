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
import 'package:golmez_client/src/protocol/protocol.dart' as _i3xxop22;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'hat.dart' as _i5psaetr;

abstract class SeatView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SeatView._({
    required this.playerId,
    required this.nickname,
    required this.person,
    this.chair,
    required this.host,
    required this.online,
    required this.turns,
    required this.notes,
    required this.ready,
    required this.sealed,
    this.topicVote,
    this.hat,
  });

  factory SeatView({
    required int playerId,
    required String nickname,
    required int person,
    String? chair,
    required bool host,
    required bool online,
    required int turns,
    required int notes,
    required bool ready,
    required bool sealed,
    int? topicVote,
    _i5psaetr.Hat? hat,
  }) = _SeatViewImpl;

  factory SeatView.fromJson(Map<String, dynamic> jsonSerialization) {
    return SeatView(
      playerId: jsonSerialization['playerId'] as int,
      nickname: jsonSerialization['nickname'] as String,
      person: jsonSerialization['person'] as int,
      chair: jsonSerialization['chair'] as String?,
      host: _isc.BoolJsonExtension.fromJson(jsonSerialization['host']),
      online: _isc.BoolJsonExtension.fromJson(jsonSerialization['online']),
      turns: jsonSerialization['turns'] as int,
      notes: jsonSerialization['notes'] as int,
      ready: _isc.BoolJsonExtension.fromJson(jsonSerialization['ready']),
      sealed: _isc.BoolJsonExtension.fromJson(jsonSerialization['sealed']),
      topicVote: jsonSerialization['topicVote'] as int?,
      hat: jsonSerialization['hat'] == null
          ? null
          : _i3xxop22.Protocol().deserialize<_i5psaetr.Hat>(
              jsonSerialization['hat'],
            ),
    );
  }

  int playerId;

  String nickname;

  int person;

  String? chair;

  bool host;

  bool online;

  int turns;

  int notes;

  bool ready;

  bool sealed;

  int? topicVote;

  /// Only told when the plan has been judged.
  _i5psaetr.Hat? hat;

  /// Returns a shallow copy of this [SeatView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SeatView copyWith({
    int? playerId,
    String? nickname,
    int? person,
    String? chair,
    bool? host,
    bool? online,
    int? turns,
    int? notes,
    bool? ready,
    bool? sealed,
    int? topicVote,
    _i5psaetr.Hat? hat = const _UndefinedSeatView$hat(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SeatView',
      'playerId': playerId,
      'nickname': nickname,
      'person': person,
      if (chair != null) 'chair': chair,
      'host': host,
      'online': online,
      'turns': turns,
      'notes': notes,
      'ready': ready,
      'sealed': sealed,
      if (topicVote != null) 'topicVote': topicVote,
      if (hat != null) 'hat': hat?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SeatView',
      'playerId': playerId,
      'nickname': nickname,
      'person': person,
      if (chair != null) 'chair': chair,
      'host': host,
      'online': online,
      'turns': turns,
      'notes': notes,
      'ready': ready,
      'sealed': sealed,
      if (topicVote != null) 'topicVote': topicVote,
      if (hat != null) 'hat': hat?.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedSeatView$hat extends _isc.UndefinedSentinel
    implements _i5psaetr.Hat {
  const _UndefinedSeatView$hat();
}

class _SeatViewImpl extends SeatView {
  _SeatViewImpl({
    required int playerId,
    required String nickname,
    required int person,
    String? chair,
    required bool host,
    required bool online,
    required int turns,
    required int notes,
    required bool ready,
    required bool sealed,
    int? topicVote,
    _i5psaetr.Hat? hat,
  }) : super._(
         playerId: playerId,
         nickname: nickname,
         person: person,
         chair: chair,
         host: host,
         online: online,
         turns: turns,
         notes: notes,
         ready: ready,
         sealed: sealed,
         topicVote: topicVote,
         hat: hat,
       );

  /// Returns a shallow copy of this [SeatView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SeatView copyWith({
    int? playerId,
    String? nickname,
    int? person,
    Object? chair = _Undefined,
    bool? host,
    bool? online,
    int? turns,
    int? notes,
    bool? ready,
    bool? sealed,
    Object? topicVote = _Undefined,
    _i5psaetr.Hat? hat = const _UndefinedSeatView$hat(),
  }) {
    return SeatView(
      playerId: playerId ?? this.playerId,
      nickname: nickname ?? this.nickname,
      person: person ?? this.person,
      chair: chair is String? ? chair : this.chair,
      host: host ?? this.host,
      online: online ?? this.online,
      turns: turns ?? this.turns,
      notes: notes ?? this.notes,
      ready: ready ?? this.ready,
      sealed: sealed ?? this.sealed,
      topicVote: topicVote is int? ? topicVote : this.topicVote,
      hat: hat is _isc.UndefinedSentinel ? this.hat?.copyWith() : hat,
    );
  }
}
