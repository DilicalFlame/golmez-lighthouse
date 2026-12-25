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
import 'hat.dart' as _i5psaetr;
import 'note_item.dart' as _ic7l2zly;
import 'plan_shape.dart' as _isaxhi7j;

abstract class SeatState
    implements _is.SerializableModel, _is.ProtocolSerialization {
  SeatState._({
    required this.playerId,
    required this.nickname,
    required this.person,
    this.chair,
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
    this.more,
    this.seal,
    int? pourChances,
    int? poursMade,
    this.ownPour,
    this.hat,
    this.cracks,
    this.debatePour,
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
    String? chair,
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
    bool? more,
    bool? seal,
    int? pourChances,
    int? poursMade,
    int? ownPour,
    _i5psaetr.Hat? hat,
    List<int>? cracks,
    List<int>? debatePour,
  }) = _SeatStateImpl;

  factory SeatState.fromJson(Map<String, dynamic> jsonSerialization) {
    return SeatState(
      playerId: jsonSerialization['playerId'] as int,
      nickname: jsonSerialization['nickname'] as String,
      person: jsonSerialization['person'] as int,
      chair: jsonSerialization['chair'] as String?,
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
      more: jsonSerialization['more'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['more']),
      seal: jsonSerialization['seal'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['seal']),
      pourChances: jsonSerialization['pourChances'] as int?,
      poursMade: jsonSerialization['poursMade'] as int?,
      ownPour: jsonSerialization['ownPour'] as int?,
      hat: jsonSerialization['hat'] == null
          ? null
          : _iz5htk8q.Protocol().deserialize<_i5psaetr.Hat>(
              jsonSerialization['hat'],
            ),
      cracks: jsonSerialization['cracks'] == null
          ? null
          : _iz5htk8q.Protocol().deserialize<List<int>>(
              jsonSerialization['cracks'],
            ),
      debatePour: jsonSerialization['debatePour'] == null
          ? null
          : _iz5htk8q.Protocol().deserialize<List<int>>(
              jsonSerialization['debatePour'],
            ),
    );
  }

  /// Server only: what one chair knows. Never sent as is, because notes and choices are private.
  int playerId;

  String nickname;

  int person;

  String? chair;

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

  /// When the bell rings: one more minute, or the plan. Null has not said.
  bool? more;

  bool? seal;

  int pourChances;

  int poursMade;

  int? ownPour;

  _i5psaetr.Hat? hat;

  List<int>? cracks;

  List<int>? debatePour;

  /// Returns a shallow copy of this [SeatState]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  SeatState copyWith({
    int? playerId,
    String? nickname,
    int? person,
    String? chair,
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
    bool? more,
    bool? seal,
    int? pourChances,
    int? poursMade,
    int? ownPour,
    _i5psaetr.Hat? hat = const _UndefinedSeatState$hat(),
    List<int>? cracks = const _is.$UndefinedList<int>(),
    List<int>? debatePour = const _is.$UndefinedList<int>(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SeatState',
      'playerId': playerId,
      'nickname': nickname,
      'person': person,
      if (chair != null) 'chair': chair,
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
      if (more != null) 'more': more,
      if (seal != null) 'seal': seal,
      'pourChances': pourChances,
      'poursMade': poursMade,
      if (ownPour != null) 'ownPour': ownPour,
      if (hat != null) 'hat': hat?.toJson(),
      if (cracks != null) 'cracks': cracks?.toJson(),
      if (debatePour != null) 'debatePour': debatePour?.toJson(),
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

class _UndefinedSeatState$hat extends _is.UndefinedSentinel
    implements _i5psaetr.Hat {
  const _UndefinedSeatState$hat();
}

class _SeatStateImpl extends SeatState {
  _SeatStateImpl({
    required int playerId,
    required String nickname,
    required int person,
    String? chair,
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
    bool? more,
    bool? seal,
    int? pourChances,
    int? poursMade,
    int? ownPour,
    _i5psaetr.Hat? hat,
    List<int>? cracks,
    List<int>? debatePour,
  }) : super._(
         playerId: playerId,
         nickname: nickname,
         person: person,
         chair: chair,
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
         more: more,
         seal: seal,
         pourChances: pourChances,
         poursMade: poursMade,
         ownPour: ownPour,
         hat: hat,
         cracks: cracks,
         debatePour: debatePour,
       );

  /// Returns a shallow copy of this [SeatState]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  SeatState copyWith({
    int? playerId,
    String? nickname,
    int? person,
    Object? chair = _Undefined,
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
    Object? more = _Undefined,
    Object? seal = _Undefined,
    int? pourChances,
    int? poursMade,
    Object? ownPour = _Undefined,
    _i5psaetr.Hat? hat = const _UndefinedSeatState$hat(),
    List<int>? cracks = const _is.$UndefinedList<int>(),
    List<int>? debatePour = const _is.$UndefinedList<int>(),
  }) {
    return SeatState(
      playerId: playerId ?? this.playerId,
      nickname: nickname ?? this.nickname,
      person: person ?? this.person,
      chair: chair is String? ? chair : this.chair,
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
      more: more is bool? ? more : this.more,
      seal: seal is bool? ? seal : this.seal,
      pourChances: pourChances ?? this.pourChances,
      poursMade: poursMade ?? this.poursMade,
      ownPour: ownPour is int? ? ownPour : this.ownPour,
      hat: hat is _is.UndefinedSentinel ? this.hat?.copyWith() : hat,
      cracks: cracks is _is.UndefinedSentinel
          ? this.cracks?.map((e0) => e0).toList()
          : cracks,
      debatePour: debatePour is _is.UndefinedSentinel
          ? this.debatePour?.map((e0) => e0).toList()
          : debatePour,
    );
  }
}
