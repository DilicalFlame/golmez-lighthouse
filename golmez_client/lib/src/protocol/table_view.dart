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
import 'chit_view.dart' as _ijitp6s4;
import 'debate.dart' as _imp9ie0f;
import 'fix.dart' as _i209fny4;
import 'guest_view.dart' as _icpogrho;
import 'hat.dart' as _i5psaetr;
import 'hold.dart' as _i0moiy08;
import 'note_item.dart' as _ic7l2zly;
import 'phase.dart' as _i5289tap;
import 'plan_piece.dart' as _is1x1ljm;
import 'plan_shape.dart' as _isaxhi7j;
import 'points_view.dart' as _itwnp3r6;
import 'rules.dart' as _icf1w22n;
import 'seat_view.dart' as _i0nmdhhy;
import 'sent_chit.dart' as _im2t4ljx;
import 'talk_step.dart' as _imigrc6b;
import 'topic_card.dart' as _ix72jbte;
import 'turn.dart' as _i0nsa51h;
import 'verdict.dart' as _iau63l5f;

abstract class TableView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TableView._({
    required this.sittingId,
    required this.code,
    required this.seq,
    required this.round,
    required this.rules,
    this.meId,
    required this.hostId,
    required this.seats,
    required this.phase,
    required this.step,
    required this.startedMs,
    this.endsMs,
    required this.paused,
    bool? waiting,
    int? moreCount,
    int? enoughCount,
    this.myMore,
    this.stepStartedMs,
    this.stepEndsMs,
    this.topic,
    required this.proposals,
    required this.line,
    this.offerTo,
    this.turn,
    required this.pourCount,
    required this.pourNeed,
    this.myPour,
    required this.myNotes,
    required this.chits,
    this.myKeeps,
    required this.keptCount,
    this.shape,
    this.tied,
    bool? byLot,
    required this.shapeVotes,
    this.myShape,
    this.planId,
    required this.pieces,
    required this.holds,
    required this.sealCount,
    required this.sealNeed,
    this.mySeal,
    required this.notYetUsed,
    this.notYetReason,
    required this.agreedByAll,
    this.verdict,
    required this.owlAsleep,
    this.ownWarmth,
    required this.points,
    this.savedPlanId,
    this.notice,
    required this.canSkip,
    this.debate,
    bool? debatePoured,
    this.fix,
    required this.cracks,
    required this.myCracks,
    this.myHat,
    this.hallId,
    this.look,
    this.cup,
    required this.guests,
    required this.sent,
    bool? guest,
  }) : waiting = waiting ?? false,
       moreCount = moreCount ?? 0,
       enoughCount = enoughCount ?? 0,
       byLot = byLot ?? false,
       debatePoured = debatePoured ?? false,
       guest = guest ?? false;

  factory TableView({
    required int sittingId,
    required String code,
    required int seq,
    required int round,
    required _icf1w22n.Rules rules,
    int? meId,
    required int hostId,
    required List<_i0nmdhhy.SeatView> seats,
    required _i5289tap.Phase phase,
    required _imigrc6b.TalkStep step,
    required int startedMs,
    int? endsMs,
    required bool paused,
    bool? waiting,
    int? moreCount,
    int? enoughCount,
    bool? myMore,
    int? stepStartedMs,
    int? stepEndsMs,
    _ix72jbte.TopicCard? topic,
    required List<_ix72jbte.TopicCard> proposals,
    required List<int> line,
    int? offerTo,
    _i0nsa51h.Turn? turn,
    required int pourCount,
    required int pourNeed,
    int? myPour,
    required List<_ic7l2zly.NoteItem> myNotes,
    required List<_ijitp6s4.ChitView> chits,
    List<int>? myKeeps,
    required int keptCount,
    _isaxhi7j.PlanShape? shape,
    List<_isaxhi7j.PlanShape>? tied,
    bool? byLot,
    required Map<String, int> shapeVotes,
    _isaxhi7j.PlanShape? myShape,
    int? planId,
    required List<_is1x1ljm.PlanPiece> pieces,
    required List<_i0moiy08.Hold> holds,
    required int sealCount,
    required int sealNeed,
    bool? mySeal,
    required bool notYetUsed,
    String? notYetReason,
    required bool agreedByAll,
    _iau63l5f.Verdict? verdict,
    required bool owlAsleep,
    int? ownWarmth,
    required List<_itwnp3r6.PointsView> points,
    int? savedPlanId,
    String? notice,
    required bool canSkip,
    _imp9ie0f.Debate? debate,
    bool? debatePoured,
    _i209fny4.Fix? fix,
    required Map<String, int> cracks,
    required List<int> myCracks,
    _i5psaetr.Hat? myHat,
    int? hallId,
    String? look,
    String? cup,
    required List<_icpogrho.GuestView> guests,
    required List<_im2t4ljx.SentChit> sent,
    bool? guest,
  }) = _TableViewImpl;

  factory TableView.fromJson(Map<String, dynamic> jsonSerialization) {
    return TableView(
      sittingId: jsonSerialization['sittingId'] as int,
      code: jsonSerialization['code'] as String,
      seq: jsonSerialization['seq'] as int,
      round: jsonSerialization['round'] as int,
      rules: _i3xxop22.Protocol().deserialize<_icf1w22n.Rules>(
        jsonSerialization['rules'],
      ),
      meId: jsonSerialization['meId'] as int?,
      hostId: jsonSerialization['hostId'] as int,
      seats: _i3xxop22.Protocol().deserialize<List<_i0nmdhhy.SeatView>>(
        jsonSerialization['seats'],
      ),
      phase: _i5289tap.Phase.fromJson((jsonSerialization['phase'] as String)),
      step: _imigrc6b.TalkStep.fromJson((jsonSerialization['step'] as String)),
      startedMs: jsonSerialization['startedMs'] as int,
      endsMs: jsonSerialization['endsMs'] as int?,
      paused: _isc.BoolJsonExtension.fromJson(jsonSerialization['paused']),
      waiting: jsonSerialization['waiting'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['waiting']),
      moreCount: jsonSerialization['moreCount'] as int?,
      enoughCount: jsonSerialization['enoughCount'] as int?,
      myMore: jsonSerialization['myMore'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['myMore']),
      stepStartedMs: jsonSerialization['stepStartedMs'] as int?,
      stepEndsMs: jsonSerialization['stepEndsMs'] as int?,
      topic: jsonSerialization['topic'] == null
          ? null
          : _i3xxop22.Protocol().deserialize<_ix72jbte.TopicCard>(
              jsonSerialization['topic'],
            ),
      proposals: _i3xxop22.Protocol().deserialize<List<_ix72jbte.TopicCard>>(
        jsonSerialization['proposals'],
      ),
      line: _i3xxop22.Protocol().deserialize<List<int>>(
        jsonSerialization['line'],
      ),
      offerTo: jsonSerialization['offerTo'] as int?,
      turn: jsonSerialization['turn'] == null
          ? null
          : _i3xxop22.Protocol().deserialize<_i0nsa51h.Turn>(
              jsonSerialization['turn'],
            ),
      pourCount: jsonSerialization['pourCount'] as int,
      pourNeed: jsonSerialization['pourNeed'] as int,
      myPour: jsonSerialization['myPour'] as int?,
      myNotes: _i3xxop22.Protocol().deserialize<List<_ic7l2zly.NoteItem>>(
        jsonSerialization['myNotes'],
      ),
      chits: _i3xxop22.Protocol().deserialize<List<_ijitp6s4.ChitView>>(
        jsonSerialization['chits'],
      ),
      myKeeps: jsonSerialization['myKeeps'] == null
          ? null
          : _i3xxop22.Protocol().deserialize<List<int>>(
              jsonSerialization['myKeeps'],
            ),
      keptCount: jsonSerialization['keptCount'] as int,
      shape: jsonSerialization['shape'] == null
          ? null
          : _isaxhi7j.PlanShape.fromJson(
              (jsonSerialization['shape'] as String),
            ),
      tied: jsonSerialization['tied'] == null
          ? null
          : _i3xxop22.Protocol().deserialize<List<_isaxhi7j.PlanShape>>(
              jsonSerialization['tied'],
            ),
      byLot: jsonSerialization['byLot'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['byLot']),
      shapeVotes: _i3xxop22.Protocol().deserialize<Map<String, int>>(
        jsonSerialization['shapeVotes'],
      ),
      myShape: jsonSerialization['myShape'] == null
          ? null
          : _isaxhi7j.PlanShape.fromJson(
              (jsonSerialization['myShape'] as String),
            ),
      planId: jsonSerialization['planId'] as int?,
      pieces: _i3xxop22.Protocol().deserialize<List<_is1x1ljm.PlanPiece>>(
        jsonSerialization['pieces'],
      ),
      holds: _i3xxop22.Protocol().deserialize<List<_i0moiy08.Hold>>(
        jsonSerialization['holds'],
      ),
      sealCount: jsonSerialization['sealCount'] as int,
      sealNeed: jsonSerialization['sealNeed'] as int,
      mySeal: jsonSerialization['mySeal'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['mySeal']),
      notYetUsed: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['notYetUsed'],
      ),
      notYetReason: jsonSerialization['notYetReason'] as String?,
      agreedByAll: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['agreedByAll'],
      ),
      verdict: jsonSerialization['verdict'] == null
          ? null
          : _i3xxop22.Protocol().deserialize<_iau63l5f.Verdict>(
              jsonSerialization['verdict'],
            ),
      owlAsleep: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['owlAsleep'],
      ),
      ownWarmth: jsonSerialization['ownWarmth'] as int?,
      points: _i3xxop22.Protocol().deserialize<List<_itwnp3r6.PointsView>>(
        jsonSerialization['points'],
      ),
      savedPlanId: jsonSerialization['savedPlanId'] as int?,
      notice: jsonSerialization['notice'] as String?,
      canSkip: _isc.BoolJsonExtension.fromJson(jsonSerialization['canSkip']),
      debate: jsonSerialization['debate'] == null
          ? null
          : _i3xxop22.Protocol().deserialize<_imp9ie0f.Debate>(
              jsonSerialization['debate'],
            ),
      debatePoured: jsonSerialization['debatePoured'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['debatePoured']),
      fix: jsonSerialization['fix'] == null
          ? null
          : _i3xxop22.Protocol().deserialize<_i209fny4.Fix>(
              jsonSerialization['fix'],
            ),
      cracks: _i3xxop22.Protocol().deserialize<Map<String, int>>(
        jsonSerialization['cracks'],
      ),
      myCracks: _i3xxop22.Protocol().deserialize<List<int>>(
        jsonSerialization['myCracks'],
      ),
      myHat: jsonSerialization['myHat'] == null
          ? null
          : _i3xxop22.Protocol().deserialize<_i5psaetr.Hat>(
              jsonSerialization['myHat'],
            ),
      hallId: jsonSerialization['hallId'] as int?,
      look: jsonSerialization['look'] as String?,
      cup: jsonSerialization['cup'] as String?,
      guests: _i3xxop22.Protocol().deserialize<List<_icpogrho.GuestView>>(
        jsonSerialization['guests'],
      ),
      sent: _i3xxop22.Protocol().deserialize<List<_im2t4ljx.SentChit>>(
        jsonSerialization['sent'],
      ),
      guest: jsonSerialization['guest'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['guest']),
    );
  }

  /// What one person, or the big screen, may see.
  int sittingId;

  String code;

  int seq;

  int round;

  _icf1w22n.Rules rules;

  int? meId;

  int hostId;

  List<_i0nmdhhy.SeatView> seats;

  _i5289tap.Phase phase;

  _imigrc6b.TalkStep step;

  int startedMs;

  int? endsMs;

  bool paused;

  bool waiting;

  int moreCount;

  int enoughCount;

  bool? myMore;

  int? stepStartedMs;

  int? stepEndsMs;

  _ix72jbte.TopicCard? topic;

  List<_ix72jbte.TopicCard> proposals;

  List<int> line;

  int? offerTo;

  _i0nsa51h.Turn? turn;

  int pourCount;

  int pourNeed;

  int? myPour;

  List<_ic7l2zly.NoteItem> myNotes;

  List<_ijitp6s4.ChitView> chits;

  List<int>? myKeeps;

  int keptCount;

  _isaxhi7j.PlanShape? shape;

  List<_isaxhi7j.PlanShape>? tied;

  bool byLot;

  Map<String, int> shapeVotes;

  _isaxhi7j.PlanShape? myShape;

  int? planId;

  List<_is1x1ljm.PlanPiece> pieces;

  List<_i0moiy08.Hold> holds;

  int sealCount;

  int sealNeed;

  bool? mySeal;

  bool notYetUsed;

  String? notYetReason;

  bool agreedByAll;

  _iau63l5f.Verdict? verdict;

  bool owlAsleep;

  int? ownWarmth;

  List<_itwnp3r6.PointsView> points;

  int? savedPlanId;

  String? notice;

  bool canSkip;

  _imp9ie0f.Debate? debate;

  bool debatePoured;

  _i209fny4.Fix? fix;

  Map<String, int> cracks;

  List<int> myCracks;

  _i5psaetr.Hat? myHat;

  int? hallId;

  String? look;

  String? cup;

  List<_icpogrho.GuestView> guests;

  List<_im2t4ljx.SentChit> sent;

  bool guest;

  /// Returns a shallow copy of this [TableView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TableView copyWith({
    int? sittingId,
    String? code,
    int? seq,
    int? round,
    _icf1w22n.Rules? rules,
    int? meId,
    int? hostId,
    List<_i0nmdhhy.SeatView>? seats,
    _i5289tap.Phase? phase,
    _imigrc6b.TalkStep? step,
    int? startedMs,
    int? endsMs,
    bool? paused,
    bool? waiting,
    int? moreCount,
    int? enoughCount,
    bool? myMore,
    int? stepStartedMs,
    int? stepEndsMs,
    _ix72jbte.TopicCard? topic = const _UndefinedTableView$topic(),
    List<_ix72jbte.TopicCard>? proposals,
    List<int>? line,
    int? offerTo,
    _i0nsa51h.Turn? turn = const _UndefinedTableView$turn(),
    int? pourCount,
    int? pourNeed,
    int? myPour,
    List<_ic7l2zly.NoteItem>? myNotes,
    List<_ijitp6s4.ChitView>? chits,
    List<int>? myKeeps = const _isc.$UndefinedList<int>(),
    int? keptCount,
    _isaxhi7j.PlanShape? shape,
    List<_isaxhi7j.PlanShape>? tied =
        const _isc.$UndefinedList<_isaxhi7j.PlanShape>(),
    bool? byLot,
    Map<String, int>? shapeVotes,
    _isaxhi7j.PlanShape? myShape,
    int? planId,
    List<_is1x1ljm.PlanPiece>? pieces,
    List<_i0moiy08.Hold>? holds,
    int? sealCount,
    int? sealNeed,
    bool? mySeal,
    bool? notYetUsed,
    String? notYetReason,
    bool? agreedByAll,
    _iau63l5f.Verdict? verdict = const _UndefinedTableView$verdict(),
    bool? owlAsleep,
    int? ownWarmth,
    List<_itwnp3r6.PointsView>? points,
    int? savedPlanId,
    String? notice,
    bool? canSkip,
    _imp9ie0f.Debate? debate = const _UndefinedTableView$debate(),
    bool? debatePoured,
    _i209fny4.Fix? fix = const _UndefinedTableView$fix(),
    Map<String, int>? cracks,
    List<int>? myCracks,
    _i5psaetr.Hat? myHat = const _UndefinedTableView$myHat(),
    int? hallId,
    String? look,
    String? cup,
    List<_icpogrho.GuestView>? guests,
    List<_im2t4ljx.SentChit>? sent,
    bool? guest,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TableView',
      'sittingId': sittingId,
      'code': code,
      'seq': seq,
      'round': round,
      'rules': rules.toJson(),
      if (meId != null) 'meId': meId,
      'hostId': hostId,
      'seats': seats.toJson(valueToJson: (v) => v.toJson()),
      'phase': phase.toJson(),
      'step': step.toJson(),
      'startedMs': startedMs,
      if (endsMs != null) 'endsMs': endsMs,
      'paused': paused,
      'waiting': waiting,
      'moreCount': moreCount,
      'enoughCount': enoughCount,
      if (myMore != null) 'myMore': myMore,
      if (stepStartedMs != null) 'stepStartedMs': stepStartedMs,
      if (stepEndsMs != null) 'stepEndsMs': stepEndsMs,
      if (topic != null) 'topic': topic?.toJson(),
      'proposals': proposals.toJson(valueToJson: (v) => v.toJson()),
      'line': line.toJson(),
      if (offerTo != null) 'offerTo': offerTo,
      if (turn != null) 'turn': turn?.toJson(),
      'pourCount': pourCount,
      'pourNeed': pourNeed,
      if (myPour != null) 'myPour': myPour,
      'myNotes': myNotes.toJson(valueToJson: (v) => v.toJson()),
      'chits': chits.toJson(valueToJson: (v) => v.toJson()),
      if (myKeeps != null) 'myKeeps': myKeeps?.toJson(),
      'keptCount': keptCount,
      if (shape != null) 'shape': shape?.toJson(),
      if (tied != null) 'tied': tied?.toJson(valueToJson: (v) => v.toJson()),
      'byLot': byLot,
      'shapeVotes': shapeVotes.toJson(),
      if (myShape != null) 'myShape': myShape?.toJson(),
      if (planId != null) 'planId': planId,
      'pieces': pieces.toJson(valueToJson: (v) => v.toJson()),
      'holds': holds.toJson(valueToJson: (v) => v.toJson()),
      'sealCount': sealCount,
      'sealNeed': sealNeed,
      if (mySeal != null) 'mySeal': mySeal,
      'notYetUsed': notYetUsed,
      if (notYetReason != null) 'notYetReason': notYetReason,
      'agreedByAll': agreedByAll,
      if (verdict != null) 'verdict': verdict?.toJson(),
      'owlAsleep': owlAsleep,
      if (ownWarmth != null) 'ownWarmth': ownWarmth,
      'points': points.toJson(valueToJson: (v) => v.toJson()),
      if (savedPlanId != null) 'savedPlanId': savedPlanId,
      if (notice != null) 'notice': notice,
      'canSkip': canSkip,
      if (debate != null) 'debate': debate?.toJson(),
      'debatePoured': debatePoured,
      if (fix != null) 'fix': fix?.toJson(),
      'cracks': cracks.toJson(),
      'myCracks': myCracks.toJson(),
      if (myHat != null) 'myHat': myHat?.toJson(),
      if (hallId != null) 'hallId': hallId,
      if (look != null) 'look': look,
      if (cup != null) 'cup': cup,
      'guests': guests.toJson(valueToJson: (v) => v.toJson()),
      'sent': sent.toJson(valueToJson: (v) => v.toJson()),
      'guest': guest,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TableView',
      'sittingId': sittingId,
      'code': code,
      'seq': seq,
      'round': round,
      'rules': rules.toJsonForProtocol(),
      if (meId != null) 'meId': meId,
      'hostId': hostId,
      'seats': seats.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'phase': phase.toJson(),
      'step': step.toJson(),
      'startedMs': startedMs,
      if (endsMs != null) 'endsMs': endsMs,
      'paused': paused,
      'waiting': waiting,
      'moreCount': moreCount,
      'enoughCount': enoughCount,
      if (myMore != null) 'myMore': myMore,
      if (stepStartedMs != null) 'stepStartedMs': stepStartedMs,
      if (stepEndsMs != null) 'stepEndsMs': stepEndsMs,
      if (topic != null) 'topic': topic?.toJsonForProtocol(),
      'proposals': proposals.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'line': line.toJson(),
      if (offerTo != null) 'offerTo': offerTo,
      if (turn != null) 'turn': turn?.toJsonForProtocol(),
      'pourCount': pourCount,
      'pourNeed': pourNeed,
      if (myPour != null) 'myPour': myPour,
      'myNotes': myNotes.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'chits': chits.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      if (myKeeps != null) 'myKeeps': myKeeps?.toJson(),
      'keptCount': keptCount,
      if (shape != null) 'shape': shape?.toJson(),
      if (tied != null) 'tied': tied?.toJson(valueToJson: (v) => v.toJson()),
      'byLot': byLot,
      'shapeVotes': shapeVotes.toJson(),
      if (myShape != null) 'myShape': myShape?.toJson(),
      if (planId != null) 'planId': planId,
      'pieces': pieces.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'holds': holds.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'sealCount': sealCount,
      'sealNeed': sealNeed,
      if (mySeal != null) 'mySeal': mySeal,
      'notYetUsed': notYetUsed,
      if (notYetReason != null) 'notYetReason': notYetReason,
      'agreedByAll': agreedByAll,
      if (verdict != null) 'verdict': verdict?.toJsonForProtocol(),
      'owlAsleep': owlAsleep,
      if (ownWarmth != null) 'ownWarmth': ownWarmth,
      'points': points.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      if (savedPlanId != null) 'savedPlanId': savedPlanId,
      if (notice != null) 'notice': notice,
      'canSkip': canSkip,
      if (debate != null) 'debate': debate?.toJsonForProtocol(),
      'debatePoured': debatePoured,
      if (fix != null) 'fix': fix?.toJsonForProtocol(),
      'cracks': cracks.toJson(),
      'myCracks': myCracks.toJson(),
      if (myHat != null) 'myHat': myHat?.toJsonForProtocol(),
      if (hallId != null) 'hallId': hallId,
      if (look != null) 'look': look,
      if (cup != null) 'cup': cup,
      'guests': guests.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'sent': sent.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'guest': guest,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedTableView$topic extends _isc.UndefinedSentinel
    implements _ix72jbte.TopicCard {
  const _UndefinedTableView$topic();
}

class _UndefinedTableView$turn extends _isc.UndefinedSentinel
    implements _i0nsa51h.Turn {
  const _UndefinedTableView$turn();
}

class _UndefinedTableView$verdict extends _isc.UndefinedSentinel
    implements _iau63l5f.Verdict {
  const _UndefinedTableView$verdict();
}

class _UndefinedTableView$debate extends _isc.UndefinedSentinel
    implements _imp9ie0f.Debate {
  const _UndefinedTableView$debate();
}

class _UndefinedTableView$fix extends _isc.UndefinedSentinel
    implements _i209fny4.Fix {
  const _UndefinedTableView$fix();
}

class _UndefinedTableView$myHat extends _isc.UndefinedSentinel
    implements _i5psaetr.Hat {
  const _UndefinedTableView$myHat();
}

class _TableViewImpl extends TableView {
  _TableViewImpl({
    required int sittingId,
    required String code,
    required int seq,
    required int round,
    required _icf1w22n.Rules rules,
    int? meId,
    required int hostId,
    required List<_i0nmdhhy.SeatView> seats,
    required _i5289tap.Phase phase,
    required _imigrc6b.TalkStep step,
    required int startedMs,
    int? endsMs,
    required bool paused,
    bool? waiting,
    int? moreCount,
    int? enoughCount,
    bool? myMore,
    int? stepStartedMs,
    int? stepEndsMs,
    _ix72jbte.TopicCard? topic,
    required List<_ix72jbte.TopicCard> proposals,
    required List<int> line,
    int? offerTo,
    _i0nsa51h.Turn? turn,
    required int pourCount,
    required int pourNeed,
    int? myPour,
    required List<_ic7l2zly.NoteItem> myNotes,
    required List<_ijitp6s4.ChitView> chits,
    List<int>? myKeeps,
    required int keptCount,
    _isaxhi7j.PlanShape? shape,
    List<_isaxhi7j.PlanShape>? tied,
    bool? byLot,
    required Map<String, int> shapeVotes,
    _isaxhi7j.PlanShape? myShape,
    int? planId,
    required List<_is1x1ljm.PlanPiece> pieces,
    required List<_i0moiy08.Hold> holds,
    required int sealCount,
    required int sealNeed,
    bool? mySeal,
    required bool notYetUsed,
    String? notYetReason,
    required bool agreedByAll,
    _iau63l5f.Verdict? verdict,
    required bool owlAsleep,
    int? ownWarmth,
    required List<_itwnp3r6.PointsView> points,
    int? savedPlanId,
    String? notice,
    required bool canSkip,
    _imp9ie0f.Debate? debate,
    bool? debatePoured,
    _i209fny4.Fix? fix,
    required Map<String, int> cracks,
    required List<int> myCracks,
    _i5psaetr.Hat? myHat,
    int? hallId,
    String? look,
    String? cup,
    required List<_icpogrho.GuestView> guests,
    required List<_im2t4ljx.SentChit> sent,
    bool? guest,
  }) : super._(
         sittingId: sittingId,
         code: code,
         seq: seq,
         round: round,
         rules: rules,
         meId: meId,
         hostId: hostId,
         seats: seats,
         phase: phase,
         step: step,
         startedMs: startedMs,
         endsMs: endsMs,
         paused: paused,
         waiting: waiting,
         moreCount: moreCount,
         enoughCount: enoughCount,
         myMore: myMore,
         stepStartedMs: stepStartedMs,
         stepEndsMs: stepEndsMs,
         topic: topic,
         proposals: proposals,
         line: line,
         offerTo: offerTo,
         turn: turn,
         pourCount: pourCount,
         pourNeed: pourNeed,
         myPour: myPour,
         myNotes: myNotes,
         chits: chits,
         myKeeps: myKeeps,
         keptCount: keptCount,
         shape: shape,
         tied: tied,
         byLot: byLot,
         shapeVotes: shapeVotes,
         myShape: myShape,
         planId: planId,
         pieces: pieces,
         holds: holds,
         sealCount: sealCount,
         sealNeed: sealNeed,
         mySeal: mySeal,
         notYetUsed: notYetUsed,
         notYetReason: notYetReason,
         agreedByAll: agreedByAll,
         verdict: verdict,
         owlAsleep: owlAsleep,
         ownWarmth: ownWarmth,
         points: points,
         savedPlanId: savedPlanId,
         notice: notice,
         canSkip: canSkip,
         debate: debate,
         debatePoured: debatePoured,
         fix: fix,
         cracks: cracks,
         myCracks: myCracks,
         myHat: myHat,
         hallId: hallId,
         look: look,
         cup: cup,
         guests: guests,
         sent: sent,
         guest: guest,
       );

  /// Returns a shallow copy of this [TableView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TableView copyWith({
    int? sittingId,
    String? code,
    int? seq,
    int? round,
    _icf1w22n.Rules? rules,
    Object? meId = _Undefined,
    int? hostId,
    List<_i0nmdhhy.SeatView>? seats,
    _i5289tap.Phase? phase,
    _imigrc6b.TalkStep? step,
    int? startedMs,
    Object? endsMs = _Undefined,
    bool? paused,
    bool? waiting,
    int? moreCount,
    int? enoughCount,
    Object? myMore = _Undefined,
    Object? stepStartedMs = _Undefined,
    Object? stepEndsMs = _Undefined,
    _ix72jbte.TopicCard? topic = const _UndefinedTableView$topic(),
    List<_ix72jbte.TopicCard>? proposals,
    List<int>? line,
    Object? offerTo = _Undefined,
    _i0nsa51h.Turn? turn = const _UndefinedTableView$turn(),
    int? pourCount,
    int? pourNeed,
    Object? myPour = _Undefined,
    List<_ic7l2zly.NoteItem>? myNotes,
    List<_ijitp6s4.ChitView>? chits,
    List<int>? myKeeps = const _isc.$UndefinedList<int>(),
    int? keptCount,
    Object? shape = _Undefined,
    List<_isaxhi7j.PlanShape>? tied =
        const _isc.$UndefinedList<_isaxhi7j.PlanShape>(),
    bool? byLot,
    Map<String, int>? shapeVotes,
    Object? myShape = _Undefined,
    Object? planId = _Undefined,
    List<_is1x1ljm.PlanPiece>? pieces,
    List<_i0moiy08.Hold>? holds,
    int? sealCount,
    int? sealNeed,
    Object? mySeal = _Undefined,
    bool? notYetUsed,
    Object? notYetReason = _Undefined,
    bool? agreedByAll,
    _iau63l5f.Verdict? verdict = const _UndefinedTableView$verdict(),
    bool? owlAsleep,
    Object? ownWarmth = _Undefined,
    List<_itwnp3r6.PointsView>? points,
    Object? savedPlanId = _Undefined,
    Object? notice = _Undefined,
    bool? canSkip,
    _imp9ie0f.Debate? debate = const _UndefinedTableView$debate(),
    bool? debatePoured,
    _i209fny4.Fix? fix = const _UndefinedTableView$fix(),
    Map<String, int>? cracks,
    List<int>? myCracks,
    _i5psaetr.Hat? myHat = const _UndefinedTableView$myHat(),
    Object? hallId = _Undefined,
    Object? look = _Undefined,
    Object? cup = _Undefined,
    List<_icpogrho.GuestView>? guests,
    List<_im2t4ljx.SentChit>? sent,
    bool? guest,
  }) {
    return TableView(
      sittingId: sittingId ?? this.sittingId,
      code: code ?? this.code,
      seq: seq ?? this.seq,
      round: round ?? this.round,
      rules: rules ?? this.rules.copyWith(),
      meId: meId is int? ? meId : this.meId,
      hostId: hostId ?? this.hostId,
      seats: seats ?? this.seats.map((e0) => e0.copyWith()).toList(),
      phase: phase ?? this.phase,
      step: step ?? this.step,
      startedMs: startedMs ?? this.startedMs,
      endsMs: endsMs is int? ? endsMs : this.endsMs,
      paused: paused ?? this.paused,
      waiting: waiting ?? this.waiting,
      moreCount: moreCount ?? this.moreCount,
      enoughCount: enoughCount ?? this.enoughCount,
      myMore: myMore is bool? ? myMore : this.myMore,
      stepStartedMs: stepStartedMs is int? ? stepStartedMs : this.stepStartedMs,
      stepEndsMs: stepEndsMs is int? ? stepEndsMs : this.stepEndsMs,
      topic: topic is _isc.UndefinedSentinel ? this.topic?.copyWith() : topic,
      proposals:
          proposals ?? this.proposals.map((e0) => e0.copyWith()).toList(),
      line: line ?? this.line.map((e0) => e0).toList(),
      offerTo: offerTo is int? ? offerTo : this.offerTo,
      turn: turn is _isc.UndefinedSentinel ? this.turn?.copyWith() : turn,
      pourCount: pourCount ?? this.pourCount,
      pourNeed: pourNeed ?? this.pourNeed,
      myPour: myPour is int? ? myPour : this.myPour,
      myNotes: myNotes ?? this.myNotes.map((e0) => e0.copyWith()).toList(),
      chits: chits ?? this.chits.map((e0) => e0.copyWith()).toList(),
      myKeeps: myKeeps is _isc.UndefinedSentinel
          ? this.myKeeps?.map((e0) => e0).toList()
          : myKeeps,
      keptCount: keptCount ?? this.keptCount,
      shape: shape is _isaxhi7j.PlanShape? ? shape : this.shape,
      tied: tied is _isc.UndefinedSentinel
          ? this.tied?.map((e0) => e0).toList()
          : tied,
      byLot: byLot ?? this.byLot,
      shapeVotes:
          shapeVotes ??
          this.shapeVotes.map(
            (
              key0,
              value0,
            ) => MapEntry(
              key0,
              value0,
            ),
          ),
      myShape: myShape is _isaxhi7j.PlanShape? ? myShape : this.myShape,
      planId: planId is int? ? planId : this.planId,
      pieces: pieces ?? this.pieces.map((e0) => e0.copyWith()).toList(),
      holds: holds ?? this.holds.map((e0) => e0.copyWith()).toList(),
      sealCount: sealCount ?? this.sealCount,
      sealNeed: sealNeed ?? this.sealNeed,
      mySeal: mySeal is bool? ? mySeal : this.mySeal,
      notYetUsed: notYetUsed ?? this.notYetUsed,
      notYetReason: notYetReason is String? ? notYetReason : this.notYetReason,
      agreedByAll: agreedByAll ?? this.agreedByAll,
      verdict: verdict is _isc.UndefinedSentinel
          ? this.verdict?.copyWith()
          : verdict,
      owlAsleep: owlAsleep ?? this.owlAsleep,
      ownWarmth: ownWarmth is int? ? ownWarmth : this.ownWarmth,
      points: points ?? this.points.map((e0) => e0.copyWith()).toList(),
      savedPlanId: savedPlanId is int? ? savedPlanId : this.savedPlanId,
      notice: notice is String? ? notice : this.notice,
      canSkip: canSkip ?? this.canSkip,
      debate: debate is _isc.UndefinedSentinel
          ? this.debate?.copyWith()
          : debate,
      debatePoured: debatePoured ?? this.debatePoured,
      fix: fix is _isc.UndefinedSentinel ? this.fix?.copyWith() : fix,
      cracks:
          cracks ??
          this.cracks.map(
            (
              key0,
              value0,
            ) => MapEntry(
              key0,
              value0,
            ),
          ),
      myCracks: myCracks ?? this.myCracks.map((e0) => e0).toList(),
      myHat: myHat is _isc.UndefinedSentinel ? this.myHat?.copyWith() : myHat,
      hallId: hallId is int? ? hallId : this.hallId,
      look: look is String? ? look : this.look,
      cup: cup is String? ? cup : this.cup,
      guests: guests ?? this.guests.map((e0) => e0.copyWith()).toList(),
      sent: sent ?? this.sent.map((e0) => e0.copyWith()).toList(),
      guest: guest ?? this.guest,
    );
  }
}
