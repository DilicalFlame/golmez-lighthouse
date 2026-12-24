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
import 'package:golmez_server/src/generated/protocol.dart' as _iz5htk8q;
import 'package:serverpod/serverpod.dart' as _is;
import 'note_item.dart' as _ic7l2zly;
import 'plan_shape.dart' as _isaxhi7j;

abstract class SeatState
    implements _is.SerializableModel, _is.ProtocolSerialization {
  SeatState._({
    required this.playerId,
    required this.nickname,
    required this.person,
    required this.joinedMs,
    bool? late,
    bool? online,
    this.awayMs,
    bool? left,
    int? turns,
    bool? ready,
    bool? skipped,
    this.topicVote,
    required this.notes,
    this.keeps,
    this.shapeVote,
    this.seal,
    int? pourChances,
    int? poursMade,
    this.ownPour,
  }) : late = late ?? false,
       online = online ?? true,
       left = left ?? false,
       turns = turns ?? 0,
       ready = ready ?? false,
       skipped = skipped ?? false,
       pourChances = pourChances ?? 0,
       poursMade = poursMade ?? 0;

  factory SeatState({
    required int playerId,
    required String nickname,
    required int person,
    required int joinedMs,
    bool? late,
    bool? online,
    int? awayMs,
    bool? left,
    int? turns,
    bool? ready,
    bool? skipped,
    int? topicVote,
    required List<_ic7l2zly.NoteItem> notes,
    List<int>? keeps,
    _isaxhi7j.PlanShape? shapeVote,
    bool? seal,
    int? pourChances,
    int? poursMade,
    int? ownPour,
  }) = _SeatStateImpl;

  factory SeatState.fromJson(Map<String, dynamic> jsonSerialization) {
    return SeatState(
      playerId: jsonSerialization['playerId'] as int,
      nickname: jsonSerialization['nickname'] as String,
      person: jsonSerialization['person'] as int,
      joinedMs: jsonSerialization['joinedMs'] as int,
      late: jsonSerialization['late'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['late']),
      online: jsonSerialization['online'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['online']),
      awayMs: jsonSerialization['awayMs'] as int?,
      left: jsonSerialization['left'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['left']),
      turns: jsonSerialization['turns'] as int?,
      ready: jsonSerialization['ready'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['ready']),
      skipped: jsonSerialization['skipped'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['skipped']),
      topicVote: jsonSerialization['topicVote'] as int?,
      notes: _iz5htk8q.Protocol().deserialize<List<_ic7l2zly.NoteItem>>(
        jsonSerialization['notes'],
      ),
      keeps: jsonSerialization['keeps'] == null
          ? null
          : _iz5htk8q.Protocol().deserialize<List<int>>(
              jsonSerialization['keeps'],
            ),
      shapeVote: jsonSerialization['shapeVote'] == null
          ? null
          : _isaxhi7j.PlanShape.fromJson(
              (jsonSerialization['shapeVote'] as String),
            ),
      seal: jsonSerialization['seal'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['seal']),
      pourChances: jsonSerialization['pourChances'] as int?,
      poursMade: jsonSerialization['poursMade'] as int?,
      ownPour: jsonSerialization['ownPour'] as int?,
    );
  }

  /// Server only: what one chair knows. Never sent as is, because notes and choices are private.
  int playerId;

  String nickname;

  int person;

  int joinedMs;

  bool late;

  bool online;

  int? awayMs;

  bool left;

  int turns;

  bool ready;

  bool skipped;

  int? topicVote;

  List<_ic7l2zly.NoteItem> notes;

  List<int>? keeps;

  _isaxhi7j.PlanShape? shapeVote;

  bool? seal;

  int pourChances;

  int poursMade;

  int? ownPour;

  /// Returns a shallow copy of this [SeatState]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  SeatState copyWith({
    int? playerId,
    String? nickname,
    int? person,
    int? joinedMs,
    bool? late,
    bool? online,
    int? awayMs,
    bool? left,
    int? turns,
    bool? ready,
    bool? skipped,
    int? topicVote,
    List<_ic7l2zly.NoteItem>? notes,
    List<int>? keeps = const _is.$UndefinedList<int>(),
    _isaxhi7j.PlanShape? shapeVote,
    bool? seal,
    int? pourChances,
    int? poursMade,
    int? ownPour,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SeatState',
      'playerId': playerId,
      'nickname': nickname,
      'person': person,
      'joinedMs': joinedMs,
      'late': late,
      'online': online,
      if (awayMs != null) 'awayMs': awayMs,
      'left': left,
      'turns': turns,
      'ready': ready,
      'skipped': skipped,
      if (topicVote != null) 'topicVote': topicVote,
      'notes': notes.toJson(valueToJson: (v) => v.toJson()),
      if (keeps != null) 'keeps': keeps?.toJson(),
      if (shapeVote != null) 'shapeVote': shapeVote?.toJson(),
      if (seal != null) 'seal': seal,
      'pourChances': pourChances,
      'poursMade': poursMade,
      if (ownPour != null) 'ownPour': ownPour,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SeatStateImpl extends SeatState {
  _SeatStateImpl({
    required int playerId,
    required String nickname,
    required int person,
    required int joinedMs,
    bool? late,
    bool? online,
    int? awayMs,
    bool? left,
    int? turns,
    bool? ready,
    bool? skipped,
    int? topicVote,
    required List<_ic7l2zly.NoteItem> notes,
    List<int>? keeps,
    _isaxhi7j.PlanShape? shapeVote,
    bool? seal,
    int? pourChances,
    int? poursMade,
    int? ownPour,
  }) : super._(
         playerId: playerId,
         nickname: nickname,
         person: person,
         joinedMs: joinedMs,
         late: late,
         online: online,
         awayMs: awayMs,
         left: left,
         turns: turns,
         ready: ready,
         skipped: skipped,
         topicVote: topicVote,
         notes: notes,
         keeps: keeps,
         shapeVote: shapeVote,
         seal: seal,
         pourChances: pourChances,
         poursMade: poursMade,
         ownPour: ownPour,
       );

  /// Returns a shallow copy of this [SeatState]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  SeatState copyWith({
    int? playerId,
    String? nickname,
    int? person,
    int? joinedMs,
    bool? late,
    bool? online,
    Object? awayMs = _Undefined,
    bool? left,
    int? turns,
    bool? ready,
    bool? skipped,
    Object? topicVote = _Undefined,
    List<_ic7l2zly.NoteItem>? notes,
    List<int>? keeps = const _is.$UndefinedList<int>(),
    Object? shapeVote = _Undefined,
    Object? seal = _Undefined,
    int? pourChances,
    int? poursMade,
    Object? ownPour = _Undefined,
  }) {
    return SeatState(
      playerId: playerId ?? this.playerId,
      nickname: nickname ?? this.nickname,
      person: person ?? this.person,
      joinedMs: joinedMs ?? this.joinedMs,
      late: late ?? this.late,
      online: online ?? this.online,
      awayMs: awayMs is int? ? awayMs : this.awayMs,
      left: left ?? this.left,
      turns: turns ?? this.turns,
      ready: ready ?? this.ready,
      skipped: skipped ?? this.skipped,
      topicVote: topicVote is int? ? topicVote : this.topicVote,
      notes: notes ?? this.notes.map((e0) => e0.copyWith()).toList(),
      keeps: keeps is _is.UndefinedSentinel
          ? this.keeps?.map((e0) => e0).toList()
          : keeps,
      shapeVote: shapeVote is _isaxhi7j.PlanShape? ? shapeVote : this.shapeVote,
      seal: seal is bool? ? seal : this.seal,
      pourChances: pourChances ?? this.pourChances,
      poursMade: poursMade ?? this.poursMade,
      ownPour: ownPour is int? ? ownPour : this.ownPour,
    );
  }
}
