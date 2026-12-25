import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:golmez_server/src/generated/protocol.dart';
import 'package:golmez_server/src/table/kinds.dart';
import 'package:golmez_server/src/table/table_engine.dart';
import 'package:serverpod/serverpod.dart' show UuidValue;
import 'package:test/test.dart';

Verdict verdict() => Verdict(
  works: 80,
  complete: 75,
  fair: 90,
  effort: 85,
  fresh: 95,
  risks: 60,
  score: 83,
  stars: 2,
  missingPeople: [],
  question: 'q',
  line: 'l',
  readings: 2,
  millis: 1,
);

/// A table with robots and a clock that only moves when told to.
class Robots {
  Robots(
    int people, {
    Pace pace = Pace.quick,
    this.owl,
    this.scribe,
    bool tota = false,
    TableKind kind = TableKind.round,
  }) {
    e = TableEngine(
      TableEngine.fresh(
        sittingId: 1,
        code: '4827',
        hostId: 1,
        now: 0,
        rules: Rules(pace: pace, tota: tota, kind: kind),
      ),
      now: () => t,
      judge: owl ?? (_) async => verdict(),
      scribe: scribe,
      judgeDebate: (_, _) async => (70, 60, 'Good point.'),
      onPlan: () => plans++,
      random: Random(1),
    );
    for (var i = 1; i <= people; i++) {
      sit(i);
    }
  }

  final Future<Verdict> Function(JudgeCase)? owl;
  final Future<(ChitKind, String)?> Function(String, String)? scribe;
  late final TableEngine e;
  int t = 0, plans = 0;
  TableState get s => e.s;

  void sit(int id) => e.join(
    Player(
      id: id,
      authUserId: UuidValue.fromString(
        '00000000-0000-4000-8000-00000000000$id',
      ),
      nickname: 'P$id',
      person: id,
      adultDeclaredAt: DateTime(2026),
    ),
  );

  Future<void> pass(num seconds) async {
    for (var i = 0; i < seconds * 4; i++) {
      t += 250;
      e.tick();
      await Future<void>.delayed(Duration.zero);
    }
  }

  Future<void> until(Phase p) async {
    for (var i = 0; i < 20000 && s.phase != p; i++) {
      await pass(0.25);
    }
    expect(s.phase, p);
  }

  Future<ChitView> typed(int who, String text, {int? on, int pour = 4}) async {
    e.typeTurn(who, ChitKind.idea, text, buildOn: on);
    await pass(0.25);
    for (final x in s.seats.where((x) => !x.left && x.playerId != who)) {
      e.pour(x.playerId, s.turn!.id, pour);
    }
    final c = s.chits.last;
    await pass(5);
    return c;
  }

  Future<void> toShape() async {
    e.start(s.hostId);
    await until(Phase.talk);
    await typed(1, 'Trade bananas');
    await until(Phase.shape);
  }

  Future<void> toMake() async {
    await toShape();
    await until(Phase.make);
  }
}

Matcher refuses(String code) =>
    throwsA(isA<TableException>().having((x) => x.code, 'code', code));

PlanPiece box(String text, {PieceKind kind = PieceKind.step, int? chit}) =>
    PlanPiece(kind: kind, text: text, x: 50, y: 50, chitId: chit);

void main() {
  for (final pace in Pace.values) {
    test(
      'a whole ${pace.name} sitting runs by its clock to the stars',
      () async {
        final r = Robots(5, pace: pace);
        r.e.start(1);
        await r.until(Phase.talk);
        await r.typed(2, 'Trade bananas for cat time');
        await r.until(Phase.make);
        r.e.put(3, box('Bananas', chit: r.s.chits.single.id));
        await r.until(Phase.seal);
        for (final i in [1, 2, 3, 4]) {
          r.e.seal(i, true, null);
        }
        await r.until(Phase.result);
        expect(r.s.sealed, isTrue);
        expect(r.s.agreedByAll, isFalse);
        expect(r.s.verdict!.score, 83);
        expect(r.s.points.first.playerId, 2);
        expect(r.s.points.first.voice, isTrue);
        expect(r.plans, 1);
        r.e.again(1);
        expect([r.s.phase, r.s.round, r.s.chits.length], [Phase.lobby, 2, 0]);
      },
    );
  }

  test(
    'a tie is voted on again, then a coin decides, never by habit',
    () async {
      final r = Robots(2);
      await r.toShape();
      r.e
        ..voteShape(1, PlanShape.poster)
        ..voteShape(2, PlanShape.steps);
      await r.pass(3.25);
      expect(r.s.phase, Phase.shape);
      expect(r.e.view(1).tied, [PlanShape.steps, PlanShape.poster]);
      expect(r.e.view(1).myShape, isNull);
      expect(() => r.e.voteShape(1, PlanShape.scene), refuses('wrong_phase'));
      r.e
        ..voteShape(1, PlanShape.poster)
        ..voteShape(2, PlanShape.steps);
      await r.until(Phase.make);
      expect(r.s.shape, isIn([PlanShape.poster, PlanShape.steps]));
      expect(r.e.view(1).byLot, isTrue);
    },
  );

  test('every shape that wins is the shape that opens', () async {
    for (final shape in PlanShape.values) {
      final r = Robots(3);
      await r.toShape();
      r.e
        ..voteShape(1, shape)
        ..voteShape(2, PlanShape.values[(shape.index + 1) % 6])
        ..voteShape(3, PlanShape.values[(shape.index + 1) % 6]);
      expect(r.s.phase, Phase.shape, reason: 'there is time to think again');
      r.e.voteShape(3, shape);
      await r.until(Phase.make);
      expect((r.s.shape, r.s.byLot), (shape, false));
    }
  });

  test('the talk never ends in the middle of the line', () async {
    final r = Robots(3);
    r.e.start(1);
    await r.until(Phase.talk);
    r.e.askToSpeak(1);
    // The first speaker talks over the end, and two more are waiting.
    r.s.endsMs = r.t + 1000;
    await r.pass(0.5);
    r.e
      ..askToSpeak(2)
      ..typeTurn(3, ChitKind.idea, 'Ask the cat');
    await r.pass(100);
    expect([for (final x in r.s.seats) x.turns], [1, 1, 1]);
  });

  test('the bell: a tie talks on, the most decide, silence plans', () async {
    final r = Robots(4);
    r.e.start(1);
    await r.until(Phase.talk);
    Future<void> bell() async {
      for (var i = 0; i < 1000 && r.s.step != TalkStep.bell; i++) {
        await r.pass(0.25);
      }
      expect((r.s.phase, r.s.step), (Phase.talk, TalkStep.bell));
    }

    await bell();
    r.e
      ..moreTalk(1)
      ..moreTalk(2)
      ..ready(3)
      ..ready(4);
    expect((r.s.step, r.s.endsMs! - r.t), (TalkStep.open, 60000));
    // Somebody was still writing: their turn is heard, then it rings again.
    await bell();
    r.e.typeTurn(2, ChitKind.idea, 'Trade bananas');
    await r.pass(1);
    expect(r.s.turn!.playerId, 2);
    await bell();
    r.e
      ..moreTalk(1)
      ..ready(2)
      ..ready(3)
      ..ready(4);
    expect(r.s.phase, Phase.shape);

    final quiet = Robots(2);
    quiet.e.start(1);
    await quiet.until(Phase.shape).catchError((_) {});
    expect(quiet.s.phase, isNot(Phase.talk));
  });

  test('when everybody has said enough the talk ends early', () async {
    final r = Robots(2);
    r.e.start(1);
    await r.until(Phase.talk);
    await r.typed(1, 'one');
    r.e.ready(1);
    await r.pass(1);
    expect(r.s.phase, Phase.talk);
    r.e.ready(2);
    await r.pass(0.25);
    expect(r.s.phase, Phase.shape);
  });

  test('one person is never everybody: the clock waits', () async {
    final r = Robots(2);
    await r.toShape();
    r.e
      ..setOnline(2, false)
      ..voteShape(1, PlanShape.poster);
    await r.pass(6);
    expect((r.s.phase, r.e.view(1).waiting), (Phase.shape, true));
    expect(() => r.e.resume(1), refuses('need_two'));
    await r.pass(90);
    final left = r.s.endsMs! - r.s.pausedMs!;
    r.e.setOnline(2, true);
    await r.pass(0.25);
    expect(r.e.view(1).paused, isFalse);
    expect(r.s.endsMs! - r.t, closeTo(left, 500));
    r.e.voteShape(2, PlanShape.poster);
    await r.until(Phase.make);
    expect(r.s.shape, PlanShape.poster);
  });

  test('one person cannot start', () {
    expect(() => Robots(1).e.start(1), refuses('need_two'));
  });

  test('nine people: the ninth is refused', () {
    final r = Robots(8);
    expect(() => r.sit(9), refuses('table_full'));
  });

  test('the line: fewest turns first, then whoever asked first', () async {
    final r = Robots(4);
    r.e.start(1);
    await r.until(Phase.talk);
    await r.typed(1, 'one');
    await r.typed(2, 'two');
    r.e
      ..askToSpeak(1)
      ..askToSpeak(2)
      ..askToSpeak(4)
      ..askToSpeak(3);
    expect(r.e.view(1).line, [4, 3, 1, 2]);
  });

  test(
    'own pour is refused, and nobody can read a pour from any view',
    () async {
      final r = Robots(4);
      r.e.start(1);
      await r.until(Phase.talk);
      r.e.typeTurn(1, ChitKind.idea, 'Trade bananas');
      await r.pass(0.25);
      final turn = r.s.turn!.id;
      expect(() => r.e.pour(1, turn, 5), refuses('own_turn'));
      r.e.pour(2, turn, 5);
      for (final who in [1, 3, 4, null]) {
        final v = r.e.view(who);
        expect(v.pourCount, 1);
        expect(v.myPour, isNull);
        expect(jsonEncode(v.toJson()), isNot(contains('"value"')));
      }
      expect(r.e.view(2).myPour, 5);
      r.e
        ..pour(3, turn, 4)
        ..pour(4, turn, 4);
      expect(r.s.pours, isEmpty, reason: 'forgotten when the glass fills');
      expect(r.s.chits.single.warmth, 70); // (5 + 4 + 4 + 6) / 5 = 3.8
    },
  );

  test('private things stay private', () async {
    final r = Robots(3);
    r.e.start(1);
    await r.until(Phase.think);
    r.e.saveNote(2, ChitKind.idea, 'a secret thought');
    expect(jsonEncode(r.e.view(1).toJson()), isNot(contains('secret')));
    expect(jsonEncode(r.e.view(null).toJson()), isNot(contains('secret')));
    expect(r.e.view(1).seats[1].notes, 1);
    expect(r.e.view(2).myNotes.single.text, 'a secret thought');
  });

  test('a spoken turn: five words, named by the speaker', () async {
    final r = Robots(3);
    r.e.start(1);
    await r.until(Phase.talk);
    r.e.askToSpeak(2);
    await r.pass(0.25);
    expect(r.s.step, TalkStep.speaking);
    expect(() => r.e.done(1), refuses('not_speaker'));
    r.e.done(2);
    final id = r.s.turn!.id;
    r.e
      ..pour(1, id, 3)
      ..pour(3, id, 0);
    expect(r.s.step, TalkStep.pouring, reason: 'waits for the chit');
    r.e.nameChit(2, id, ChitKind.problem, '  The monkey   follows ');
    expect(r.s.chits.single.text, 'The monkey follows');
    expect(r.s.chits.single.pours, 1);
  });

  test('a silent turn leaves no chit and the talk goes on', () async {
    final r = Robots(2);
    r.e.start(1);
    await r.until(Phase.talk);
    r.e.askToSpeak(2);
    await r.pass(20 + 8 + 13);
    expect(r.s.chits, isEmpty);
    expect(r.s.step, TalkStep.open);
  });

  test('nobody is pushed to speak', () async {
    final r = Robots(3);
    r.e.start(1);
    await r.until(Phase.talk);
    await r.pass(60);
    expect((r.s.step, r.s.turn, r.s.turnCount), (TalkStep.open, null, 0));
  });

  test('the line: the same turns, then who pressed in most turns', () async {
    final r = Robots(5, pace: Pace.full);
    r.e.start(1);
    await r.until(Phase.talk);
    Future<void> turn() async {
      final t = r.s.turn!, who = t.playerId!;
      if (r.s.step == TalkStep.speaking) r.e.done(who);
      r.e.nameChit(who, t.id, ChitKind.idea, 'one');
      for (final x in r.s.seats.where((x) => x.playerId != who)) {
        r.e.pour(x.playerId, t.id, 3);
      }
      await r.pass(4.5);
    }

    r.e.askToSpeak(1);
    await r.pass(0.25);
    r.e
      ..askToSpeak(2)
      ..askToSpeak(3)
      ..askToSpeak(3) // hammering in one turn changes nothing
      ..askToSpeak(4)
      ..askToSpeak(5);
    expect(r.e.view(1).line, [2, 3, 4, 5]);
    expect(r.e.view(1).asked, [1, 1, 1, 1]);
    expect(r.e.view(4).mayPress, isFalse);
    await turn();
    expect(r.s.turn!.playerId, 2);
    expect(r.e.view(4).mayPress, isTrue);
    r.e
      ..askToSpeak(4)
      ..askToSpeak(1);
    expect(r.e.view(1).line, [4, 3, 5, 1], reason: '1 has had a turn');
    r.e.askToSpeak(1);
    await turn();
    expect(r.s.turn!.playerId, 4);
  });

  test('the scribe writes the chit and the speaker can change it', () async {
    String? heard;
    final r = Robots(
      3,
      scribe: (topic, words) async {
        heard = words;
        return (ChitKind.problem, 'The monkey follows the cat');
      },
    );
    r.e.start(1);
    await r.until(Phase.talk);
    r.e.askToSpeak(2);
    await r.pass(0.25);
    r.e.heard(r.s.turn!.id, 'well you know the monkey just');
    r.e.done(2);
    final id = r.s.turn!.id;
    r.e.heard(id, 'well you know the monkey just follows the cat home');
    r.e
      ..pour(1, id, 3)
      ..pour(3, id, 3);
    await r.pass(2);
    expect(heard, endsWith('home'), reason: 'the last words were waited for');
    final c = r.s.chits.single;
    expect((c.text, c.kind), ('The monkey follows the cat', ChitKind.problem));
    expect(r.s.step, TalkStep.answer, reason: 'nobody had to type');
    expect(() => r.e.renameChit(1, c.id, 'x'), refuses('not_speaker'));
    r.e.renameChit(2, c.id, 'He follows her home');
    expect(r.s.chits.single.text, 'He follows her home');
  });

  test('without words or a scribe the speaker writes the chit', () async {
    for (final words in ['', 'give him bananas']) {
      final r = Robots(3, scribe: (_, _) => Future.error('no'));
      r.e.start(1);
      await r.until(Phase.talk);
      r.e.askToSpeak(2);
      await r.pass(0.25);
      r.e
        ..heard(r.s.turn!.id, words)
        ..done(2);
      await r.pass(3);
      expect((r.s.turn!.byHand, r.s.step), (true, TalkStep.pouring));
      r.e.nameChit(2, r.s.turn!.id, ChitKind.idea, 'Bananas');
      await r.pass(8);
      expect(r.s.chits.single.text, 'Bananas');
    }
  });

  test('one chit is put on the board once', () async {
    final r = Robots(2);
    await r.toMake();
    final c = r.s.chits.single;
    final b = r.e.put(1, box(c.text, chit: c.id));
    expect(() => r.e.put(2, box(c.text, chit: c.id)), refuses('held'));
    r.e.remove(1, b.id);
    r.e.put(2, box(c.text, chit: c.id));
  });

  test('two robots grab one box: one wins, the other sees a name', () async {
    final r = Robots(3);
    await r.toMake();
    final b = r.e.put(1, box('Bananas'));
    r.e.hold(1, b.id);
    expect(
      () => r.e.hold(2, b.id),
      throwsA(
        isA<TableException>()
            .having((x) => x.code, 'code', 'held')
            .having((x) => x.message, 'message', contains('P1')),
      ),
    );
    expect(() => r.e.put(2, b.copyWith(text: 'x')), refuses('held'));
    await r.pass(5.25);
    r.e.hold(2, b.id); // the lease ran out
    final c = r.e.put(2, b.copyWith(text: 'Two hours'));
    expect(c.version, 2);
    expect(() => r.e.put(1, b.copyWith(text: 'old')), refuses('old_version'));
  });

  test('undo takes back only your own last action', () async {
    final r = Robots(2);
    await r.toMake();
    final a = r.e.put(1, box('A'));
    final b = r.e.put(2, box('B'));
    r.e.put(1, PlanPiece(kind: PieceKind.arrow, fromId: a.id, toId: b.id));
    r.e.undo(1);
    expect(r.e.view(1).pieces.where((p) => p.kind == PieceKind.arrow), isEmpty);
    r.e.put(2, a.copyWith(text: 'A2'));
    expect(() => r.e.undo(1), refuses('old_version'));
    r.e.remove(2, b.id);
    r.e.undo(2);
    expect(r.e.view(1).pieces.map((p) => p.text), containsAll(['A2', 'B']));
  });

  test('limits: twenty boxes, six pins, and credit survives an edit', () async {
    final r = Robots(2);
    await r.toMake();
    final c = r.s.chits.single.id;
    final credited = r.e.put(1, box('x', chit: c));
    expect(
      r.e
          .put(
            2,
            box('y')
              ..id = credited.id
              ..version = 1,
          )
          .chitId,
      c,
    );
    for (var i = 0; i < 19; i++) {
      r.e.put(1, box('b$i'));
    }
    expect(() => r.e.put(1, box('no')), refuses('limit_reached'));
    for (var i = 0; i < 6; i++) {
      r.e.put(1, box('p$i', kind: PieceKind.pin));
    }
    expect(
      () => r.e.put(1, box('no', kind: PieceKind.pin)),
      refuses('limit_reached'),
    );
  });

  test('not yet gives thirty seconds once', () async {
    final r = Robots(3);
    await r.toMake();
    await r.until(Phase.seal);
    r.e.seal(2, false, 'We forgot someone');
    expect(r.s.phase, Phase.make);
    expect(r.e.view(1).notYetReason, 'We forgot someone');
    await r.pass(33);
    expect(r.s.phase, Phase.seal);
    r.e.seal(2, false, null);
    expect(r.s.phase, Phase.seal);
    r.e
      ..seal(1, true, null)
      ..seal(3, true, null);
    expect(r.s.sealed, isTrue, reason: '2 of 3');
  });

  test(
    'a slow owl falls asleep, the table pours, the score comes later',
    () async {
      final late = Completer<Verdict>();
      final r = Robots(2, owl: (_) => late.future);
      await r.toMake();
      await r.until(Phase.judging);
      await r.pass(30.25);
      expect(r.s.phase, Phase.ownPour);
      r.e
        ..pourOwn(1, 5)
        ..pourOwn(2, 4);
      expect([r.s.phase, r.s.ownWarmth], [Phase.result, 69]);
      expect(r.s.verdict, isNull);
      late.complete(verdict());
      await r.pass(0.25);
      expect(r.s.verdict!.score, 83);
      expect(r.plans, 2);
    },
  );

  test('the owl is never sent names', () async {
    JudgeCase? seen;
    final r = Robots(
      2,
      owl: (c) async {
        seen = c;
        return verdict();
      },
    );
    await r.toMake();
    await r.until(Phase.judging);
    expect(
      jsonEncode([for (final p in seen!.pieces) p.toJson()]),
      isNot(contains('P1')),
    );
  });

  test(
    'host leaves: whoever sat longest takes over; the last two wait longer',
    () async {
      final r = Robots(3);
      await r.toMake();
      r.e.leave(1);
      expect(r.s.hostId, 2);
      r.e.setOnline(3, false);
      await r.pass(170);
      expect(r.e.seatOf(3), isNotNull);
      await r.pass(11);
      expect(r.e.seatOf(3), isNull);
      expect(r.s.phase, Phase.closed, reason: 'one person is left');
    },
  );

  test('pause holds every clock', () async {
    final r = Robots(2);
    r.e.start(1);
    await r.until(Phase.talk);
    final left = r.s.endsMs! - r.t;
    r.e.pause(1);
    await r.pass(100);
    expect(() => r.e.askToSpeak(1), refuses('wrong_phase'));
    r.e.resume(1);
    expect(r.s.endsMs! - r.t, left);
  });

  test('a restart in the middle keeps the table', () async {
    final r = Robots(2);
    await r.toMake();
    r.e.put(1, box('Bananas'));
    final json = jsonDecode(jsonEncode(r.s.toJson())) as Map<String, dynamic>;
    final back = TableEngine(
      TableState.fromJson(json),
      now: () => r.t,
      judge: (_) async => verdict(),
    );
    expect(back.view(1).toJson().toString(), r.e.view(1).toJson().toString());
  });

  test('changing the topic names nobody and works once', () async {
    final r = Robots(2);
    r.e.start(1);
    final before = r.s.topic!.text;
    r.e.skip(2);
    expect(r.s.topic!.text, isNot(before));
    expect(jsonEncode(r.e.view(1).toJson()), isNot(contains('"skipped"')));
    expect(() => r.e.skip(2), refuses('limit_reached'));
  });

  test('Tota: at most one turn in four and never two in a row', () async {
    final r = Robots(3, tota: true, pace: Pace.full);
    r.e.start(1);
    await r.until(Phase.talk);
    await r.typed(1, 'one');
    expect(r.e.totaMaySpeak, isFalse);
    await r.typed(2, 'two');
    await r.typed(3, 'three');
    r.e.totaJoins('What if he is lonely?');
    await r.pass(0.25);
    for (final i in [1, 2, 3]) {
      r.e.pour(i, r.s.turn!.id, 3);
    }
    expect(r.s.chits.last.byTota, isTrue);
    expect(r.e.totaMaySpeak, isFalse);
  });

  test('two sides come out of a topic', () {
    expect(sidesOf('Love marriage or arranged?'), (
      'Love marriage',
      'Arranged',
    ));
    expect(sidesOf('Should exams exist?'), ('For', 'Against'));
    expect(sidesOf('This or that or both?'), ('For', 'Against'));
    for (final d in debates) {
      expect(sidesOf(d.text).$1, isNot('For'), reason: d.text);
    }
  });

  test('a debate: sides, four speeches, secret pours, half and half', () async {
    final r = Robots(4, kind: TableKind.debate);
    r.e.start(1);
    r.e.takeSide(2, true);
    expect(() => r.e.takeSide(3, true), refuses('held'));
    expect(() => r.e.skip(1), refuses('wrong_phase'));
    await r.until(Phase.talk);
    final d = r.s.debate!;
    expect(d.aId, 2);
    expect(d.bId, isNot(2));
    final b = d.bId!, rest = [1, 3, 4]..remove(b);
    expect(r.s.turn!.playerId, 2);
    expect(() => r.e.typeTurn(b, ChitKind.idea, 'x'), refuses('not_speaker'));
    r.e.typeTurn(2, ChitKind.idea, 'Families choose with a cooler head');
    expect(r.s.turn!.playerId, b);
    r.e.heard(r.s.turn!.id, 'but I marry one person');
    r.e.done(b);
    await r.pass(reply * 2 + 1);
    expect(d.words, [
      'Families choose with a cooler head',
      'but I marry one person',
      '',
      '',
    ]);
    expect(r.s.step, TalkStep.pouring);
    expect(() => r.e.pourSides(2, 5, 1), refuses('own_turn'));
    for (final x in rest) {
      r.e.pourSides(x, 5, 3);
    }
    expect(r.s.phase, Phase.judging);
    expect(d.tableA, 75);
    expect(r.e.view(1).debate!.tableA, isNull); // not before the owl
    expect(r.s.seats.every((x) => x.debatePour == null), isTrue);
    await r.until(Phase.result);
    final v = r.e.view(1).debate!;
    expect([v.tableA, v.owlA, v.owlB], [75, 70, 60]);
    expect(r.plans, 0);

    r.e.swapSides(1);
    expect([r.s.phase, r.s.debate!.aId, r.s.debate!.bId], [Phase.topic, b, 2]);
    r.e
      ..ready(2)
      ..ready(b);
    await r.until(Phase.result);
    r.e.makeRound(1);
    expect(r.s.rules.kind, TableKind.round);
    expect(r.s.proposals.single.text, startsWith('How do we settle this'));
    r.e.start(1);
    await r.until(Phase.talk);
    expect(r.s.debate, isNull);
  });

  test('a debate of two ends with the owl alone, even in silence', () async {
    final r = Robots(2, kind: TableKind.debate);
    r.e.start(1);
    await r.until(Phase.result);
    expect(r.s.owlAsleep, isTrue);
    expect([r.s.debate!.owlA, r.s.debate!.tableA], [null, null]);
  });

  test('a debater who leaves is not waited for', () async {
    final r = Robots(4, kind: TableKind.debate);
    r.e.start(1);
    r.e
      ..takeSide(2, true)
      ..takeSide(3, false);
    await r.until(Phase.talk);
    r.e.leave(2);
    expect(r.s.turn!.playerId, 3);
    r.e.done(3);
    expect(r.s.turn!.playerId, 3); // A's reply was skipped too
    await r.until(Phase.result);
  });

  test('hats: one each, private until the end, three people', () async {
    final two = Robots(2, kind: TableKind.hat);
    expect(() => two.e.start(1), refuses('need_two'));
    final r = Robots(8, kind: TableKind.hat, pace: Pace.demo);
    r.e.start(1);
    final hats = [for (final x in r.s.seats) x.hat!.who];
    expect(hats.toSet(), hasLength(8));
    final mine = jsonEncode(r.e.view(1).toJson());
    expect(mine, contains(r.s.seats[0].hat!.wish));
    expect(mine, isNot(contains(r.s.seats[1].hat!.wish)));
    await r.until(Phase.think);
    await r.until(Phase.result);
    expect(r.e.view(1).seats[1].hat!.wish, r.s.seats[1].hat!.wish);
  });

  test(
    'a fixer table starts from the broken plan and keeps its shape',
    () async {
      final r = Robots(3, kind: TableKind.fixer);
      final b = brokenPlan();
      r.e.bringPlan(b.fix, b.topic);
      r.e.start(1);
      r.e
        ..crack(1, [2, 3])
        ..crack(2, [3]);
      expect(r.e.view(3).cracks, {'2': 1, '3': 2});
      expect(() => r.e.crack(1, [99]), refuses('wrong_phase'));
      await r.until(Phase.talk);
      await r.typed(2, 'Ask him what he does there');
      await r.until(Phase.make);
      expect(r.s.shape, PlanShape.steps);
      final box3 = r.s.pieces.firstWhere((p) => p.id == 3);
      r.e.put(1, box3.copyWith(text: 'Eat together first'));
      expect(b.fix.pieces[2].text, isNot('Eat together first'));
      expect(r.s.pieces.map((p) => p.id).toSet(), hasLength(r.s.pieces.length));
      await r.until(Phase.result);
      expect(r.s.fix!.score, 31);
      r.e.again(1);
      expect([r.s.fix, r.s.rules.kind], [null, TableKind.round]);
    },
  );

  test('a silent table only types', () async {
    final r = Robots(2, kind: TableKind.silent);
    r.s.rules.allowTyped = false;
    r.e.start(1);
    await r.until(Phase.talk);
    expect(() => r.e.askToSpeak(1), refuses('wrong_phase'));
    expect((await r.typed(1, 'Night owls lose marks')).text, contains('owls'));
  });

  test('a newcomer at an open table hears one turn before sitting', () async {
    final r = Robots(2);
    r.s.rules.open = true;
    r.e.start(1);
    await r.until(Phase.talk);
    r.sit(3);
    expect(r.e.view(3).guest, isTrue);
    expect(() => r.e.askToSpeak(3), refuses('no_seat'));
    await r.pass(3);
    expect(r.e.seatOf(3), isNull);
    await r.typed(1, 'Trade bananas');
    await r.pass(1);
    expect(r.e.seatOf(3), isNotNull);
    expect(r.e.view(3).guest, isFalse);

    // The host can look first, and say no.
    r.sit(4);
    r.e.sendOut(1, 4);
    expect(() => r.sit(4), throwsA(isA<TableException>()));
    await r.typed(2, 'Ask the monkey');
    await r.pass(1);
    expect(r.e.isHere(4), isFalse);
  });

  test('chairs move to the audience every ten minutes', () async {
    final r = Robots(8);
    r.s.rules.hosted = true;
    r.sit(9);
    r.e.start(1);
    await r.until(Phase.talk);
    r.e.askChair(9, 'I have a cat');
    r.s.chairMs = r.e.now() - 599000;
    await r.pass(0.25);
    expect(r.e.seatOf(9), isNull);
    r.s.chairMs = r.e.now() - 600000;
    await r.pass(0.25);
    expect(r.e.seatOf(9), isNotNull);
    expect(r.e.now() - r.s.chairMs!, lessThan(1000));
  });

  test('a relay hands a half made plan to the next table', () async {
    final a = Robots(3), b = Robots(3);
    for (final r in [a, b]) {
      r.e.start(1);
      await r.until(Phase.make);
    }
    a.e.put(
      1,
      PlanPiece(kind: PieceKind.step, text: 'Bananas', x: 10, y: 10),
    );
    a.e.ready(2);
    final (ha, hb) = (a.e.handOver(), b.e.handOver());
    a.e.takeOver(hb);
    b.e.takeOver(ha);
    expect(b.s.pieces.any((p) => p.text == 'Bananas'), isTrue);
    expect(a.s.pieces.any((p) => p.text == 'Bananas'), isFalse);
    expect(b.s.pieces.every((p) => p.chitId == null), isTrue);
    expect(a.s.seats.any((x) => x.ready), isFalse);
    expect(b.s.shape, ha.shape);
    // New boxes never take a number that is already used.
    b.e.put(1, PlanPiece(kind: PieceKind.step, text: 'More', x: 20, y: 20));
    final ids = [for (final p in b.s.pieces) p.id];
    expect(ids.toSet(), hasLength(ids.length));
  });

  test(
    'an audience pours, sends chits and gets chairs from the host',
    () async {
      final r = Robots(8);
      r.s.rules.hosted = true;
      r.sit(9);
      expect(r.e.view(9).guest, isTrue);
      r.e.start(1);
      await r.until(Phase.talk);
      r.e.typeTurn(2, ChitKind.idea, 'Trade bananas');
      await r.pass(0.25);
      for (var i = 1; i <= 8; i++) {
        if (i != 2) r.e.pour(i, r.s.turn!.id, 1);
        if (i == 7) r.e.pour(9, r.s.turn!.id, 5); // before the last chair pours
      }
      expect(r.s.chits.last.pours, 8);
      await r.pass(5);

      r.e.send(9, 'What does the cat want?');
      expect(() => r.e.send(9, 'And again'), refuses('limit_reached'));
      expect(r.e.view(2).sent, isEmpty);
      final sent = r.e.view(1).sent.single;
      expect(() => r.e.take(2, sent.id, true), refuses('host_only'));
      r.e.take(1, sent.id, true);
      expect(r.s.chits.last.authorId, 9);

      r.e.askChair(9, 'I have a cat');
      expect(r.e.view(1).guests.single.why, 'I have a cat');
      expect(r.e.view(3).guests.single.why, isNull);
      expect(() => r.e.giveChair(3, 9), refuses('host_only'));
      r.e.giveChair(1, 9);
      // The one who spoke most stands up, and there are still eight chairs.
      expect(r.e.seatOf(9), isNotNull);
      expect(r.e.view(2).guest, isTrue);
      expect(r.e.seatViews(), hasLength(8));
      r.e.removeChit(1, r.s.chits.last.id);
      expect(r.s.chits, hasLength(1));
      await r.until(Phase.result);
    },
  );
}
