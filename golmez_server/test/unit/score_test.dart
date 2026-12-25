import 'package:golmez_server/src/table/halls.dart';
import 'package:golmez_server/src/generated/protocol.dart';
import 'package:golmez_server/src/plan/to_text.dart';
import 'package:golmez_server/src/score/score.dart';
import 'package:test/test.dart';

void main() {
  test('warmth: the four examples of the Chits chapter', () {
    expect(warmth([5]), 67);
    expect(warmth([5, 4, 4, 2]), 63);
    expect(warmth([5, 5, 4, 4, 3, 2, 1]), 61);
    expect(warmth([]), 50);
  });

  test('seal: two thirds of the people present', () {
    expect(
      {
        for (final n in [2, 3, 4, 5, 6, 7, 8]) n: sealNeed(n),
      },
      {
        2: 2,
        3: 2,
        4: 3,
        5: 4,
        6: 4,
        7: 5,
        8: 6,
      },
    );
  });

  test('table sizes: the examples of the People chapter', () {
    expect(tableSizes(2), [2]);
    expect(tableSizes(9), [5, 4]);
    expect(tableSizes(17), [6, 6, 5]);
    expect(tableSizes(30), [8, 8, 7, 7]);
    expect(tableSizes(45), [8, 8, 8, 7, 7, 7]);
  });

  test('score: the Monkey Treaty earns 83 and two stars', () {
    expect(scoreOf(TopicSize.silly, [80, 75, 90, 85, 95, 60]), 83);
    expect([49, 50, 69, 70, 84, 85].map(starsOf), [0, 1, 1, 2, 2, 3]);
    for (final size in TopicSize.values) {
      expect(weightsOf(size).reduce((a, b) => a + b), 100);
    }
  });

  test('points: Riya earns 31', () {
    SeatState seat(int id) => SeatState(
      playerId: id,
      nickname: 'P$id',
      person: 1,
      joinedMs: 0,
      notes: [],
      pourChances: 4,
      poursMade: id == 1 ? 4 : 3,
    );
    ChitView chit(int id, int by, int warm, {int? on}) => ChitView(
      id: id,
      authorId: by,
      kind: ChitKind.idea,
      text: 'c$id',
      warmth: warm,
      buildOnId: on,
    );
    PlanPiece box(int id, int chitId) =>
        PlanPiece(id: id, kind: PieceKind.step, text: 'b', chitId: chitId);
    final riya = pointsFor(
      seats: [seat(1), seat(2)],
      chits: [
        chit(1, 1, 63),
        chit(2, 1, 58),
        chit(3, 1, 52),
        chit(4, 1, 40),
        chit(5, 2, 71, on: 1),
        chit(6, 2, 49, on: 1),
        chit(7, 1, 30, on: 2),
      ],
      pieces: [box(1, 1), box(2, 2), box(3, 5)],
    ).firstWhere((p) => p.playerId == 1);
    expect([riya.chits, riya.inPlan, riya.builds, riya.poured], [17, 10, 2, 2]);
    expect(riya.total, 31);
  });

  test('plan text: numbers stay the same in both reading orders', () {
    final pieces = [
      PlanPiece(id: 9, kind: PieceKind.title, text: 'The Monkey Treaty'),
      PlanPiece(id: 7, kind: PieceKind.question, text: 'Happy?', y: 20),
      PlanPiece(id: 3, kind: PieceKind.start, text: 'Cat gone', y: 5),
      PlanPiece(id: 4, kind: PieceKind.end, text: 'Shared cat', y: 80),
      PlanPiece(id: 5, kind: PieceKind.arrow, fromId: 7, toId: 4, label: 'yes'),
      PlanPiece(id: 6, kind: PieceKind.step, text: 'gone', removed: true),
    ];
    expect(planToText(PlanShape.flowchart, pieces), '''
SHAPE: flowchart
TITLE: The Monkey Treaty
[1] start: Cat gone
[2] question: Happy? | yes -> [3]
[3] end: Shared cat''');
    final back = planToText(PlanShape.flowchart, pieces, reversed: true);
    expect(back.split('\n')[2], '[3] end: Shared cat');
  });

  test('an honest share of the talk', () {
    expect(evenness([3, 3, 3]), 100);
    expect(evenness([6, 0, 0]), 33);
    expect(evenness([0, 0]), isNull);
  });
}
