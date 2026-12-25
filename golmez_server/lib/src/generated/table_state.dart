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
import 'chit_view.dart' as _ijitp6s4;
import 'debate.dart' as _imp9ie0f;
import 'fix.dart' as _i209fny4;
import 'guest.dart' as _ih9iep0x;
import 'hold.dart' as _i0moiy08;
import 'line_entry.dart' as _iniifodp;
import 'phase.dart' as _i5289tap;
import 'plan_piece.dart' as _is1x1ljm;
import 'plan_shape.dart' as _isaxhi7j;
import 'points_view.dart' as _itwnp3r6;
import 'pour_entry.dart' as _i7ryelxy;
import 'rules.dart' as _icf1w22n;
import 'seat_state.dart' as _it43ngsy;
import 'sent_chit.dart' as _im2t4ljx;
import 'talk_step.dart' as _imigrc6b;
import 'topic_card.dart' as _ix72jbte;
import 'turn.dart' as _i0nsa51h;
import 'verdict.dart' as _iau63l5f;

abstract class TableState
    implements _is.SerializableModel, _is.ProtocolSerialization {
  TableState._({
    required this.sittingId,
    required this.code,
    int? seq,
    int? round,
    int? nextId,
    required this.rules,
    required this.hostId,
    required this.seats,
    required this.phase,
    required this.step,
    required this.startedMs,
    this.endsMs,
    this.pausedMs,
    bool? waiting,
    int? bells,
    this.stepStartedMs,
    this.stepEndsMs,
    int? minutesAdded,
    this.topic,
    required this.proposals,
    required this.line,
    this.offerTo,
    required this.offered,
    this.idleMs,
    this.turn,
    int? turnCount,
    int? totaTurns,
    bool? lastWasTota,
    required this.pours,
    required this.chits,
    this.shape,
    this.tied,
    bool? byLot,
    this.planId,
    required this.pieces,
    required this.holds,
    bool? notYetUsed,
    this.notYetReason,
    bool? sealed,
    bool? agreedByAll,
    this.verdict,
    bool? owlAsleep,
    this.ownWarmth,
    required this.points,
    this.savedPlanId,
    this.notice,
    required this.blocked,
    this.debate,
    this.fix,
    this.hallId,
    this.circles,
    this.guests,
    this.sent,
    this.look,
    this.cup,
    this.owlLanguage,
    this.chairMs,
  }) : seq = seq ?? 0,
       round = round ?? 1,
       nextId = nextId ?? 1,
       waiting = waiting ?? false,
       bells = bells ?? 0,
       minutesAdded = minutesAdded ?? 0,
       turnCount = turnCount ?? 0,
       totaTurns = totaTurns ?? 0,
       lastWasTota = lastWasTota ?? false,
       byLot = byLot ?? false,
       notYetUsed = notYetUsed ?? false,
       sealed = sealed ?? false,
       agreedByAll = agreedByAll ?? false,
       owlAsleep = owlAsleep ?? false;

  factory TableState({
    required int sittingId,
    required String code,
    int? seq,
    int? round,
    int? nextId,
    required _icf1w22n.Rules rules,
    required int hostId,
    required List<_it43ngsy.SeatState> seats,
    required _i5289tap.Phase phase,
    required _imigrc6b.TalkStep step,
    required int startedMs,
    int? endsMs,
    int? pausedMs,
    bool? waiting,
    int? bells,
    int? stepStartedMs,
    int? stepEndsMs,
    int? minutesAdded,
    _ix72jbte.TopicCard? topic,
    required List<_ix72jbte.TopicCard> proposals,
    required List<_iniifodp.LineEntry> line,
    int? offerTo,
    required List<int> offered,
    int? idleMs,
    _i0nsa51h.Turn? turn,
    int? turnCount,
    int? totaTurns,
    bool? lastWasTota,
    required List<_i7ryelxy.PourEntry> pours,
    required List<_ijitp6s4.ChitView> chits,
    _isaxhi7j.PlanShape? shape,
    List<_isaxhi7j.PlanShape>? tied,
    bool? byLot,
    int? planId,
    required List<_is1x1ljm.PlanPiece> pieces,
    required List<_i0moiy08.Hold> holds,
    bool? notYetUsed,
    String? notYetReason,
    bool? sealed,
    bool? agreedByAll,
    _iau63l5f.Verdict? verdict,
    bool? owlAsleep,
    int? ownWarmth,
    required List<_itwnp3r6.PointsView> points,
    int? savedPlanId,
    String? notice,
    required List<int> blocked,
    _imp9ie0f.Debate? debate,
    _i209fny4.Fix? fix,
    int? hallId,
    List<int>? circles,
    List<_ih9iep0x.Guest>? guests,
    List<_im2t4ljx.SentChit>? sent,
    String? look,
    String? cup,
    String? owlLanguage,
    int? chairMs,
  }) = _TableStateImpl;

  factory TableState.fromJson(Map<String, dynamic> jsonSerialization) {
    return TableState(
      sittingId: jsonSerialization['sittingId'] as int,
      code: jsonSerialization['code'] as String,
      seq: jsonSerialization['seq'] as int?,
      round: jsonSerialization['round'] as int?,
      nextId: jsonSerialization['nextId'] as int?,
      rules: _iz5htk8q.Protocol().deserialize<_icf1w22n.Rules>(
        jsonSerialization['rules'],
      ),
      hostId: jsonSerialization['hostId'] as int,
      seats: _iz5htk8q.Protocol().deserialize<List<_it43ngsy.SeatState>>(
        jsonSerialization['seats'],
      ),
      phase: _i5289tap.Phase.fromJson((jsonSerialization['phase'] as String)),
      step: _imigrc6b.TalkStep.fromJson((jsonSerialization['step'] as String)),
      startedMs: jsonSerialization['startedMs'] as int,
      endsMs: jsonSerialization['endsMs'] as int?,
      pausedMs: jsonSerialization['pausedMs'] as int?,
      waiting: jsonSerialization['waiting'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['waiting']),
      bells: jsonSerialization['bells'] as int?,
      stepStartedMs: jsonSerialization['stepStartedMs'] as int?,
      stepEndsMs: jsonSerialization['stepEndsMs'] as int?,
      minutesAdded: jsonSerialization['minutesAdded'] as int?,
      topic: jsonSerialization['topic'] == null
          ? null
          : _iz5htk8q.Protocol().deserialize<_ix72jbte.TopicCard>(
              jsonSerialization['topic'],
            ),
      proposals: _iz5htk8q.Protocol().deserialize<List<_ix72jbte.TopicCard>>(
        jsonSerialization['proposals'],
      ),
      line: _iz5htk8q.Protocol().deserialize<List<_iniifodp.LineEntry>>(
        jsonSerialization['line'],
      ),
      offerTo: jsonSerialization['offerTo'] as int?,
      offered: _iz5htk8q.Protocol().deserialize<List<int>>(
        jsonSerialization['offered'],
      ),
      idleMs: jsonSerialization['idleMs'] as int?,
      turn: jsonSerialization['turn'] == null
          ? null
          : _iz5htk8q.Protocol().deserialize<_i0nsa51h.Turn>(
              jsonSerialization['turn'],
            ),
      turnCount: jsonSerialization['turnCount'] as int?,
      totaTurns: jsonSerialization['totaTurns'] as int?,
      lastWasTota: jsonSerialization['lastWasTota'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['lastWasTota']),
      pours: _iz5htk8q.Protocol().deserialize<List<_i7ryelxy.PourEntry>>(
        jsonSerialization['pours'],
      ),
      chits: _iz5htk8q.Protocol().deserialize<List<_ijitp6s4.ChitView>>(
        jsonSerialization['chits'],
      ),
      shape: jsonSerialization['shape'] == null
          ? null
          : _isaxhi7j.PlanShape.fromJson(
              (jsonSerialization['shape'] as String),
            ),
      tied: jsonSerialization['tied'] == null
          ? null
          : _iz5htk8q.Protocol().deserialize<List<_isaxhi7j.PlanShape>>(
              jsonSerialization['tied'],
            ),
      byLot: jsonSerialization['byLot'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['byLot']),
      planId: jsonSerialization['planId'] as int?,
      pieces: _iz5htk8q.Protocol().deserialize<List<_is1x1ljm.PlanPiece>>(
        jsonSerialization['pieces'],
      ),
      holds: _iz5htk8q.Protocol().deserialize<List<_i0moiy08.Hold>>(
        jsonSerialization['holds'],
      ),
      notYetUsed: jsonSerialization['notYetUsed'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['notYetUsed']),
      notYetReason: jsonSerialization['notYetReason'] as String?,
      sealed: jsonSerialization['sealed'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['sealed']),
      agreedByAll: jsonSerialization['agreedByAll'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['agreedByAll']),
      verdict: jsonSerialization['verdict'] == null
          ? null
          : _iz5htk8q.Protocol().deserialize<_iau63l5f.Verdict>(
              jsonSerialization['verdict'],
            ),
      owlAsleep: jsonSerialization['owlAsleep'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['owlAsleep']),
      ownWarmth: jsonSerialization['ownWarmth'] as int?,
      points: _iz5htk8q.Protocol().deserialize<List<_itwnp3r6.PointsView>>(
        jsonSerialization['points'],
      ),
      savedPlanId: jsonSerialization['savedPlanId'] as int?,
      notice: jsonSerialization['notice'] as String?,
      blocked: _iz5htk8q.Protocol().deserialize<List<int>>(
        jsonSerialization['blocked'],
      ),
      debate: jsonSerialization['debate'] == null
          ? null
          : _iz5htk8q.Protocol().deserialize<_imp9ie0f.Debate>(
              jsonSerialization['debate'],
            ),
      fix: jsonSerialization['fix'] == null
          ? null
          : _iz5htk8q.Protocol().deserialize<_i209fny4.Fix>(
              jsonSerialization['fix'],
            ),
      hallId: jsonSerialization['hallId'] as int?,
      circles: jsonSerialization['circles'] == null
          ? null
          : _iz5htk8q.Protocol().deserialize<List<int>>(
              jsonSerialization['circles'],
            ),
      guests: jsonSerialization['guests'] == null
          ? null
          : _iz5htk8q.Protocol().deserialize<List<_ih9iep0x.Guest>>(
              jsonSerialization['guests'],
            ),
      sent: jsonSerialization['sent'] == null
          ? null
          : _iz5htk8q.Protocol().deserialize<List<_im2t4ljx.SentChit>>(
              jsonSerialization['sent'],
            ),
      look: jsonSerialization['look'] as String?,
      cup: jsonSerialization['cup'] as String?,
      owlLanguage: jsonSerialization['owlLanguage'] as String?,
      chairMs: jsonSerialization['chairMs'] as int?,
    );
  }

  /// Server only: the whole table. Saved as the snapshot that survives a restart.
  int sittingId;

  String code;

  int seq;

  int round;

  int nextId;

  _icf1w22n.Rules rules;

  int hostId;

  List<_it43ngsy.SeatState> seats;

  _i5289tap.Phase phase;

  _imigrc6b.TalkStep step;

  int startedMs;

  int? endsMs;

  int? pausedMs;

  /// Paused because fewer than two people are connected.
  bool waiting;

  /// Minutes the table gave itself after the bell.
  int bells;

  int? stepStartedMs;

  int? stepEndsMs;

  int minutesAdded;

  _ix72jbte.TopicCard? topic;

  List<_ix72jbte.TopicCard> proposals;

  List<_iniifodp.LineEntry> line;

  int? offerTo;

  List<int> offered;

  int? idleMs;

  _i0nsa51h.Turn? turn;

  int turnCount;

  int totaTurns;

  bool lastWasTota;

  List<_i7ryelxy.PourEntry> pours;

  List<_ijitp6s4.ChitView> chits;

  _isaxhi7j.PlanShape? shape;

  /// The shapes of a second vote, and whether a coin had to decide.
  List<_isaxhi7j.PlanShape>? tied;

  bool byLot;

  int? planId;

  List<_is1x1ljm.PlanPiece> pieces;

  List<_i0moiy08.Hold> holds;

  bool notYetUsed;

  String? notYetReason;

  bool sealed;

  bool agreedByAll;

  _iau63l5f.Verdict? verdict;

  bool owlAsleep;

  int? ownWarmth;

  List<_itwnp3r6.PointsView> points;

  int? savedPlanId;

  String? notice;

  List<int> blocked;

  _imp9ie0f.Debate? debate;

  _i209fny4.Fix? fix;

  int? hallId;

  List<int>? circles;

  List<_ih9iep0x.Guest>? guests;

  List<_im2t4ljx.SentChit>? sent;

  String? look;

  String? cup;

  String? owlLanguage;

  /// When somebody from the audience last got a chair.
  int? chairMs;

  /// Returns a shallow copy of this [TableState]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  TableState copyWith({
    int? sittingId,
    String? code,
    int? seq,
    int? round,
    int? nextId,
    _icf1w22n.Rules? rules,
    int? hostId,
    List<_it43ngsy.SeatState>? seats,
    _i5289tap.Phase? phase,
    _imigrc6b.TalkStep? step,
    int? startedMs,
    int? endsMs,
    int? pausedMs,
    bool? waiting,
    int? bells,
    int? stepStartedMs,
    int? stepEndsMs,
    int? minutesAdded,
    _ix72jbte.TopicCard? topic = const _UndefinedTableState$topic(),
    List<_ix72jbte.TopicCard>? proposals,
    List<_iniifodp.LineEntry>? line,
    int? offerTo,
    List<int>? offered,
    int? idleMs,
    _i0nsa51h.Turn? turn = const _UndefinedTableState$turn(),
    int? turnCount,
    int? totaTurns,
    bool? lastWasTota,
    List<_i7ryelxy.PourEntry>? pours,
    List<_ijitp6s4.ChitView>? chits,
    _isaxhi7j.PlanShape? shape,
    List<_isaxhi7j.PlanShape>? tied =
        const _is.$UndefinedList<_isaxhi7j.PlanShape>(),
    bool? byLot,
    int? planId,
    List<_is1x1ljm.PlanPiece>? pieces,
    List<_i0moiy08.Hold>? holds,
    bool? notYetUsed,
    String? notYetReason,
    bool? sealed,
    bool? agreedByAll,
    _iau63l5f.Verdict? verdict = const _UndefinedTableState$verdict(),
    bool? owlAsleep,
    int? ownWarmth,
    List<_itwnp3r6.PointsView>? points,
    int? savedPlanId,
    String? notice,
    List<int>? blocked,
    _imp9ie0f.Debate? debate = const _UndefinedTableState$debate(),
    _i209fny4.Fix? fix = const _UndefinedTableState$fix(),
    int? hallId,
    List<int>? circles = const _is.$UndefinedList<int>(),
    List<_ih9iep0x.Guest>? guests = const _is.$UndefinedList<_ih9iep0x.Guest>(),
    List<_im2t4ljx.SentChit>? sent =
        const _is.$UndefinedList<_im2t4ljx.SentChit>(),
    String? look,
    String? cup,
    String? owlLanguage,
    int? chairMs,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TableState',
      'sittingId': sittingId,
      'code': code,
      'seq': seq,
      'round': round,
      'nextId': nextId,
      'rules': rules.toJson(),
      'hostId': hostId,
      'seats': seats.toJson(valueToJson: (v) => v.toJson()),
      'phase': phase.toJson(),
      'step': step.toJson(),
      'startedMs': startedMs,
      if (endsMs != null) 'endsMs': endsMs,
      if (pausedMs != null) 'pausedMs': pausedMs,
      'waiting': waiting,
      'bells': bells,
      if (stepStartedMs != null) 'stepStartedMs': stepStartedMs,
      if (stepEndsMs != null) 'stepEndsMs': stepEndsMs,
      'minutesAdded': minutesAdded,
      if (topic != null) 'topic': topic?.toJson(),
      'proposals': proposals.toJson(valueToJson: (v) => v.toJson()),
      'line': line.toJson(valueToJson: (v) => v.toJson()),
      if (offerTo != null) 'offerTo': offerTo,
      'offered': offered.toJson(),
      if (idleMs != null) 'idleMs': idleMs,
      if (turn != null) 'turn': turn?.toJson(),
      'turnCount': turnCount,
      'totaTurns': totaTurns,
      'lastWasTota': lastWasTota,
      'pours': pours.toJson(valueToJson: (v) => v.toJson()),
      'chits': chits.toJson(valueToJson: (v) => v.toJson()),
      if (shape != null) 'shape': shape?.toJson(),
      if (tied != null) 'tied': tied?.toJson(valueToJson: (v) => v.toJson()),
      'byLot': byLot,
      if (planId != null) 'planId': planId,
      'pieces': pieces.toJson(valueToJson: (v) => v.toJson()),
      'holds': holds.toJson(valueToJson: (v) => v.toJson()),
      'notYetUsed': notYetUsed,
      if (notYetReason != null) 'notYetReason': notYetReason,
      'sealed': sealed,
      'agreedByAll': agreedByAll,
      if (verdict != null) 'verdict': verdict?.toJson(),
      'owlAsleep': owlAsleep,
      if (ownWarmth != null) 'ownWarmth': ownWarmth,
      'points': points.toJson(valueToJson: (v) => v.toJson()),
      if (savedPlanId != null) 'savedPlanId': savedPlanId,
      if (notice != null) 'notice': notice,
      'blocked': blocked.toJson(),
      if (debate != null) 'debate': debate?.toJson(),
      if (fix != null) 'fix': fix?.toJson(),
      if (hallId != null) 'hallId': hallId,
      if (circles != null) 'circles': circles?.toJson(),
      if (guests != null)
        'guests': guests?.toJson(valueToJson: (v) => v.toJson()),
      if (sent != null) 'sent': sent?.toJson(valueToJson: (v) => v.toJson()),
      if (look != null) 'look': look,
      if (cup != null) 'cup': cup,
      if (owlLanguage != null) 'owlLanguage': owlLanguage,
      if (chairMs != null) 'chairMs': chairMs,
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

class _UndefinedTableState$topic extends _is.UndefinedSentinel
    implements _ix72jbte.TopicCard {
  const _UndefinedTableState$topic();
}

class _UndefinedTableState$turn extends _is.UndefinedSentinel
    implements _i0nsa51h.Turn {
  const _UndefinedTableState$turn();
}

class _UndefinedTableState$verdict extends _is.UndefinedSentinel
    implements _iau63l5f.Verdict {
  const _UndefinedTableState$verdict();
}

class _UndefinedTableState$debate extends _is.UndefinedSentinel
    implements _imp9ie0f.Debate {
  const _UndefinedTableState$debate();
}

class _UndefinedTableState$fix extends _is.UndefinedSentinel
    implements _i209fny4.Fix {
  const _UndefinedTableState$fix();
}

class _TableStateImpl extends TableState {
  _TableStateImpl({
    required int sittingId,
    required String code,
    int? seq,
    int? round,
    int? nextId,
    required _icf1w22n.Rules rules,
    required int hostId,
    required List<_it43ngsy.SeatState> seats,
    required _i5289tap.Phase phase,
    required _imigrc6b.TalkStep step,
    required int startedMs,
    int? endsMs,
    int? pausedMs,
    bool? waiting,
    int? bells,
    int? stepStartedMs,
    int? stepEndsMs,
    int? minutesAdded,
    _ix72jbte.TopicCard? topic,
    required List<_ix72jbte.TopicCard> proposals,
    required List<_iniifodp.LineEntry> line,
    int? offerTo,
    required List<int> offered,
    int? idleMs,
    _i0nsa51h.Turn? turn,
    int? turnCount,
    int? totaTurns,
    bool? lastWasTota,
    required List<_i7ryelxy.PourEntry> pours,
    required List<_ijitp6s4.ChitView> chits,
    _isaxhi7j.PlanShape? shape,
    List<_isaxhi7j.PlanShape>? tied,
    bool? byLot,
    int? planId,
    required List<_is1x1ljm.PlanPiece> pieces,
    required List<_i0moiy08.Hold> holds,
    bool? notYetUsed,
    String? notYetReason,
    bool? sealed,
    bool? agreedByAll,
    _iau63l5f.Verdict? verdict,
    bool? owlAsleep,
    int? ownWarmth,
    required List<_itwnp3r6.PointsView> points,
    int? savedPlanId,
    String? notice,
    required List<int> blocked,
    _imp9ie0f.Debate? debate,
    _i209fny4.Fix? fix,
    int? hallId,
    List<int>? circles,
    List<_ih9iep0x.Guest>? guests,
    List<_im2t4ljx.SentChit>? sent,
    String? look,
    String? cup,
    String? owlLanguage,
    int? chairMs,
  }) : super._(
         sittingId: sittingId,
         code: code,
         seq: seq,
         round: round,
         nextId: nextId,
         rules: rules,
         hostId: hostId,
         seats: seats,
         phase: phase,
         step: step,
         startedMs: startedMs,
         endsMs: endsMs,
         pausedMs: pausedMs,
         waiting: waiting,
         bells: bells,
         stepStartedMs: stepStartedMs,
         stepEndsMs: stepEndsMs,
         minutesAdded: minutesAdded,
         topic: topic,
         proposals: proposals,
         line: line,
         offerTo: offerTo,
         offered: offered,
         idleMs: idleMs,
         turn: turn,
         turnCount: turnCount,
         totaTurns: totaTurns,
         lastWasTota: lastWasTota,
         pours: pours,
         chits: chits,
         shape: shape,
         tied: tied,
         byLot: byLot,
         planId: planId,
         pieces: pieces,
         holds: holds,
         notYetUsed: notYetUsed,
         notYetReason: notYetReason,
         sealed: sealed,
         agreedByAll: agreedByAll,
         verdict: verdict,
         owlAsleep: owlAsleep,
         ownWarmth: ownWarmth,
         points: points,
         savedPlanId: savedPlanId,
         notice: notice,
         blocked: blocked,
         debate: debate,
         fix: fix,
         hallId: hallId,
         circles: circles,
         guests: guests,
         sent: sent,
         look: look,
         cup: cup,
         owlLanguage: owlLanguage,
         chairMs: chairMs,
       );

  /// Returns a shallow copy of this [TableState]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  TableState copyWith({
    int? sittingId,
    String? code,
    int? seq,
    int? round,
    int? nextId,
    _icf1w22n.Rules? rules,
    int? hostId,
    List<_it43ngsy.SeatState>? seats,
    _i5289tap.Phase? phase,
    _imigrc6b.TalkStep? step,
    int? startedMs,
    Object? endsMs = _Undefined,
    Object? pausedMs = _Undefined,
    bool? waiting,
    int? bells,
    Object? stepStartedMs = _Undefined,
    Object? stepEndsMs = _Undefined,
    int? minutesAdded,
    _ix72jbte.TopicCard? topic = const _UndefinedTableState$topic(),
    List<_ix72jbte.TopicCard>? proposals,
    List<_iniifodp.LineEntry>? line,
    Object? offerTo = _Undefined,
    List<int>? offered,
    Object? idleMs = _Undefined,
    _i0nsa51h.Turn? turn = const _UndefinedTableState$turn(),
    int? turnCount,
    int? totaTurns,
    bool? lastWasTota,
    List<_i7ryelxy.PourEntry>? pours,
    List<_ijitp6s4.ChitView>? chits,
    Object? shape = _Undefined,
    List<_isaxhi7j.PlanShape>? tied =
        const _is.$UndefinedList<_isaxhi7j.PlanShape>(),
    bool? byLot,
    Object? planId = _Undefined,
    List<_is1x1ljm.PlanPiece>? pieces,
    List<_i0moiy08.Hold>? holds,
    bool? notYetUsed,
    Object? notYetReason = _Undefined,
    bool? sealed,
    bool? agreedByAll,
    _iau63l5f.Verdict? verdict = const _UndefinedTableState$verdict(),
    bool? owlAsleep,
    Object? ownWarmth = _Undefined,
    List<_itwnp3r6.PointsView>? points,
    Object? savedPlanId = _Undefined,
    Object? notice = _Undefined,
    List<int>? blocked,
    _imp9ie0f.Debate? debate = const _UndefinedTableState$debate(),
    _i209fny4.Fix? fix = const _UndefinedTableState$fix(),
    Object? hallId = _Undefined,
    List<int>? circles = const _is.$UndefinedList<int>(),
    List<_ih9iep0x.Guest>? guests = const _is.$UndefinedList<_ih9iep0x.Guest>(),
    List<_im2t4ljx.SentChit>? sent =
        const _is.$UndefinedList<_im2t4ljx.SentChit>(),
    Object? look = _Undefined,
    Object? cup = _Undefined,
    Object? owlLanguage = _Undefined,
    Object? chairMs = _Undefined,
  }) {
    return TableState(
      sittingId: sittingId ?? this.sittingId,
      code: code ?? this.code,
      seq: seq ?? this.seq,
      round: round ?? this.round,
      nextId: nextId ?? this.nextId,
      rules: rules ?? this.rules.copyWith(),
      hostId: hostId ?? this.hostId,
      seats: seats ?? this.seats.map((e0) => e0.copyWith()).toList(),
      phase: phase ?? this.phase,
      step: step ?? this.step,
      startedMs: startedMs ?? this.startedMs,
      endsMs: endsMs is int? ? endsMs : this.endsMs,
      pausedMs: pausedMs is int? ? pausedMs : this.pausedMs,
      waiting: waiting ?? this.waiting,
      bells: bells ?? this.bells,
      stepStartedMs: stepStartedMs is int? ? stepStartedMs : this.stepStartedMs,
      stepEndsMs: stepEndsMs is int? ? stepEndsMs : this.stepEndsMs,
      minutesAdded: minutesAdded ?? this.minutesAdded,
      topic: topic is _is.UndefinedSentinel ? this.topic?.copyWith() : topic,
      proposals:
          proposals ?? this.proposals.map((e0) => e0.copyWith()).toList(),
      line: line ?? this.line.map((e0) => e0.copyWith()).toList(),
      offerTo: offerTo is int? ? offerTo : this.offerTo,
      offered: offered ?? this.offered.map((e0) => e0).toList(),
      idleMs: idleMs is int? ? idleMs : this.idleMs,
      turn: turn is _is.UndefinedSentinel ? this.turn?.copyWith() : turn,
      turnCount: turnCount ?? this.turnCount,
      totaTurns: totaTurns ?? this.totaTurns,
      lastWasTota: lastWasTota ?? this.lastWasTota,
      pours: pours ?? this.pours.map((e0) => e0.copyWith()).toList(),
      chits: chits ?? this.chits.map((e0) => e0.copyWith()).toList(),
      shape: shape is _isaxhi7j.PlanShape? ? shape : this.shape,
      tied: tied is _is.UndefinedSentinel
          ? this.tied?.map((e0) => e0).toList()
          : tied,
      byLot: byLot ?? this.byLot,
      planId: planId is int? ? planId : this.planId,
      pieces: pieces ?? this.pieces.map((e0) => e0.copyWith()).toList(),
      holds: holds ?? this.holds.map((e0) => e0.copyWith()).toList(),
      notYetUsed: notYetUsed ?? this.notYetUsed,
      notYetReason: notYetReason is String? ? notYetReason : this.notYetReason,
      sealed: sealed ?? this.sealed,
      agreedByAll: agreedByAll ?? this.agreedByAll,
      verdict: verdict is _is.UndefinedSentinel
          ? this.verdict?.copyWith()
          : verdict,
      owlAsleep: owlAsleep ?? this.owlAsleep,
      ownWarmth: ownWarmth is int? ? ownWarmth : this.ownWarmth,
      points: points ?? this.points.map((e0) => e0.copyWith()).toList(),
      savedPlanId: savedPlanId is int? ? savedPlanId : this.savedPlanId,
      notice: notice is String? ? notice : this.notice,
      blocked: blocked ?? this.blocked.map((e0) => e0).toList(),
      debate: debate is _is.UndefinedSentinel
          ? this.debate?.copyWith()
          : debate,
      fix: fix is _is.UndefinedSentinel ? this.fix?.copyWith() : fix,
      hallId: hallId is int? ? hallId : this.hallId,
      circles: circles is _is.UndefinedSentinel
          ? this.circles?.map((e0) => e0).toList()
          : circles,
      guests: guests is _is.UndefinedSentinel
          ? this.guests?.map((e0) => e0.copyWith()).toList()
          : guests,
      sent: sent is _is.UndefinedSentinel
          ? this.sent?.map((e0) => e0.copyWith()).toList()
          : sent,
      look: look is String? ? look : this.look,
      cup: cup is String? ? cup : this.cup,
      owlLanguage: owlLanguage is String? ? owlLanguage : this.owlLanguage,
      chairMs: chairMs is int? ? chairMs : this.chairMs,
    );
  }
}
