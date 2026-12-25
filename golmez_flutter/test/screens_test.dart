// Draws every screen at three sizes with the real fonts. A layout that does not
// fit throws. Set GOLMEZ_SHOTS to a folder to also save the pictures.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:golmez/kit/kit.dart';
import 'package:golmez/screens/account.dart';
import 'package:golmez/screens/arrive.dart';
import 'package:golmez/screens/card.dart';
import 'package:golmez/screens/circle.dart';
import 'package:golmez/screens/home.dart';
import 'package:golmez/screens/hall.dart';
import 'package:golmez/screens/judge.dart';
import 'package:golmez/screens/kinds.dart';
import 'package:golmez/screens/landing.dart';
import 'package:golmez/screens/learn.dart';
import 'package:golmez/screens/make.dart';
import 'package:golmez/screens/new_table.dart';
import 'package:golmez/screens/plans.dart';
import 'package:golmez/screens/problems.dart';
import 'package:golmez/screens/settings.dart';
import 'package:golmez/screens/stars.dart';
import 'package:golmez/screens/stage.dart';
import 'package:golmez/screens/keepers.dart';
import 'package:golmez/screens/open.dart';
import 'package:golmez/screens/scan.dart';
import 'package:golmez/screens/shop.dart';
import 'package:golmez/screens/table_page.dart';
import 'package:golmez/screens/talk.dart';
import 'package:golmez/screens/topics.dart';
import 'package:golmez/screens/you.dart';
import 'package:golmez/table/link.dart';
import 'package:golmez_client/golmez_client.dart';
// ignore: depend_on_referenced_packages
import 'package:share_plus_platform_interface/share_plus_platform_interface.dart';

final now = DateTime.now().millisecondsSinceEpoch;
const names = ['Riya', 'Kabir', 'Zoya', 'Meera', 'Gurpreet'];
const people = [2, 3, 5, 7, 4];
final cat = TopicCard(
  id: 1,
  text: 'How do we get our cat back from a monkey who adopted it?',
  size: TopicSize.silly,
  affected: ['Us', 'The cat', 'The monkey'],
  done: 'The cat is safe, and nobody gets bitten.',
);
final chits = [
  ChitView(
    id: 1,
    authorId: 1,
    kind: ChitKind.idea,
    text: 'Trade bananas for one hour with the cat',
    warmth: 63,
    pours: 4,
    words: 'give him two bananas, he gives us the cat for one hour',
  ),
  ChitView(
    id: 2,
    authorId: 5,
    kind: ChitKind.idea,
    text: 'Make it two hours each week',
    warmth: 71,
    buildOnId: 1,
    pours: 4,
  ),
  ChitView(
    id: 3,
    authorId: 3,
    kind: ChitKind.problem,
    text:
        'If we just take the cat the monkey follows it all the way home again',
    warmth: 59,
    pours: 4,
  ),
  ChitView(
    id: 4,
    byTota: true,
    kind: ChitKind.variable,
    text: 'Who fed the cat before?',
    warmth: 58,
    pours: 5,
  ),
];
final pieces = [
  PlanPiece(id: 1, kind: PieceKind.title, text: 'The Monkey Treaty'),
  PlanPiece(
    id: 2,
    kind: PieceKind.start,
    text: 'The monkey has our cat',
    x: 50,
    y: 2,
  ),
  PlanPiece(
    id: 3,
    kind: PieceKind.question,
    text: 'Is the cat happy there?',
    x: 50,
    y: 24,
  ),
  PlanPiece(
    id: 4,
    kind: PieceKind.step,
    text: 'Visit every evening',
    x: 5,
    y: 50,
  ),
  PlanPiece(
    id: 5,
    kind: PieceKind.step,
    text: 'Bananas for one hour',
    x: 95,
    y: 50,
    chitId: 1,
  ),
  PlanPiece(id: 6, kind: PieceKind.end, text: 'Shared cat', x: 50, y: 92),
  for (final (i, (a, b, l)) in const [
    (2, 3, null),
    (3, 4, 'yes'),
    (3, 5, 'no'),
    (4, 6, null),
    (5, 6, null),
  ].indexed)
    PlanPiece(id: 10 + i, kind: PieceKind.arrow, fromId: a, toId: b, label: l),
];
final verdict = Verdict(
  works: 80,
  complete: 75,
  fair: 90,
  effort: 85,
  fresh: 95,
  risks: 60,
  score: 83,
  stars: 2,
  best: Remark(box: 4, why: 'Both sides gain something, so it can last.'),
  weakest: Remark(box: 3, why: 'Who goes when it rains? Name a person.'),
  missingPeople: ['The neighbours'],
  question:
      'If the monkey returned the cat tomorrow, would you miss the monkey?',
  line: 'I came for a cat and found a treaty.',
  readings: 2,
  millis: 3000,
);

TableView view(
  Phase phase, {
  int me = 1,
  int n = 5,
  TalkStep step = TalkStep.open,
  Turn? turn,
  bool ready = false,
  List<int> line = const [],
  bool press = false,
  int? pour,
  bool? seal,
  Verdict? v,
  TopicCard? topic,
  PlanShape shape = PlanShape.flowchart,
  List<PlanPiece>? plan,
  double left = 0.7,
  TableKind kind = TableKind.round,
  Debate? debate,
  bool poured = false,
  Fix? fix,
  Hat? hat,
  List<GuestView> guests = const [],
  List<SentChit> sent = const [],
  bool open = false,
  bool hosted = false,
  Map<String, int> votes = const {'flowchart': 3, 'poster': 1},
  List<PlanShape>? tied,
  bool waiting = false,
  String? notice,
}) => TableView(
  sittingId: 1,
  code: '4827',
  seq: 1,
  round: 1,
  rules: Rules(tota: true, kind: kind, open: open, hosted: hosted),
  debate: debate,
  debatePoured: poured,
  fix: fix,
  cracks: fix == null ? {} : {'2': 3, '3': 1},
  myCracks: fix == null ? [] : [2],
  myHat: hat,
  meId: me == 0 ? null : me,
  hostId: 1,
  seats: [
    for (var i = 0; i < n; i++)
      SeatView(
        playerId: i + 1,
        nickname: names[i % 5],
        person: people[i % 5],
        host: i == 0,
        online: i != 3,
        turns: i,
        notes: i + 1,
        ready: ready,
        sealed: i < 3,
        topicVote: 1,
      ),
  ],
  phase: phase,
  step: step,
  startedMs: now - ((1 - left) * 40000).round(),
  endsMs: now + (left * 40000).round(),
  paused: false,
  stepStartedMs: now - 8000,
  stepEndsMs: now + (left * 20000).round(),
  topic: topic ?? cat,
  proposals: [
    cat,
    cat.copyWith(id: 2, text: 'Should kids have phones at dinner?'),
  ],
  line: line,
  asked: [for (final _ in line) 2],
  mayPress: press,
  turn: turn,
  pourCount: 3,
  pourNeed: 4,
  myPour: pour,
  guests: guests,
  sent: sent,
  guest: guests.any((g) => g.playerId == me),
  myNotes: [
    NoteItem(id: 1, kind: ChitKind.idea, text: 'Trade bananas for cat time'),
    NoteItem(id: 2, kind: ChitKind.problem, text: 'The cat likes it there'),
  ],
  chits: phase.index < Phase.talk.index ? [] : chits,
  shape: shape,
  shapeVotes: votes,
  tied: tied,
  waiting: waiting,
  moreCount: 2,
  enoughCount: 2,
  notice: notice,
  myShape: PlanShape.flowchart,
  planId: 1,
  pieces: plan ?? pieces,
  holds: [Hold(pieceId: 5, playerId: 2, untilMs: now + 5000)],
  sealCount: 3,
  sealNeed: 4,
  mySeal: seal,
  notYetUsed: false,
  agreedByAll: false,
  verdict: v,
  owlAsleep: false,
  ownWarmth: v == null ? 69 : null,
  points: [
    PointsView(
      playerId: 5,
      total: 34,
      chits: 22,
      chitWarmths: [71],
      inPlan: 10,
      builds: 2,
      poured: 0,
      title: 'Builder',
      voice: true,
    ),
    PointsView(
      playerId: 1,
      total: 31,
      chits: 17,
      chitWarmths: [63, 58, 52],
      inPlan: 10,
      builds: 2,
      poured: 2,
      title: 'Trader',
    ),
    PointsView(
      playerId: 3,
      total: 28,
      chits: 26,
      chitWarmths: [59],
      inPlan: 0,
      builds: 0,
      poured: 2,
      title: 'Sharp eye',
    ),
  ],
  canSkip: true,
);

Turn turn(int by, {String? text, int? chit}) => Turn(
  id: 7,
  playerId: by == 0 ? null : by,
  byTota: by == 0,
  startedMs: now,
  text: text,
  chitId: chit,
);

class _Me extends PlayerNotifier {
  @override
  Future<Player?> build() async => Player(
    id: 1,
    authUserId: UuidValue.fromString('00000000-0000-4000-8000-000000000001'),
    nickname: 'Riya',
    person: 2,
    adultDeclaredAt: DateTime(2026),
    stars: 27,
  );
}

class _Newcomer extends _Me {
  @override
  Future<Player?> build() async => (await super.build())!.copyWith(stars: 0);
}

class _Screen extends ScreenLink {
  _Screen(super.token, this.v, this.words);
  final TableView v;
  final String? words;
  @override
  Link build() => Link(view: v, caption: words);
}

class _HallScreen extends ScreenLink {
  _HallScreen(this.v) : super('h');
  final HallView v;
  @override
  Link build() => Link(hall: v);
}

final plan = Plan(
  id: 1,
  sittingId: 1,
  title: 'The Monkey Treaty',
  topic: cat,
  shape: PlanShape.flowchart,
  pieces: pieces,
  chits: chits,
  people: view(Phase.lobby).seats,
  points: view(Phase.result).points,
  asText: '',
  sealed: true,
  agreedByAll: true,
  verdict: verdict,
  score: 83,
  stars: 2,
  createdAt: DateTime(2026, 12),
);
const said =
    'If we just take the cat, the monkey follows it home. So we need a reason for him to agree';

final phones = <String, Widget Function()>{
  '01-splash': () => const Splash(),
  '02-welcome': () => const Welcome(),
  '03-seat': () => const SeatPage(),
  '04-home': () => const HomePage(),
  '05-join': () => const JoinPage(),
  '06-kind': () => const KindPage(),
  '07-pace': () => const PacePage(),
  '08-rules': () => const RulesPage(Pace.quick),
  '09-topics': () => const TopicsPage(1),
  '10-spin': () => const SpinPage(1, TopicSize.silly),
  '11-write': () => const WritePage(1),
  '12-word': () => const WordPage(1),
  '13-stopped': () => StoppedPage(
    TableException(
      code: 'words_blocked',
      message: 'This plans harm to a real, named person.',
      suggestions: [
        'How do we deal with a bully at college?',
        'Why do bullies go unreported?',
      ],
    ),
    1,
    TopicSize.campus,
  ),
  '14-lobby': () => LobbyPage(view(Phase.lobby)),
  '15-lobby8': () => LobbyPage(view(Phase.lobby, n: 8, me: 2)),
  '16-closer': () => CloserPage(view(Phase.lobby), cat),
  '17-tota': () => TotaPage(view(Phase.lobby)),
  '18-pair': () => const PairPage(1),
  '20-think': () => ThinkPage(view(Phase.think)),
  '21-ready': () => ThinkPage(view(Phase.think, ready: true, left: 0.15)),
  '22-listen': () =>
      TalkPage(view(Phase.talk, step: TalkStep.speaking, turn: turn(3)), said),
  '23-line': () => TalkPage(
    view(
      Phase.talk,
      step: TalkStep.speaking,
      turn: turn(3),
      line: [1, 0, 5],
      left: 0.3,
    ),
    said,
  ),
  '24-press': () => TalkPage(
    view(
      Phase.talk,
      step: TalkStep.speaking,
      turn: turn(3),
      line: [5, 1],
      press: true,
    ),
    said,
  ),
  '24-writing': () =>
      TalkPage(view(Phase.talk, step: TalkStep.pouring, turn: turn(1)), said),
  '24-written': () => TalkPage(
    view(
      Phase.talk,
      step: TalkStep.pouring,
      turn: turn(1, text: 'Trade bananas for one hour with the cat'),
    ),
    said,
  ),
  '25-speak': () => TalkPage(
    view(Phase.talk, step: TalkStep.speaking, turn: turn(1)),
    'give him two bananas',
  ),
  '26-five': () => TalkPage(
    view(Phase.talk, step: TalkStep.speaking, turn: turn(1), left: 0.19),
    null,
  ),
  '27-name': () => TalkPage(
    view(
      Phase.talk,
      step: TalkStep.pouring,
      turn: turn(1)..byHand = true,
    ),
    said,
  ),
  '28-pour': () => TalkPage(
    view(
      Phase.talk,
      step: TalkStep.pouring,
      turn: turn(5, text: 'Trade bananas for one hour with the cat'),
      left: 0.4,
    ),
    null,
  ),
  '29-wait': () => TalkPage(
    view(Phase.talk, step: TalkStep.pouring, turn: turn(5), pour: 4, left: 0.2),
    null,
  ),
  '30-answer': () => TalkPage(
    view(Phase.talk, step: TalkStep.answer, turn: turn(5, chit: 2), line: [5]),
    null,
  ),
  '31-build': () => BuildPage(view(Phase.talk), chits.first),
  '32-empty': () => MakePage(view(Phase.make, plan: []), const {}),
  '32-empty-steps': () =>
      MakePage(view(Phase.make, plan: [], shape: PlanShape.steps), const {}),
  '33-shape': () => ShapePage(view(Phase.shape)),
  '33-tie': () => ShapePage(
    view(
      Phase.shape,
      votes: {'poster': 2, 'steps': 2},
      tied: [PlanShape.steps, PlanShape.poster],
    ),
  ),
  '31-floor': () => TalkPage(view(Phase.talk), null),
  '31-bell': () => TalkPage(view(Phase.talk, step: TalkStep.bell), null),
  '33-sign': () {
    final v = view(Phase.make, shape: PlanShape.poster, votes: {'poster': 3});
    return SignPage(v, signFor(v)!);
  },
  '33-sign-tie': () {
    final v = view(Phase.shape, tied: [PlanShape.steps, PlanShape.poster]);
    return SignPage(v, signFor(v)!);
  },
  '33-sign-shape': () => SignPage(
    view(Phase.shape),
    signFor(view(Phase.shape))!,
  ),
  '33-waiting': () => PausedPage(view(Phase.make, n: 4, waiting: true)),
  '33-closed': () => ClosedPage(
    view(
      Phase.closed,
      notice: 'Kabir left, and one person cannot be a round table.',
    ),
  ),
  '34-make': () => MakePage(view(Phase.make), const {}),
  'b1-make-list': () => MakePage(view(Phase.make), const {}, list: true),
  '35-steps': () => MakePage(
    view(
      Phase.make,
      shape: PlanShape.poster,
      plan: [
        pieces.first,
        for (final (i, t) in [
          'One cup',
          'One story',
          'Phones sleep at 8:30',
        ].indexed)
          PlanPiece(id: 20 + i, kind: PieceKind.line, text: t, y: i * 4.5),
      ],
    ),
    const {},
  ),
  '36-draw': () => MakePage(
    view(
      Phase.make,
      shape: PlanShape.invention,
      plan: [
        pieces.first,
        PlanPiece(
          id: 30,
          kind: PieceKind.stroke,
          points: [10, 50, 30, 40, 70, 40, 90, 50],
          pen: 1,
        ),
        PlanPiece(
          id: 31,
          kind: PieceKind.pin,
          text: 'Press twice',
          x: 50,
          y: 30,
        ),
      ],
    ),
    const {},
  ),
  '37-seal': () => SealPage(view(Phase.seal)),
  '38-sealed': () => SealPage(view(Phase.seal, seal: true)),
  '39-reading': () => JudgingPage(view(Phase.judging)),
  '40-own': () => OwnPourPage(view(Phase.ownPour)),
  '41-score': () => ResultPages(view(Phase.result, v: verdict)),
  '42-noscore': () => ResultPages(view(Phase.result)),
  '43-plans': () => PlansTab(NavBar(1, (_) {})),
  '44-plan': () => PlanPage(plan),
  '45-trail': () => TrailPage(plan),
  '46-worked': () => WorkedPage(plan),
  'b2-stars': () => const StarsPage(),
  'b3-zoom': () => ZoomPage('The Monkey Treaty', PlanShape.flowchart, pieces),
  'a0-settings': () => const SettingsPage(),
  'a1-speak': () => const SpeakSettingsPage(),
  'a2-tongue': () => const OwlTonguePage(),
  'a3-easier': () => const EasierPage(),
  'a4-week': () => const WeekPage(),
  'a5-pour-plan': () => PourPlanPage(weekPlans.first),
  'a6-problems': () => const ProblemsPage(),
  'a7-problem': () => ProblemPage(problem(1)),
  'a8-problem-won': () => ProblemPage(problem(2, won: true)),
  'a9-send': () => SendPlanPage(problem(1), plan, entry),
  'b0-decision': () => const DecisionPage(),
  '48-you': () => YouTab(NavBar(3, (_) {})),
  '49-style': () => const ThinkStylePage(),
  '50-voice': () => const VoicePage(),
  '51-privacy': () => const PrivacyPage(),
  '60-kinds': () => const KindPage(),
  '61-broken': () => const BrokenPage(),
  '62-hat': () => ThinkPage(view(Phase.think, hat: hat)),
  '63-hat-talk': () => TalkPage(view(Phase.talk, hat: hat), null),
  '64-fix': () => FixPage(view(Phase.topic, fix: fix)),
  '65-silent': () => TalkPage(view(Phase.talk, kind: TableKind.silent), null),
  '66-sides': () => DebateSidesPage(view(Phase.topic, debate: debate(b: null))),
  '67-sides-plain': () => DebateSidesPage(
    view(
      Phase.topic,
      debate: debate(a: 'For', bs: 'Against'),
    ),
  ),
  '68-debate-mine': () => DebateTalkPage(
    view(
      Phase.talk,
      me: 2,
      step: TalkStep.speaking,
      turn: Turn(id: 9, playerId: 2, startedMs: now),
      debate: debate(),
    ),
    null,
  ),
  '69-debate-listen': () => DebateTalkPage(
    view(
      Phase.talk,
      step: TalkStep.speaking,
      turn: Turn(id: 9, playerId: 2, startedMs: now),
      debate: debate(),
    ),
    said,
  ),
  '70-debate-pour': () => DebateTalkPage(
    view(Phase.talk, step: TalkStep.pouring, debate: debate()),
    null,
  ),
  '71-debate-poured': () => DebateTalkPage(
    view(Phase.talk, step: TalkStep.pouring, debate: debate(), poured: true),
    null,
  ),
  '72-debate-end': () => DebateResultPage(
    view(Phase.result, debate: debate(over: true)),
  ),
  '73-card': () => card(PlanShape.flowchart, pieces),
  '74-card-long': () => card(PlanShape.steps, long),
  '75-card-poster': () => card(PlanShape.poster, long.take(4).toList()),
  '76-who': () => WhoPage(plan),
  '77-remake': () => RemakePage(plan),
  '78-public': () => PublicPlan(plan, () {}),
  '79-signin': () => const SignInPage(),
  '80-code': () => CodePage(
    'riya@example.com',
    UuidValue.fromString('00000000-0000-4000-8000-000000000000'),
  ),
  '81-leaving': () => const LeavingPage(),
  '83-new-hall': () => const NewHallPage(),
  '84-my-table': () => HallGuest(hall(HallStage.working)),
  '85-all-tables': () => HallGuest(hall(HallStage.working), all: true),
  '86-pour-plans': () => HallCompare(hall(HallStage.pouring)),
  '87-hall-plan': () {
    final v = hall(HallStage.pouring);
    return HallPlan(v, v.tables[1]);
  },
  '88-hall-scores': () => HallCompare(hall(HallStage.scores)),
  '89-desk-seat': () => HallDesk(hall(HallStage.seating, host: true)),
  '90-desk-live': () => HallDesk(hall(HallStage.working, host: true)),
  '91-desk-compare': () => HallDesk(hall(HallStage.scores, host: true)),
  '92-hall-report': () => HallReportPage(
    1,
    cat.text,
    report: HallReport(
      people: 28,
      chits: 64,
      used: 19,
      spoke: 26,
      score: 67,
      even: [62, 88, null, 70],
      kinds: {'idea': 27, 'problem': 17, 'variable': 12, 'opinion': 8},
    ),
  ),
  '20-open': () => const OpenTablesPage(),
  '21-manners': () => MannersPage(openTables.first),
  '22-waiting': () => GuestPage(
    view(
      Phase.talk,
      me: 21,
      open: true,
      guests: audience(1),
      step: TalkStep.speaking,
      turn: turn(3),
    ),
    said,
  ),
  '23-audience': () => GuestPage(
    view(Phase.talk, me: 21, hosted: true, guests: audience(9)),
    null,
  ),
  '24-audience-pour': () => GuestPage(
    view(
      Phase.talk,
      me: 21,
      hosted: true,
      guests: audience(9),
      step: TalkStep.pouring,
      turn: turn(3, text: 'Trade bananas'),
    ),
    null,
  ),
  '25-audience-end': () => GuestPage(
    view(Phase.result, me: 21, hosted: true, guests: audience(9), v: verdict),
    null,
  ),
  '26-host-room': () => HostRoomPage(
    1,
    shown: view(
      Phase.talk,
      hosted: true,
      n: 8,
      guests: audience(9),
      line: [2, 5],
      step: TalkStep.speaking,
      turn: turn(3),
      sent: [
        SentChit(
          id: 1,
          playerId: 22,
          nickname: 'Dev',
          text: 'What does the cat want?',
        ),
      ],
    ),
  ),
  for (final id in places.keys)
    '27-place-$id': () => PlaceTab(NavBar(2, (_) {}), tried: id),
  for (final id in chairs.keys)
    '28-chair-$id': () =>
        PlaceTab(NavBar(2, (_) {}), shelf: 'chair', tried: id),
  for (final id in cups.keys)
    '29-cup-$id': () => PlaceTab(NavBar(2, (_) {}), shelf: 'cup', tried: id),
  '30-wrap': () => GiftPage(shopItems[7]),
  '30-wrapped': () => GiftPage(
    shopItems[7],
    wrapped: GiftCode(code: 'K7PMQ2RX4A', sku: 'chair:school', left: 1),
  ),
  '30-present': () => PresentPage(
    Present(
      item: shopItems[8],
      note: 'For the longest talker I know',
      fromName: 'Kabir',
    ),
  ),
  '31-gift': () => const RedeemPage(),
  '32-bill': () => const BillPage(),
  '32-crowd': () => const CrowdPage(21),
  '32-crowd-fest': () => const CrowdPage(86),
  '33-blocked': () => const BlockedPage(),
  '34-one-report': () => OneReportPage(reportRows.first),
  '35-mark': () => MarkPage(labPlans.first),
  '96-scan': () => const ScanPage(camera: SizedBox()),
  '97-events': () => const EventsPage(),
  '93-invites': () => const InvitesPage(),
  '94-circles': () => const CirclesPage(),
  '95-circle': () => CirclePage(circle),
  '52-report': () => ReportPage(view(Phase.talk)),
};
final hat = Hat(who: 'The monkey', wish: hatWish);
const hatWish =
    'You will share anything with a person who respects you, and nothing with one who does not.';
final fix = Fix(
  title: 'No phones, ever',
  shape: PlanShape.flowchart,
  pieces: pieces,
  score: 31,
  why: 'What does the child do when the phone is gone?',
);
Debate debate({
  String a = 'Love marriage',
  String bs = 'Arranged',
  int? b = 3,
  bool over = false,
}) => Debate(
  aId: 2,
  bId: b,
  sideA: a,
  sideB: bs,
  words: ['Let me choose one person.', 'Families choose with a cooler head.'],
  tableA: over ? 68 : null,
  tableB: over ? 61 : null,
  owlA: over ? 74 : null,
  owlB: over ? 70 : null,
  line: over ? 'A cool head, but whose wedding is it?' : null,
);
Widget card(PlanShape shape, List<PlanPiece> pieces) =>
    CardPage('The Monkey Treaty', cat.text, shape, pieces, 2, 83);
final long = [
  for (var i = 0; i < 20; i++)
    PlanPiece(
      id: i + 1,
      kind: PieceKind.line,
      y: i * 5,
      text: 'Step ${i + 1} is long enough to need a second line on the paper',
    ),
];

/// Catches what would be handed to the phone's share window.
class _Share extends SharePlatform {
  final sent = <ShareParams>[];
  @override
  Future<ShareResult> share(ShareParams params) async {
    sent.add(params);
    return const ShareResult('', ShareResultStatus.success);
  }
}

final circle = CircleView(
  id: 1,
  name: 'Hostel 5',
  code: 'K7PMQ2',
  people: [
    for (final (i, n) in [
      'Riya',
      'Zoya',
      'Dev',
      'Kabir',
      'Meera',
      'Gurpreet',
    ].indexed)
      CircleSeat(nickname: n, person: i + 2),
  ],
  topic: cat,
  sat: 2,
  shelf: [plan],
);
final news = News(
  tables: [
    SittingPeek(
      sittingId: 1,
      code: '4827',
      people: view(Phase.lobby).seats,
      topic: 'The monkey took our cat',
      full: false,
      phase: Phase.lobby,
    ),
  ],
  remakes: [
    Remake(
      who: 'Zoya',
      title: 'Phone free dinner',
      score: 88,
      at: DateTime.now().subtract(const Duration(hours: 2)),
    ),
  ],
);

List<GuestView> audience(int n) => [
  for (var i = 0; i < n; i++)
    GuestView(
      playerId: 21 + i,
      nickname: names[i % 5],
      person: i % 8 + 1,
      why: i == 1 ? "I read our hostel's water meter every week" : null,
    ),
];
final openTables = [
  for (final (i, (topic, size)) in [
    ('Two villages, one river', TopicSize.world),
    ('Exams without marks', TopicSize.campus),
    ('The last samosa', TopicSize.silly),
  ].indexed)
    SittingPeek(
      sittingId: i,
      code: '482$i',
      people: view(Phase.lobby, n: 3 + i).seats,
      topic: topic,
      size: size,
      full: i == 2,
      watching: i,
      phase: i == 1 ? Phase.talk : Phase.lobby,
    ),
];
final near = Near(
  people: [
    NearPerson(playerId: 31, nickname: 'Asha', person: 6),
    NearPerson(playerId: 32, nickname: 'Dev', person: 8),
  ],
  tables: [
    SittingPeek(
      sittingId: 9,
      code: '3316',
      people: view(Phase.lobby, n: 2).seats,
      full: false,
      phase: Phase.lobby,
    ),
  ],
);
final shopItems = [
  for (final (sku, name, price) in [
    for (final id in places.keys.skip(1)) ('place:$id', places[id]!.name, 99),
    for (final id in chairs.keys.skip(1)) ('chair:$id', chairs[id]!.$1, 49),
    for (final id in cups.keys.skip(1)) ('cup:$id', cups[id]!.$1, 29),
    ('house', 'Open house', 49),
    ('class', 'A class or club', 499),
    ('fest', 'A fest', 1499),
  ])
    ShopItem(
      sku: sku,
      name: name,
      price: price,
      owned: sku == 'chair:mooda' || sku == 'place:rain',
    ),
];
final reportRows = [
  for (final (i, (reason, harm)) in [
    ('Hateful words', 4),
    ('Something else', 1),
  ].indexed)
    ReportRow(
      id: i,
      sittingId: 5512,
      reason: reason,
      note: 'It happened twice.',
      excerpt: 'only somebody from your side would think that way',
      about: true,
      harm: harm,
      at: DateTime.now().subtract(Duration(hours: 3 - i)),
      closing: i == 0,
    ),
];
final labPlans = [
  for (final (i, t) in ['Phone free dinner', 'Two queues'].indexed)
    LabPlan(
      planId: i,
      topic: t,
      asText: '1. Put the phones in a box\n2. Eat together',
      owl: 83 - i * 20,
      people: 78 - i * 14,
      mine: i == 0 ? 80 : null,
    ),
];
final weekPlans = [
  for (final (i, w) in [81, 74, null].indexed)
    WeekPlan(plan: plan, pours: i == 2 ? 1 : 212 - i, warmth: w, mine: i == 1),
];
final entry = EntryView(
  id: 1,
  plan: plan,
  agreed: 3,
  need: 5,
  iAgreed: false,
  sent: true,
  votes: 2,
  iVoted: true,
);
ProblemView problem(int id, {bool closed = false, bool won = false}) =>
    ProblemView(
      id: id,
      title: 'Cut canteen waiting to under five minutes',
      by: 'Lakeside College',
      prize: 'A certificate and lunch with the dean',
      closesAt: DateTime.now().add(Duration(days: closed ? -1 : 9, hours: 1)),
      sent: 14,
      mine: [entry],
      winner: won ? plan : null,
      reasons: won ? ['Asha: It costs little and names a person.'] : [],
    );
final consoleData = [
  problemsProvider.overrideWith((ref) async => [problem(1)]),
  entriesProvider.overrideWith((ref, id) async => [entry]),
  waitingPlansProvider.overrideWith((ref) async => [plan]),

  keeperProvider.overrideWith((ref) async => true),
  tonightProvider.overrideWith(
    (ref) async => Tonight(
      tables: 42,
      people: 183,
      plans: 116,
      usual: 104,
      owlMillis: 11000,
      spent: 61100,
      limit: 150000,
      hours: [
        2,
        1,
        0,
        0,
        1,
        3,
        5,
        4,
        6,
        8,
        11,
        14,
        18,
        22,
        9,
        5,
        0,
        0,
        0,
        0,
        0,
        0,
        0,
        0,
      ],
      reports: 2,
      oldestReport: DateTime.now().subtract(const Duration(hours: 3)),
      topicsWaiting: 1,
      plansWaiting: 1,
    ),
  ),
  keeperTopicsProvider.overrideWith(
    (ref) async => [
      for (final (i, s) in TopicState.values.indexed)
        TopicRow(
          text: cat.text,
          card: cat,
          state: s,
          approvals: [],
          plays: 640,
          skips: i * 60,
        ),
    ],
  ),
  labProvider.overrideWith((ref) async => labPlans),
  reportsProvider.overrideWith((ref) async => reportRows),
  costsProvider.overrideWith(
    (ref) async => CostView(
      days: [],
      sittings: 59,
      speech: 59800,
      owl: 1062,
      limit: 150000,
    ),
  ),
  switchesProvider.overrideWith(
    (ref) async => {'voice': true, 'openTables': true, 'prices': false},
  ),
  giftsProvider.overrideWith(
    (ref) async => [GiftCode(code: 'K7PMQ2RX4A', sku: 'class', left: 9)],
  ),
];

final events = [
  for (final (i, (topic, stage)) in [
    ('Two queues, one canteen', HallStage.working),
    ('Exams at noon?', HallStage.seating),
    ('Teach recursion to a ten year old', HallStage.closed),
  ].indexed)
    HallEvent(
      id: i,
      code: '482$i',
      topic: topic,
      stage: stage,
      at: DateTime(2026, 12, 28 - i, 14, 30),
      planned: true,
      people: 28,
      tables: i == 1 ? 0 : 4,
      plans: i == 2 ? 4 : 0,
      worked: i == 2 ? 1 : 0,
      score: i == 2 ? 68 : null,
    ),
];

HallView hall(HallStage stage, {bool host = false, int tables = 4}) {
  final names = [
    'The Monkey Treaty',
    'Cat Embassy',
    'Banana Bank',
    'Get a Dog',
  ];
  final shown = stage.index >= HallStage.pouring.index;
  final scores = stage == HallStage.scores;
  return HallView(
    id: 1,
    code: '4827',
    iHost: host,
    topic: cat,
    stage: stage,
    count: 28,
    people: [
      for (var i = 0; i < (host || stage == HallStage.seating ? 28 : 7); i++)
        HallSeat(playerId: i, nickname: 'Guest $i', person: i % 8 + 1),
    ],
    myTable: 1,
    message: 'Two minutes left. Finish your last box.',
    tables: [
      for (var i = 0; i < tables; i++)
        HallPeek(
          n: i + 1,
          people: [for (var k = 0; k < 7; k++) (i + k) % 8 + 1],
          phase: [Phase.talk, Phase.make, Phase.result, Phase.lobby][i % 4],
          startedMs: now - 100000,
          endsMs: now + 200000,
          silent: i == 0 ? 2 : 0,
          done: shown || i % 4 == 2,
          plan: !shown
              ? null
              : plan.copyWith(
                  title: names[i % 4],
                  score: scores ? 83 - i * 9 : null,
                  verdict: scores ? verdict : null,
                  stars: scores ? 2 : 0,
                ),
          pours: 9,
          warmth: scores ? 81 - i * 7 : null,
          myPour: i == 2 ? 4 : null,
        ),
    ],
  );
}

final halls = {
  'h1-seating': hall(HallStage.seating),
  'h2-working': hall(HallStage.working),
  'h3-six': hall(HallStage.working, tables: 6),
  'h4-pouring': hall(HallStage.pouring),
  'h5-scores': hall(HallStage.scores),
  'h6-six-scores': hall(HallStage.scores, tables: 6),
  'h7-fifteen': hall(HallStage.working, tables: 15),
  'h8-fifteen-scores': hall(HallStage.scores, tables: 15),
};

final stages = <String, TableView>{
  '9-sides': view(Phase.topic, me: 0, debate: debate()),
  '10-debate': view(
    Phase.talk,
    me: 0,
    step: TalkStep.speaking,
    turn: Turn(id: 9, playerId: 2, startedMs: now),
    debate: debate(),
  ),
  '11-debate-end': view(Phase.result, me: 0, debate: debate(over: true)),
  '1-lobby': view(Phase.lobby, me: 0),
  '2-topic': view(Phase.topic, me: 0),
  '3-talk': view(
    Phase.talk,
    me: 0,
    step: TalkStep.speaking,
    turn: turn(3),
    line: [1, 5],
  ),
  '4-answer': view(
    Phase.talk,
    me: 0,
    step: TalkStep.answer,
    turn: turn(1, chit: 1),
  ),
  '4-bell': view(Phase.talk, me: 0, step: TalkStep.bell),
  '5-shape': view(Phase.shape, me: 0),
  '6-make': view(Phase.make, me: 0),
  '7-judge': view(Phase.judging, me: 0),
  '8-result': view(Phase.result, me: 0, v: verdict),
};

Future<void> shoot(
  WidgetTester tester,
  String name,
  Size size,
  Widget child, [
  List overrides = const [],
  String? reads, // words to find; the caller brings the people and the news
]) async {
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  // To look at any page in another place.
  tableLook = Platform.environment['GOLMEZ_LOOK'] ?? 'roof';
  final key = GlobalKey();
  await tester.pumpWidget(
    RepaintBoundary(
      key: key,
      child: ProviderScope(
        overrides: [
          if (reads == null) playerProvider.overrideWith(_Me.new),
          plansProvider.overrideWith(
            (ref) async => name == 'c4-no-plans'
                ? []
                : [plan, plan.copyWith(worked: 'worked', stars: 3)],
          ),
          if (reads == null) ...[
            newsProvider.overrideWith((ref) => Stream.value(news)),
            circlesProvider.overrideWith((ref) async => [circle]),
          ],
          eventsProvider.overrideWith((ref) async => events),
          if (overrides.isEmpty)
            keeperProvider.overrideWith((ref) async => false),
          nearProvider.overrideWith(
            (ref) => Stream.value(
              name.startsWith('n') ? near : Near(people: [], tables: []),
            ),
          ),
          openTablesProvider.overrideWith((ref) async => openTables),
          shopProvider.overrideWith((ref) async => shopItems),
          practiceProvider.overrideWith((ref) async => true),
          receiptsProvider.overrideWith(
            (ref) async => [
              Receipt(name: 'Monsoon balcony', price: 99, at: DateTime(2026)),
              Receipt(name: 'Cane mooda', at: DateTime(2026)),
            ],
          ),
          blockedProvider.overrideWith((ref) async => {2: 'Kabir'}),
          weekProvider.overrideWith((ref) async => weekPlans),
          if (overrides.isEmpty)
            problemsProvider.overrideWith(
              (ref) async => [problem(1), problem(2, won: true)],
            ),
          ...overrides.cast(),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(fontFamily: 'Nunito'),
          home: Scaffold(
            body: Consumer(
              builder: (_, ref, _) =>
                  ref.watch(playerProvider).hasValue ? child : const SizedBox(),
            ),
          ),
        ),
      ),
    ),
  );
  // One frame for each thing a page waits for: the person, the list.
  for (var i = 0; i < 4; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
  expect(find.text('One moment'), findsNothing);
  await tester.pump(const Duration(seconds: 2));
  expect(tester.takeException(), isNull, reason: name);
  if (reads != null) expect(find.text(reads), findsOneWidget);
  // A page that is a finger too long only feels broken.
  for (final e in find.byType(Scrollable).evaluate()) {
    final p = ((e as StatefulElement).state as ScrollableState).position;
    if (p.axis == Axis.vertical && p.viewportDimension > 300) {
      expect(
        p.maxScrollExtent == 0 ||
            p.maxScrollExtent > 0.08 * p.viewportDimension,
        isTrue,
        reason: '$name scrolls by ${p.maxScrollExtent}',
      );
    }
  }
  final dir = Platform.environment['GOLMEZ_SHOTS'];
  if (dir != null) {
    await tester.runAsync(() async {
      final image =
          await (key.currentContext!.findRenderObject()!
                  as RenderRepaintBoundary)
              .toImage(
                pixelRatio: double.parse(
                  Platform.environment['GOLMEZ_SCALE'] ?? '1',
                ),
              );
      final png = await image.toByteData(format: ui.ImageByteFormat.png);
      File('$dir/$name.png').writeAsBytesSync(png!.buffer.asUint8List());
    });
  }
  await tester.pumpWidget(const SizedBox());
  await tester.pump(const Duration(seconds: 5));
}

void main() {
  setUpAll(() async {
    // No microphone here: every question to it is answered with a no.
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('com.llfbandit.record/messages'),
          (call) async => call.method == 'hasPermission' ? false : null,
        );

    Future<void> font(String family, List<String> files) async {
      final l = FontLoader(family);
      for (final f in files) {
        l.addFont(rootBundle.load(f));
      }
      await l.load();
    }

    await font('AlfaSlabOne', ['assets/fonts/AlfaSlabOne-Regular.ttf']);
    await font('Nunito', ['assets/fonts/Nunito.ttf']);
    const fa = 'packages/font_awesome_flutter';
    for (final (family, file) in const [
      ('FontAwesomeSolid', 'Font-Awesome-7-Free-Solid-900.otf'),
      ('FontAwesomeRegular', 'Font-Awesome-7-Free-Regular-400.otf'),
    ]) {
      try {
        await font('$fa/$family', ['$fa/lib/fonts/$file']);
      } catch (_) {
        // Icons are drawn as boxes in the pictures; the layout is the same.
      }
    }
  });

  for (final e in phones.entries) {
    testWidgets(e.key, (t) async {
      await shoot(t, '${e.key}-small', const Size(320, 568), e.value());
      await shoot(t, e.key, const Size(360, 760), e.value());
    });
  }
  for (final (name, turn, tilt) in [
    ('turned', 2.6, 0.5),
    ('above', 0.7, 1.1),
    ('low', -0.8, 0.22),
  ]) {
    testWidgets('the terrace, $name', (t) async {
      view3.look(turn: turn, tilt: tilt);
      addTearDown(() => view3.look(turn: 0, tilt: View3.home));
      const size = Size(360, 760);
      await shoot(t, 'b4-home-$name', size, const HomePage());
      await shoot(t, 'b5-welcome-$name', size, const Welcome());
      await shoot(t, 'b6-lobby-$name', size, phones['15-lobby8']!());
    });
  }
  for (final (w, h) in [(918.0, 1328.0), (1280.0, 720.0), (740.0, 360.0)]) {
    testWidgets('Home in a window of $w by $h', (t) async {
      await shoot(t, 'w-home-$w', Size(w, h), const HomePage());
      await shoot(t, 'w-welcome-$w', Size(w, h), const Welcome());
    });
  }
  final quiet = newsProvider.overrideWith(
    (ref) => Stream.value(news.copyWith(tables: [], remakes: [])),
  );
  testWidgets('Home on the first night, and with a topic', (t) async {
    const size = Size(360, 760);
    final keeper = keeperProvider.overrideWith((ref) async => false);
    await shoot(t, 'c1-home-new', size, const HomePage(), [
      playerProvider.overrideWith(_Newcomer.new),
      circlesProvider.overrideWith((ref) async => []),
      quiet,
      keeper,
    ], 'Never played?\nSit with me!');
    await shoot(t, 'c2-home-topic', size, const HomePage(), [
      playerProvider.overrideWith(_Me.new),
      circlesProvider.overrideWith((ref) async => [circle]),
      todayProvider.overrideWith((ref) async => cat),
      quiet,
      keeper,
    ], cat.text);
  });
  testWidgets('friends on the same Wi-Fi', (t) async {
    for (final size in const [Size(320, 568), Size(360, 760)]) {
      final n = 'n-${size.width}';
      await shoot(t, '$n-home', size, const HomePage());
      await shoot(t, '$n-join', size, const JoinPage());
      await shoot(t, '$n-lobby', size, phones['14-lobby']!());
    }
  });
  testWidgets('a first look at Plans', (t) async {
    await shoot(
      t,
      'c4-no-plans',
      const Size(360, 760),
      PlansTab(NavBar(1, (_) {})),
      [
        playerProvider.overrideWith(_Me.new),
        keeperProvider.overrideWith((ref) async => false),
      ],
      'MAKE A PLAN',
    );
  });
  testWidgets('every drawn picture', (t) async {
    // The spec shows the same drawings: see pics.py there.
    if (Platform.environment['GOLMEZ_PICS'] case final dir?) {
      await t.runAsync(() async {
        for (final (i, draw) in pics.values.indexed) {
          final rec = ui.PictureRecorder();
          final canvas = Canvas(rec)
            ..scale(30)
            ..translate(1, 1);
          draw(Pen(canvas, Sky.sunny));
          final image = await rec.endRecording().toImage(360, 360);
          final png = await image.toByteData(format: ui.ImageByteFormat.png);
          File('$dir/$i.png').writeAsBytesSync(png!.buffer.asUint8List());
        }
      });
    }
    await shoot(
      t,
      'c3-pics',
      const Size(900, 900),
      Page56(
        sky: Sky.dawn,
        children: [
          Pan(child: Wrap(children: [for (final i in pics.keys) Pic(i, 6.4)])),
        ],
      ),
    );
  });
  testWidgets('the shelf is tried by touching', (t) async {
    t.view
      ..physicalSize = const Size(360, 760)
      ..devicePixelRatio = 1;
    addTearDown(t.view.reset);
    addTearDown(() => tableLook = 'roof');
    await t.pumpWidget(
      ProviderScope(
        overrides: [
          playerProvider.overrideWith(_Me.new),
          circlesProvider.overrideWith((ref) async => [circle]),
          shopProvider.overrideWith((ref) async => shopItems),
          practiceProvider.overrideWith((ref) async => true),
        ],
        child: MaterialApp(
          home: Scaffold(
            body: Consumer(
              builder: (_, ref, _) => ref.watch(playerProvider).hasValue
                  ? PlaceTab(NavBar(2, (_) {}))
                  : const SizedBox(),
            ),
          ),
        ),
      ),
    );
    Future<void> wait() async {
      for (var i = 0; i < 15; i++) {
        await t.pump(const Duration(milliseconds: 100));
      }
    }

    final semantics = t.ensureSemantics();
    await wait();
    expect(find.text('START A TABLE HERE'), findsOneWidget);
    // Trying costs nothing: the table stands there at once.
    await t.tap(find.bySemanticsLabel('Night train, ₹99'));
    await wait();
    expect(tableLook, 'train');
    expect(find.text('PUT IT UP  ₹99'), findsOneWidget);
    // What is mine only needs a tap.
    await t.tap(find.bySemanticsLabel('Monsoon balcony, Yours'));
    await wait();
    expect(find.text('USE IT'), findsOneWidget);
    await t.tap(find.text('Chair'));
    await wait();
    await t.tap(find.bySemanticsLabel('Bean bag, ₹49'));
    await wait();
    expect(find.text('Is that a bean bag?'), findsOneWidget);
    // Buying asks first and says that no money moves.
    await t.tap(find.text('SIT IN IT  ₹49'));
    await wait();
    expect(
      find.text('This is a practice shop. No money moves.'),
      findsOneWidget,
    );
    semantics.dispose();
    await t.pumpWidget(const SizedBox());
    await t.pump(const Duration(seconds: 5));
  });
  testWidgets('everything on Home answers', (t) async {
    t.view
      ..physicalSize = const Size(360, 760)
      ..devicePixelRatio = 1;
    addTearDown(t.view.reset);
    addTearDown(() => view3.look(turn: 0, tilt: View3.home, zoom: 1));
    await t.pumpWidget(
      ProviderScope(
        overrides: [
          playerProvider.overrideWith(_Me.new),
          plansProvider.overrideWith((ref) async => [plan]),
          newsProvider.overrideWith((ref) => Stream.value(news)),
          circlesProvider.overrideWith((ref) async => [circle]),
          keeperProvider.overrideWith((ref) async => false),
          nearProvider.overrideWith(
            (ref) => Stream.value(Near(people: [], tables: [])),
          ),
        ],
        child: MaterialApp(
          home: Scaffold(
            body: Consumer(
              builder: (_, ref, _) => ref.watch(playerProvider).hasValue
                  ? const HomePage()
                  : const SizedBox(),
            ),
          ),
        ),
      ),
    );
    Future<void> wait([int n = 6]) async {
      for (var i = 0; i < n; i++) {
        await t.pump(const Duration(milliseconds: 100));
      }
    }

    final semantics = t.ensureSemantics();
    await wait();
    expect(find.byType(Scrollable), findsNothing);
    // A drag turns the terrace, and it runs on for a moment.
    await t.flingFrom(const Offset(40, 420), const Offset(120, 0), 800);
    final now = view3.turn;
    expect(now, greaterThan(0));
    await wait(2);
    expect(view3.turn, greaterThan(now));
    view3.look(turn: 0, tilt: View3.home);
    await wait(30);
    view3.look(turn: 0);
    await wait(1);
    // People and animals talk back.
    await t.tap(find.bySemanticsLabel('Riya'));
    await wait(3);
    expect(find.text('Pull up a chair!'), findsOneWidget);
    await wait(30);
    // Whoever saved us a chair says so, and the bubble answers too.
    await t.tap(find.text('I saved you a chair!'));
    await wait();
    expect(find.text('INVITES'), findsOneWidget);
    Navigator.of(t.element(find.text('INVITES'))).pop();
    await wait();
    // Stars open the sky, a constellation opens its plan.
    await t.tap(find.bySemanticsLabel('27 stars. Your sky'));
    await wait();
    expect(find.text('YOUR SKY'), findsOneWidget);
    await t.tap(find.bySemanticsLabel('The Monkey Treaty, 2 stars'));
    await wait();
    expect(find.text('A PLAN'), findsOneWidget);
    Navigator.of(t.element(find.text('A PLAN'))).popUntil((r) => r.isFirst);
    await wait();
    // The name opens my page.
    await t.tap(find.bySemanticsLabel('Riya. Your page'));
    await wait();
    expect(find.text('Settings'), findsOneWidget);
    semantics.dispose();
    await t.pumpWidget(const SizedBox());
    await t.pump(const Duration(seconds: 5));
  });

  // The biggest words must fit as well, on every page.
  for (final e in phones.entries) {
    testWidgets('${e.key} in big words', (t) async {
      Ease.words = 1.25;
      addTearDown(() => Ease.words = 1);
      await shoot(t, '${e.key}-big', const Size(360, 760), e.value());
    });
  }
  for (var i = 0; i < 8; i++) {
    testWidgets('the console, page $i', (t) async {
      final data = consoleData;
      await shoot(
        t,
        'k$i-console',
        const Size(1440, 900),
        KeepersPage(at: i),
        data,
      );
      await shoot(
        t,
        'k$i-console-phone',
        const Size(360, 640),
        KeepersPage(at: i),
        data,
      );
    });
  }
  for (final e in stages.entries) {
    testWidgets(
      'screen ${e.key}',
      (t) => shoot(
        t,
        's${e.key}',
        const Size(1280, 720),
        StageLive(PairCode(code: 'K7PM', token: 'x'), () {}),
        [screenProvider('x').overrideWith(() => _Screen('x', e.value, said))],
      ),
    );
  }
  for (final e in halls.entries) {
    testWidgets(
      'hall screen ${e.key}',
      (t) => shoot(
        t,
        e.key,
        const Size(1280, 720),
        StageLive(PairCode(code: 'K7PM', token: 'h'), () {}),
        [screenProvider('h').overrideWith(() => _HallScreen(e.value))],
      ),
    );
  }
  for (final w in [390.0, 600.0, 700.0, 820.0, 1100.0, 1440.0]) {
    testWidgets('the plan page in a window $w wide', (t) async {
      final page = MakePage(view(Phase.make), const {});
      await shoot(t, 'w-make-${w.round()}', Size(w, 800), page);
    });
  }
  for (final stage in [HallStage.working, HallStage.scores]) {
    testWidgets(
      'the desk on a computer, ${stage.name}',
      (t) => shoot(
        t,
        'w-desk-${stage.name}',
        const Size(1280, 720),
        HallDesk(hall(stage, host: true)),
      ),
    );
  }
  testWidgets('the lesson: pour, drop, build', (t) async {
    await shoot(t, '82-learn', const Size(360, 760), const LearnPage());
    t.view
      ..physicalSize = const Size(320, 568)
      ..devicePixelRatio = 1;
    await t.pumpWidget(
      const MaterialApp(home: Scaffold(body: LearnPage())),
    );
    await t.pump(const Duration(milliseconds: 100));
    await t.ensureVisible(find.text('Hot'));
    await t.tap(find.text('Hot'));
    await t.pump(const Duration(milliseconds: 100));
    await t.tap(find.text('POUR'));
    await t.pump(const Duration(seconds: 2));
    await t.tap(find.text('DROP IT'));
    await t.pump(const Duration(seconds: 2));
    await t.drag(
      find.text('Share the cat on weekends'),
      Offset(
        0,
        t.getCenter(find.text('Here')).dy -
            t.getCenter(find.text('Share the cat on weekends')).dy,
      ),
    );
    await t.pump(const Duration(seconds: 1));
    expect(find.text('THAT IS A PLAN'), findsOneWidget);
    expect(t.takeException(), isNull);
  });
  test('the scanner takes our codes and nothing else', () {
    expect(codeIn('https://golmez.serverpod.space/#/t/4827'), '4827');
    expect(codeIn(' 4827 '), '4827');
    expect(codeIn('https://golmez.serverpod.space/#/p/4827'), isNull);
    expect(codeIn('48271'), isNull);
    expect(codeIn(null), isNull);
  });
  testWidgets('a plan is sent as a real picture and a real PDF', (t) async {
    final share = _Share(), old = SharePlatform.instance;
    SharePlatform.instance = share;
    addTearDown(() => SharePlatform.instance = old);
    await t.pumpWidget(
      MaterialApp(home: Scaffold(body: card(PlanShape.steps, long))),
    );
    for (final (button, start) in [
      ('SEND IT', '\x89PNG'),
      ('SAVE AS PDF', '%PDF'),
    ]) {
      await t.runAsync(() async {
        await t.tap(find.text(button));
        for (var i = 0; i < 100 && share.sent.isEmpty; i++) {
          await Future<void>.delayed(const Duration(milliseconds: 50));
        }
      });
      final bytes = await share.sent.single.files!.single.readAsBytes();
      expect(String.fromCharCodes(bytes.take(4)), start);
      expect(bytes.length, greaterThan(5000));
      share.sent.clear();
    }
  });
  for (final size in const [Size(1280, 720), Size(1000, 760)]) {
    testWidgets('making beside the table ${size.width}', (t) async {
      await shoot(
        t,
        'w-make-${size.width}',
        size,
        MakePage(view(Phase.make), const {}),
      );
      // The picture helper puts the page away, so it is laid out once more.
      t.view
        ..physicalSize = size
        ..devicePixelRatio = 1;
      await t.pumpWidget(
        MaterialApp(
          home: Scaffold(body: MakePage(view(Phase.make), const {})),
        ),
      );
      expect(find.byType(ChitRow), findsWidgets);
      await t.pumpWidget(const SizedBox());
    });
    testWidgets('front page ${size.width}', (t) async {
      await shoot(t, 'w-landing-${size.width}', size, const LandingPage());
    });
  }
  testWidgets('front page, whole', (t) async {
    await shoot(t, 'w-whole', const Size(1100, 3000), const LandingPage());
  });
}
