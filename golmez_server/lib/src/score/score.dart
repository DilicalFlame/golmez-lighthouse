import 'dart:math';

import '../generated/protocol.dart';

/// Warmth of a chit, 0 to 100. Two imaginary neutral pours soften every
/// result, and from five pours up the highest and lowest are dropped.
int warmth(List<int> pours) {
  final r = [...pours]..sort();
  final kept = r.length >= 5 ? r.sublist(1, r.length - 1) : r;
  final mean = (kept.fold(0, (a, b) => a + b) + 6) / (kept.length + 2);
  return (25 * (mean - 1)).round();
}

/// Two thirds of the people present. Integers on purpose: 0.667 * 3 rounds up
/// to 3, and the rule is 2 of 3.
int sealNeed(int people) => (2 * people + 2) ~/ 3;

/// How many people sit at each table, differing by one at most.
List<int> tableSizes(int people) {
  final t = (people + 7) ~/ 8;
  return [for (var i = 0; i < t; i++) people ~/ t + (i < people % t ? 1 : 0)];
}

const _weights = {
  //                   works complete fair effort fresh risks
  TopicSize.silly: [15, 15, 10, 10, 35, 15],
  TopicSize.home: [25, 20, 20, 15, 10, 10],
  TopicSize.campus: [25, 20, 15, 20, 10, 10],
  TopicSize.world: [20, 20, 20, 10, 10, 20],
};

List<int> weightsOf(TopicSize size) => _weights[size]!;

/// Marks in the order works, complete, fair, effort, fresh, risks.
int scoreOf(TopicSize size, List<int> marks) {
  final w = weightsOf(size);
  var sum = 0;
  for (var i = 0; i < 6; i++) {
    sum += w[i] * marks[i];
  }
  return (sum / 100).round();
}

int starsOf(int score) => score >= 85
    ? 3
    : score >= 70
    ? 2
    : score >= 50
    ? 1
    : 0;

/// Personal points. Only the three warmest chits count, so talking more never
/// wins by itself.
List<PointsView> pointsFor({
  required List<SeatState> seats,
  required List<ChitView> chits,
  required List<PlanPiece> pieces,
}) {
  final used = {
    for (final p in pieces)
      if (!p.removed) ?p.chitId,
  };
  final byId = {for (final c in chits) c.id: c};
  final out = <PointsView>[];
  for (final s in seats) {
    final mine = chits.where((c) => c.authorId == s.playerId).toList();
    final warm = [for (final c in mine) c.warmth ?? 0]..sort((a, b) => b - a);
    final top = warm.take(3).toList();
    final a = top.fold(0, (sum, w) => sum + (w / 10).round());
    final b = 5 * min<int>(3, mine.where((c) => used.contains(c.id)).length);
    final built = chits.where((c) {
      final parent = byId[c.buildOnId];
      return parent != null &&
          parent.authorId == s.playerId &&
          c.authorId != s.playerId &&
          (c.warmth ?? 0) >= 50;
    }).length;
    final d = s.pourChances > 0 && s.poursMade == s.pourChances ? 2 : 0;
    out.add(
      PointsView(
        playerId: s.playerId,
        chits: a,
        chitWarmths: top,
        inPlan: b,
        builds: 2 * min<int>(3, built),
        poured: d,
        total: a + b + 2 * min<int>(3, built) + d,
        title: '',
      ),
    );
  }
  out.sort((x, y) => y.total - x.total);
  for (final p in out) {
    p.voice = p.total > 0 && p.total == out.first.total;
  }
  _giveTitles(out, chits, seats);
  return out;
}

/// One kind title each, given to whoever fits it best.
void _giveTitles(
  List<PointsView> points,
  List<ChitView> chits,
  List<SeatState> seats,
) {
  int count(int id, bool Function(ChitView) f) =>
      chits.where((c) => c.authorId == id && f(c)).length;
  final tests = <String, int Function(PointsView)>{
    'Builder': (p) => count(p.playerId, (c) => c.buildOnId != null),
    'Trader': (p) => p.inPlan,
    'Sharp eye': (p) => count(p.playerId, (c) => c.kind == ChitKind.problem),
    'Wild card': (p) => count(p.playerId, (c) => (c.warmth ?? 50) < 50),
    'Good ear': (p) =>
        seats.firstWhere((s) => s.playerId == p.playerId).poursMade,
  };
  for (final t in tests.entries) {
    final open = points.where((p) => p.title.isEmpty).toList();
    if (open.isEmpty) return;
    final best = open.reduce((a, b) => t.value(b) > t.value(a) ? b : a);
    if (t.value(best) > 0) best.title = t.key;
  }
  for (final p in points) {
    if (p.title.isEmpty) p.title = 'Good company';
  }
}
