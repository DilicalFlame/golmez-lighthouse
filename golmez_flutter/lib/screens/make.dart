import 'dart:math';
import 'dart:ui' show PointerDeviceKind;

import 'package:golmez_client/golmez_client.dart';

import '../client.dart';
import '../kit/kit.dart';
import '../table/link.dart';
import 'arrive.dart';
import 'table_page.dart';
import 'talk.dart';

const shapes = {
  PlanShape.flowchart: (
    FontAwesomeIcons.diagramProject,
    'Flowchart',
    'If this then that',
  ),
  PlanShape.steps: (FontAwesomeIcons.listOl, 'Steps', 'Do it in order'),
  PlanShape.speech: (FontAwesomeIcons.bullhorn, 'Speech', 'Say it out loud'),
  PlanShape.invention: (FontAwesomeIcons.penRuler, 'Invention', 'Draw a thing'),
  PlanShape.poster: (FontAwesomeIcons.image, 'Poster', 'One big message'),
  PlanShape.scene: (FontAwesomeIcons.masksTheater, 'Scene', 'Act it out'),
};

bool isBox(PlanPiece p) => switch (p.kind) {
  PieceKind.start ||
  PieceKind.step ||
  PieceKind.question ||
  PieceKind.end ||
  PieceKind.line ||
  PieceKind.pin => true,
  _ => false,
};

/// Boxes from top to bottom, then left to right: the numbers the owl uses.
List<PlanPiece> numbered(List<PlanPiece> pieces) =>
    pieces.where((p) => !p.removed && isBox(p)).toList()..sort((a, b) {
      final y = a.y.compareTo(b.y), x = y != 0 ? y : a.x.compareTo(b.x);
      return x != 0 ? x : a.id - b.id;
    });

String titleOf(List<PlanPiece> pieces) =>
    pieces.where((p) => p.kind == PieceKind.title).firstOrNull?.text ??
    'Our plan';

double _whole(TableView v) => (v.endsMs! - v.startedMs) / 1000;

// ------------------------------------------------------------------ choose

/// One thing to vote for, with a dot for every vote.
class Ballot extends StatelessWidget {
  const Ballot(
    this.icon,
    this.name,
    this.what, {
    super.key,
    required this.votes,
    required this.mine,
    required this.onTap,
  });
  final FaIconData icon;
  final String name, what;
  final int votes;
  final bool mine;
  final Future<void> Function() onTap;

  @override
  Widget build(BuildContext context) => Pan(
    color: mine ? h400 : c050,
    selected: mine,
    label: '$name. $what. $votes votes',
    onTap: onTap,
    pad: const EdgeInsets.fromLTRB(1, 3, 1, 1.6),
    child: Builder(
      builder: (context) => Column(
        spacing: 1.2 * context.u,
        children: [
          Pic(icon, 10),
          Tx.al(name, F.bd),
          Tx(what, F.cap, w: 700, color: h800),
          SizedBox(
            height: 2.4 * context.u,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 0.6 * context.u,
              children: [
                for (var i = 0; i < votes; i++)
                  CircleAvatar(
                    radius: 0.9 * context.u,
                    backgroundColor: context.c.j600,
                  ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

/// How the vote stands, in words.
String shapeStand(TableView v) {
  final most = v.shapeVotes.values.fold(0, max);
  if (most == 0) return 'TAP ONE';
  final top = shapes.entries.where((e) => v.shapeVotes[e.key.name] == most);
  return top.length > 1
      ? 'EQUAL SO FAR'
      : '${top.single.value.$2.toUpperCase()} LEADS, '
            '$most OF ${v.seats.length}';
}

class ShapePage extends StatelessWidget {
  const ShapePage(this.v, {super.key});
  final TableView v;
  @override
  Widget build(BuildContext context) {
    final tied = v.tied;
    final all = [
      for (final e in shapes.entries)
        if (tied == null || tied.contains(e.key)) e,
    ];
    return Page56(
      sky: Sky.sunset,
      head: Clock(
        tied == null ? 'CHOOSE' : 'CHOOSE AGAIN',
        v.secondsLeft(v.endsMs),
        _whole(v),
        right: StopBtn(v),
      ),
      children: [
        Mid(
          tied == null ? 'What shall we make?' : 'It is equal between these',
          F.md,
          slab: true,
        ),
        const Gap(2),
        for (var r = 0; r < all.length; r += 2)
          Builder(
            builder: (context) => Padding(
              padding: EdgeInsets.only(bottom: 1.2 * context.u),
              child: Row(
                spacing: 2 * context.u,
                children: [
                  for (final e in all.skip(r).take(2))
                    Expanded(
                      child: Ballot(
                        e.value.$1,
                        e.value.$2,
                        e.value.$3,
                        votes: v.shapeVotes[e.key.name] ?? 0,
                        mine: v.myShape == e.key,
                        onTap: () =>
                            client.plan.chooseShape(v.sittingId, e.key),
                      ),
                    ),
                ],
              ),
            ),
          ),
        if (tied != null) ...[
          const Gap(2),
          const Mid('If it is equal again, a coin decides.', F.sm, w: 700),
        ],
      ],
      foot: [Btn(shapeStand(v), null)],
    );
  }
}

// ------------------------------------------------------------------ the page

/// The plan on dotted paper. Read only unless callbacks are given. Places are
/// percentages, so every screen shows the same drawing at its own size.
class PlanCanvas extends StatelessWidget {
  const PlanCanvas({
    super.key,
    required this.shape,
    required this.pieces,
    this.size = F.sm,
    this.boxW = 21,
    this.names = const {},
    this.holds = const [],
    this.hands = const {},
    this.me,
    this.picked,
    this.live = const [],
    this.shift,
    this.onTap,
    this.onDrag,
    this.onDrop,
  });
  final PlanShape shape;
  final List<PlanPiece> pieces;
  final double size, boxW;
  final Map<int, String> names;
  final List<Hold> holds;
  final Map<int, Hand> hands;
  final int? me, picked;
  final List<double> live; // the line being drawn now
  final (int, double, double)? shift; // the box under my finger
  final void Function(PlanPiece)? onTap;
  final void Function(PlanPiece, double dx, double dy)? onDrag;
  final void Function(PlanPiece)? onDrop;

  (double, double) _spot(PlanPiece p) {
    if (shift case (final id, final x, final y) when id == p.id) return (x, y);
    for (final h in hands.values) {
      if (h.pieceId == p.id &&
          holds.any((o) => o.pieceId == p.id && o.playerId == h.playerId)) {
        return (h.x, h.y);
      }
    }
    return (p.x, p.y);
  }

  @override
  Widget build(BuildContext context) => Pan(
    child: LayoutBuilder(
      builder: (context, box) {
        final u = context.u, w = box.maxWidth, h = box.maxHeight;
        final boxes = numbered(pieces);
        final spots = {for (final p in boxes) p.id: _spot(p)};
        final bw = boxW * u;
        // Keeps a box whole inside the paper.
        Offset centre(PlanPiece p) {
          final (x, y) = spots[p.id]!;
          final half = p.kind == PieceKind.pin ? 3 * u : bw / 2;
          return Offset(
            half + x / 100 * (w - 2 * half),
            4 * u + y / 100 * (h - 8 * u),
          );
        }

        return ClipRRect(
          borderRadius: BorderRadius.circular(2.5 * u),
          child: Stack(
            clipBehavior: Clip.hardEdge,
            children: [
              Positioned.fill(
                child: CustomPaint(
                  painter: _PagePainter(
                    u: u,
                    ink: context.c,
                    strokes: [
                      for (final p in pieces)
                        if (p.kind == PieceKind.stroke && !p.removed)
                          (p.points!, p.pen),
                      if (live.length > 3) (live, 0),
                    ],
                    arrows: [
                      for (final a in pieces)
                        if (a.kind == PieceKind.arrow &&
                            !a.removed &&
                            spots.containsKey(a.fromId) &&
                            spots.containsKey(a.toId))
                          (
                            centre(boxes.firstWhere((b) => b.id == a.fromId)),
                            centre(boxes.firstWhere((b) => b.id == a.toId)),
                          ),
                    ],
                    half: Offset(bw / 2 + 0.6 * u, size * 0.62 * u),
                  ),
                ),
              ),
              for (final a in pieces)
                if (a.kind == PieceKind.arrow &&
                    !a.removed &&
                    (a.label ?? '').isNotEmpty &&
                    spots.containsKey(a.fromId) &&
                    spots.containsKey(a.toId))
                  _put(
                    (centre(boxes.firstWhere((b) => b.id == a.fromId)) +
                                centre(
                                  boxes.firstWhere((b) => b.id == a.toId),
                                )) /
                            2 +
                        Offset(2.6 * u, 0),
                    Tx(a.label!, size * 0.87, color: context.c.j600),
                  ),
              for (final (i, p) in boxes.indexed)
                _put(
                  centre(p),
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: onTap == null ? null : () => onTap!(p),
                    onPanUpdate: onDrag == null
                        ? null
                        : (d) => onDrag!(
                            p,
                            d.delta.dx / (w - bw) * 100,
                            d.delta.dy / (h - 8 * u) * 100,
                          ),
                    onPanEnd: onDrop == null ? null : (_) => onDrop!(p),
                    child: Semantics(
                      button: onTap != null,
                      label: 'Box ${i + 1}, ${p.kind.name}: ${p.text ?? ''}',
                      excludeSemantics: true,
                      child: p.kind == PieceKind.pin
                          ? Plate('${i + 1}', gold: true, size: size)
                          : _Box(
                              p,
                              bw,
                              size,
                              held: _holder(p),
                              picked: picked == p.id,
                            ),
                    ),
                  ),
                ),
              for (final h2 in hands.values)
                if (h2.playerId != me && names.containsKey(h2.playerId))
                  Positioned(
                    left: h2.x / 100 * w,
                    top: 4 * u + h2.y / 100 * (h - 8 * u) + 4 * u,
                    child: IgnorePointer(
                      child: Plate(
                        names[h2.playerId]!,
                        gold: true,
                        size: F.tiny,
                      ),
                    ),
                  ),
            ],
          ),
        );
      },
    ),
  );

  String? _holder(PlanPiece p) {
    final h = holds
        .where((h) => h.pieceId == p.id && h.playerId != me)
        .firstOrNull;
    return h == null ? null : names[h.playerId] ?? 'A friend';
  }

  Widget _put(Offset at, Widget child) => Positioned(
    left: at.dx,
    top: at.dy,
    child: FractionalTranslation(
      translation: const Offset(-0.5, -0.5),
      child: child,
    ),
  );
}

class _Box extends StatelessWidget {
  const _Box(this.p, this.w, this.size, {this.held, this.picked = false});
  final PlanPiece p;
  final double w, size;
  final String? held;
  final bool picked;
  @override
  Widget build(BuildContext context) {
    final u = context.u, c = context.c;
    final color = switch (p.kind) {
      PieceKind.start => h400,
      PieceKind.question => c.j200,
      PieceKind.end => h200,
      _ => c050,
    };
    return CustomPaint(
      painter: _BoxPainter(
        color,
        held != null || picked ? h400 : c.n900,
        c.n900,
        p.kind == PieceKind.question,
        u,
        held != null || picked,
      ),
      child: Container(
        width: w,
        constraints: BoxConstraints(minHeight: size * 1.05 * u),
        padding: EdgeInsets.symmetric(
          horizontal: (p.kind == PieceKind.question ? 2.6 : 1.3) * u,
          vertical: 0.9 * u,
        ),
        alignment: Alignment.center,
        child: Tx(
          p.text ?? '',
          size,
          color: c.n800,
          align: TextAlign.center,
          height: 1.1,
        ),
      ),
    );
  }
}

class _BoxPainter extends CustomPainter {
  _BoxPainter(this.fill, this.ring, this.edge, this.six, this.u, this.lit);
  final Color fill, ring, edge;
  final bool six, lit;
  final double u;
  @override
  void paint(Canvas canvas, Size s) {
    Path shape(double grow, double drop) {
      final r = Rect.fromLTRB(
        -grow,
        -grow,
        s.width + grow,
        s.height + grow + drop,
      );
      if (!six) {
        return Path()..addRRect(
          RRect.fromRectAndRadius(r, Radius.circular(1.1 * u + grow)),
        );
      }
      final k = 2.8 * u;
      return Path()..addPolygon([
        r.centerLeft,
        Offset(r.left + k, r.top),
        Offset(r.right - k, r.top),
        r.centerRight,
        Offset(r.right - k, r.bottom),
        Offset(r.left + k, r.bottom),
      ], true);
    }

    if (lit) canvas.drawPath(shape(1.1 * u, 0.6 * u), Paint()..color = ring);
    canvas
      ..drawPath(shape(0.5 * u, 0.6 * u), Paint()..color = edge)
      ..drawPath(shape(0, 0), Paint()..color = fill);
  }

  @override
  bool shouldRepaint(_BoxPainter old) => true;
}

class _PagePainter extends CustomPainter {
  _PagePainter({
    required this.u,
    required this.ink,
    required this.strokes,
    required this.arrows,
    required this.half,
  });
  final double u;
  final SkyColors ink;
  final List<(List<double>, int)> strokes;
  final List<(Offset, Offset)> arrows;
  final Offset half;

  @override
  void paint(Canvas canvas, Size s) {
    final dot = Paint()..color = c200;
    for (var x = 3 * u; x < s.width; x += 4 * u) {
      for (var y = 3 * u; y < s.height; y += 4 * u) {
        canvas.drawCircle(Offset(x, y), 0.18 * u, dot);
      }
    }
    for (final (points, pen) in strokes) {
      final path = Path();
      for (var i = 0; i + 1 < points.length; i += 2) {
        final x = points[i] / 100 * s.width, y = points[i + 1] / 100 * s.height;
        i == 0 ? path.moveTo(x, y) : path.lineTo(x, y);
      }
      canvas.drawPath(
        path,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round
          ..strokeWidth = 0.9 * u
          ..color = [ink.n800, h600, ink.j400, ink.j600][pen % 4],
      );
    }
    for (final (from, to) in arrows) {
      final d = to - from;
      if (d.distance < 1) continue;
      // Leaves and arrives at the edge of a box, not at its middle.
      double cut(Offset dir) => min(
        dir.dx == 0 ? 1e9 : (half.dx / dir.dx).abs(),
        dir.dy == 0 ? 1e9 : (half.dy / dir.dy).abs(),
      );
      final n = d / d.distance, k = cut(n);
      if (d.distance < 2 * k + 2) continue;
      final a = from + n * k, b = to - n * (k + 0.4 * u);
      final side = Offset(-n.dy, n.dx), back = b - n * 2.2 * u;
      canvas.drawLine(
        a,
        back,
        Paint()
          ..color = h600
          ..strokeWidth = 0.5 * u
          ..strokeCap = StrokeCap.round,
      );
      canvas.drawPath(
        Path()
          ..addPolygon([b, back + side * 1.1 * u, back - side * 1.1 * u], true),
        Paint()..color = h600,
      );
    }
  }

  @override
  bool shouldRepaint(_PagePainter old) => true;
}

// ------------------------------------------------------------------ making

class MakePage extends StatefulWidget {
  const MakePage(this.v, this.hands, {super.key, this.list = false});
  final TableView v;
  final bool list;
  final Map<int, Hand> hands;
  @override
  State<MakePage> createState() => _MakePageState();
}

enum _Tool { hand, arrow, pen, pin }

class _MakePageState extends State<MakePage> {
  _Tool _tool = _Tool.hand;
  int? _from;
  (int, double, double)? _shift;
  bool _held = false;
  int _sent = 0;
  List<double> _live = [];
  int _pen = 0;
  late bool _list = widget.list; // the flowchart read as a list

  TableView get v => widget.v;
  int get id => v.sittingId;
  bool get _draws => v.shape == PlanShape.invention;
  bool get _flows => v.shape == PlanShape.flowchart;

  Future<void> _safely(Future<void> Function() f) async {
    try {
      await f();
    } catch (e) {
      if (mounted) toast(sheetContext(context), wordsFor(e));
    }
  }

  void _drag(PlanPiece p, double dx, double dy) {
    final (_, x, y) = _shift ?? (p.id, p.x, p.y);
    if (_shift == null) {
      _held = false;
      _safely(() async {
        try {
          await client.plan.hold(id, p.id);
          _held = true;
        } catch (_) {
          if (mounted) setState(() => _shift = null);
          rethrow;
        }
      });
    }
    setState(
      () => _shift = (p.id, (x + dx).clamp(0, 100), (y + dy).clamp(0, 100)),
    );
    final now = DateTime.now().millisecondsSinceEpoch;
    if (_held && now - _sent > 80) {
      _sent = now;
      client.plan.move(id, p.id, _shift!.$2, _shift!.$3).ignore();
    }
  }

  Future<void> _drop(PlanPiece p) => _safely(() async {
    final s = _shift;
    if (s == null) return;
    try {
      // The newest version: someone may have changed its words meanwhile.
      final now = v.pieces.where((q) => q.id == p.id).firstOrNull ?? p;
      await client.plan.put(id, now.copyWith(x: s.$2, y: s.$3));
    } finally {
      if (mounted) setState(() => _shift = null);
    }
  });

  Future<void> _tapBox(PlanPiece p) async {
    if (_tool != _Tool.arrow) return pieceSheet(context, v, p);
    if (_from == null || _from == p.id) {
      setState(() => _from = _from == null ? p.id : null);
      return;
    }
    final from = v.pieces.where((q) => q.id == _from).firstOrNull;
    setState(() {
      _from = null;
      _tool = _Tool.hand;
    });
    String? label;
    if (from?.kind == PieceKind.question) {
      final out = v.pieces.where((a) => a.fromId == from!.id).length;
      label = out == 0 ? 'yes' : 'no';
    }
    await _safely(
      () => client.plan.put(
        id,
        PlanPiece(
          kind: PieceKind.arrow,
          fromId: from?.id,
          toId: p.id,
          label: label,
        ),
      ),
    );
  }

  void _toolTo(_Tool t) => setState(() {
    _tool = _tool == t ? _Tool.hand : t;
    _from = null;
  });

  @override
  Widget build(BuildContext context) {
    final ready = v.seats.where((s) => s.ready).length;
    final page = (_flows && !_list) || _draws;
    return Page56(
      sky: Sky.sunset,
      scroll: false,
      side: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Round(
            54,
            cx: 23.5,
            r: 13,
            ring: 18,
            face: 4,
            seats: sitters(v.seats),
            onTap: (i) => chairSheet(context, v, v.seats[i]),
          ),
          if (v.chits.isNotEmpty) const Sc('On the table'),
          for (final c in v.chits.reversed)
            Builder(
              builder: (context) =>
                  ChitRow(c, v.by(c), onTap: () => chitSheet(context, v, c)),
            ),
        ],
      ),
      head: Clock(
        'MAKE',
        v.secondsLeft(v.endsMs),
        _whole(v),
        right: StopBtn(v),
      ),
      children: [
        Builder(
          builder: (context) => Tap(
            onTap: () => titleSheet(context, v),
            label: 'Title: ${titleOf(v.pieces)}. Tap to change',
            builder: (context, _) => Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 1.4 * context.u,
              children: [
                Flexible(child: Tx.al(titleOf(v.pieces), F.md, lines: 1)),
                Ic(FontAwesomeIcons.pen, F.cap, color: context.soft),
              ],
            ),
          ),
        ),
        if (v.notYetReason != null) ...[
          const Gap(1),
          Note('Someone said: ${v.notYetReason}', icon: FontAwesomeIcons.route),
        ],
        if (looseChits(v).isNotEmpty) _Loose(v) else const Gap(1),
        Expanded(child: page ? _canvas() : _Lines(v)),
        if (_tool == _Tool.arrow)
          Mid(
            _from == null
                ? 'Tap the box it starts from'
                : 'Now the box it goes to',
            F.sm,
          )
        else if (_tool == _Tool.pin)
          const Mid('Tap where the pin goes', F.sm),
        const Gap(1),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            if (_flows) ...[
              Builder(
                builder: (context) => RoundBtn(
                  FontAwesomeIcons.plus,
                  'Add a box',
                  () => addSheet(context, v),
                ),
              ),
              if (!_list)
                RoundBtn(
                  FontAwesomeIcons.arrowRight,
                  'Draw an arrow',
                  () => _toolTo(_Tool.arrow),
                  on: _tool == _Tool.arrow,
                ),
            ],
            if (_flows && _tool != _Tool.pen)
              RoundBtn(
                _list
                    ? FontAwesomeIcons.diagramProject
                    : FontAwesomeIcons.listUl,
                _list ? 'See it as a drawing' : 'See it as a list',
                () => setState(() {
                  _list = !_list;
                  _tool = _Tool.hand;
                  _from = null;
                }),
              ),
            if (page)
              RoundBtn(FontAwesomeIcons.pen, 'Draw', () {
                if (_tool == _Tool.pen) _pen = (_pen + 1) % 4;
                setState(() => _tool = _Tool.pen);
              }, on: _tool == _Tool.pen),
            if (_draws)
              RoundBtn(
                FontAwesomeIcons.mapPin,
                'Add a pin',
                () => _toolTo(_Tool.pin),
                on: _tool == _Tool.pin,
              ),
            if (_tool == _Tool.pen)
              RoundBtn(
                FontAwesomeIcons.hand,
                'Stop drawing',
                () => _toolTo(_Tool.pen),
              ),
            if (!page && !_flows)
              Builder(
                builder: (context) => RoundBtn(
                  FontAwesomeIcons.plus,
                  'Add a line',
                  () => addSheet(context, v),
                ),
              ),
            RoundBtn(
              FontAwesomeIcons.rotateLeft,
              'Take back my last change',
              () => client.plan.undo(id),
            ),
            Builder(
              builder: (context) => RoundBtn(
                FontAwesomeIcons.inbox,
                'Everything we said',
                () => traySheet(context, v),
              ),
            ),
          ],
        ),
      ],
      foot: [
        v.me!.ready
            ? Btn('$ready OF ${v.seats.length} READY', null)
            : Btn('READ IT TOGETHER', () => client.sitting.ready(id, true)),
      ],
    );
  }

  Widget _canvas() {
    final canvas = PlanCanvas(
      shape: v.shape!,
      pieces: v.pieces,
      names: {for (final s in v.seats) s.playerId: s.nickname},
      holds: v.holds,
      hands: widget.hands,
      me: v.meId,
      picked: _from,
      shift: _shift,
      live: _live,
      onTap: _tapBox,
      onDrag: _tool == _Tool.hand ? _drag : null,
      onDrop: _drop,
    );
    final empty =
        numbered(v.pieces).isEmpty &&
        !v.pieces.any((p) => p.kind == PieceKind.stroke) &&
        _live.isEmpty;
    return LayoutBuilder(
      builder: (context, box) {
        List<double> at(Offset o) => [
          (o.dx / box.maxWidth * 100).clamp(0, 100).toDouble(),
          (o.dy / box.maxHeight * 100).clamp(0, 100).toDouble(),
        ];
        return Stack(
          children: [
            Positioned.fill(child: canvas),
            if (empty)
              Center(
                child: IgnorePointer(
                  child: SizedBox(
                    width: 36 * context.u,
                    child: Tx(
                      _draws
                          ? 'Pick the pen and draw it. Then add pins.'
                          : 'Tap an idea above, or press +',
                      F.bd,
                      align: TextAlign.center,
                      color: context.slate,
                    ),
                  ),
                ),
              ),
            if (_tool == _Tool.pen)
              Positioned.fill(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onPanStart: (d) =>
                      setState(() => _live = at(d.localPosition)),
                  onPanUpdate: (d) {
                    if (_live.length < 598) {
                      setState(
                        () => _live = [..._live, ...at(d.localPosition)],
                      );
                    }
                  },
                  onPanEnd: (_) => _safely(() async {
                    final points = _live;
                    try {
                      if (points.length > 3) {
                        await client.plan.put(
                          id,
                          PlanPiece(
                            kind: PieceKind.stroke,
                            points: points,
                            pen: _pen,
                          ),
                        );
                      }
                    } finally {
                      if (mounted) setState(() => _live = []);
                    }
                  }),
                ),
              ),
            if (_tool == _Tool.pin)
              Positioned.fill(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTapUp: (d) {
                    final p = at(d.localPosition);
                    setState(() => _tool = _Tool.hand);
                    pinSheet(context, v, p[0], p[1]);
                  },
                ),
              ),
          ],
        );
      },
    );
  }
}

/// Steps, speech, poster and scene are all lines in an order.
class _Lines extends StatelessWidget {
  const _Lines(this.v);
  final TableView v;

  /// Where the arrows of a flowchart lead from [p].
  String _then(List<PlanPiece> lines, PlanPiece p) => [
    for (final a in v.pieces)
      if (a.kind == PieceKind.arrow && !a.removed && a.fromId == p.id)
        if (lines.indexWhere((q) => q.id == a.toId) case final i when i >= 0)
          '${a.label == null ? 'then' : '${a.label}:'} ${i + 1}',
  ].join(', ');

  @override
  Widget build(BuildContext context) {
    final lines = numbered(v.pieces);
    return Roll(
      pad: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (v.shape == PlanShape.poster) ...[
            PosterArt(lines),
            const Gap(2),
          ],
          if (lines.isEmpty)
            Note(switch (v.shape) {
              PlanShape.speech =>
                'Who are you talking to? Start with one true sentence.',
              PlanShape.poster =>
                'Two or three words, very big. Then one small line.',
              PlanShape.scene =>
                'Where are we, and who speaks first? “Papa: So who is this friend?”',
              _ => 'What happens first? Say who does it.',
            }),
          for (final (i, p) in lines.indexed)
            Pan(
              onTap: () => pieceSheet(context, v, p),
              label: 'Line ${i + 1}: ${p.text}. ${_then(lines, p)}',
              pad: const EdgeInsets.fromLTRB(2, 2, 3, 2),
              child: Row(
                spacing: 2 * context.u,
                children: [
                  CircleAvatar(
                    radius: 3 * context.u,
                    backgroundColor: context.c.j800,
                    child: Tx.al('${i + 1}', F.bd, color: context.c.s400),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Tx(p.text ?? '', F.sm, color: context.c.n800),
                        if (_then(lines, p) case final next
                            when next.isNotEmpty)
                          Tx(next, F.cap, w: 700, color: context.slate),
                      ],
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class PosterArt extends StatelessWidget {
  const PosterArt(this.lines, {super.key});
  final List<PlanPiece> lines;
  @override
  Widget build(BuildContext context) => Pan(
    color: brand.j600,
    pad: const EdgeInsets.all(3),
    child: Column(
      spacing: 2 * context.u,
      children: [
        for (final (i, p) in lines.take(3).indexed) ...[
          if (i == 1)
            Art(
              20,
              16,
              (p) => p
                ..circle(10, 8, 8, h400)
                ..chai(10, 13.6, 5, 5),
            ),
          if (i < 2)
            Shout((p.text ?? '').toUpperCase(), 12, color: i == 0 ? c050 : h400)
          else
            Tx(p.text ?? '', F.sm, color: c050, align: TextAlign.center),
        ],
        if (lines.isEmpty) const Gap(24),
      ],
    ),
  );
}

Future<void> titleSheet(BuildContext context, TableView v) {
  final p = v.pieces.firstWhere((p) => p.kind == PieceKind.title);
  return sheet(
    context,
    (context) => [
      const Mid('Name the plan', F.ti, slab: true),
      const Gap(3),
      LineEdit(
        start: p.text == 'Our plan' ? '' : p.text!,
        max: 60,
        hint: 'The Monkey Treaty',
        save: 'NAME IT',
        onSave: (t) => client.plan.put(v.sittingId, p.copyWith(text: t)),
      ),
    ],
  );
}

class LineEdit extends StatefulWidget {
  const LineEdit({
    super.key,
    required this.start,
    required this.save,
    required this.onSave,
    this.max = 120,
    this.hint = '',
  });
  final String start, save, hint;
  final int max;
  final Future<void> Function(String) onSave;
  @override
  State<LineEdit> createState() => _LineEditState();
}

class _LineEditState extends State<LineEdit> {
  late final _text = TextEditingController(text: widget.start);
  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: 2 * context.u,
    children: [
      Field(_text, max: widget.max, lines: 2, hint: widget.hint, focus: true),
      ListenableBuilder(
        listenable: _text,
        builder: (context, _) => Btn(
          widget.save,
          _text.text.trim().isEmpty
              ? null
              : () async {
                  await widget.onSave(_text.text);
                  if (context.mounted) shut(context);
                },
        ),
      ),
    ],
  );
}

/// A free place for the next piece: down the middle, then beside it.
(double, double) _nextSpot(TableView v) {
  final boxes = numbered(v.pieces);
  if (v.shape == PlanShape.flowchart || v.shape == PlanShape.invention) {
    for (final x in const [50.0, 8.0, 92.0]) {
      for (var y = 4.0; y <= 98; y += 17) {
        if (boxes.every(
          (b) => (b.x - x).abs() >= 40 || (b.y - y).abs() >= 13,
        )) {
          return (x, y);
        }
      }
    }
    return (50, 50);
  }
  return (0, boxes.isEmpty ? 4 : min(99, boxes.last.y + 4.5));
}

/// What was said and is not on the board yet, warmest first.
List<ChitView> looseChits(TableView v) {
  final used = {for (final p in v.pieces) ?p.chitId};
  return v.chits.where((c) => !used.contains(c.id)).toList()
    ..sort((a, b) => (b.warmth ?? 0) - (a.warmth ?? 0));
}

Future<void> _place(TableView v, ChitView c, [PieceKind? kind]) {
  final (x, y) = _nextSpot(v);
  return client.plan.put(
    v.sittingId,
    PlanPiece(
      kind:
          kind ??
          switch (v.shape) {
            PlanShape.flowchart => PieceKind.step,
            PlanShape.invention => PieceKind.pin,
            _ => PieceKind.line,
          },
      text: c.text,
      x: x,
      y: y,
      chitId: c.id,
    ),
  );
}

/// Every chit of the talk lies here until somebody puts it on the board.
class _Loose extends StatelessWidget {
  const _Loose(this.v);
  final TableView v;
  @override
  Widget build(BuildContext context) => SizedBox(
    height: 12.5 * context.u,
    child: ScrollConfiguration(
      behavior: ScrollConfiguration.of(
        context,
      ).copyWith(dragDevices: PointerDeviceKind.values.toSet()),
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(vertical: 1 * context.u),
        children: [
          for (final (i, c) in looseChits(v).indexed)
            Padding(
              key: ValueKey(c.id),
              padding: EdgeInsets.only(right: 1.8 * context.u),
              child: Semantics(
                button: true,
                label: '${c.text}. Put it on the board',
                excludeSemantics: true,
                child: Chit(
                  c.text.length > 46 ? '${c.text.substring(0, 45)}…' : c.text,
                  w: 27,
                  h: 9.6,
                  size: F.cap,
                  turn: i.isEven ? -1.5 : 1.5,
                  color: [c050, h100, context.c.j100][i % 3],
                  onTap: () => _place(v, c),
                ),
              ),
            ),
        ],
      ),
    ),
  );
}

Future<void> addSheet(BuildContext context, TableView v) =>
    sheet(context, (context) => [_Add(v)]);

class _Add extends StatefulWidget {
  const _Add(this.v);
  final TableView v;
  @override
  State<_Add> createState() => _AddState();
}

class _AddState extends State<_Add> {
  late PieceKind _kind = widget.v.shape != PlanShape.flowchart
      ? PieceKind.line
      : numbered(widget.v.pieces).isEmpty
      ? PieceKind.start
      : PieceKind.step;

  Future<void> _put(String text) {
    final (x, y) = _nextSpot(widget.v);
    return client.plan.put(
      widget.v.sittingId,
      PlanPiece(kind: _kind, text: text, x: x, y: y),
    );
  }

  @override
  Widget build(BuildContext context) {
    final flow = widget.v.shape == PlanShape.flowchart;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Mid(flow ? 'Add a box' : 'Add a line', F.ti, slab: true),
        const Gap(3),
        if (flow) ...[
          Chips(
            const {
              PieceKind.start: 'Start',
              PieceKind.step: 'Step',
              PieceKind.question: 'Question',
              PieceKind.end: 'End',
            },
            (k) => k == _kind,
            (k) => setState(() => _kind = k),
          ),
          const Gap(2),
        ],
        LineEdit(
          start: '',
          save: 'PLACE IT',
          hint: 'Bring his favourite: small ones',
          onSave: _put,
        ),
        if (looseChits(widget.v).isNotEmpty) const Sc('Or something we said'),
        for (final c in looseChits(widget.v))
          ChitRow(
            c,
            widget.v.by(c),
            onTap: () async {
              await _place(widget.v, c, _kind);
              if (context.mounted) shut(context);
            },
          ),
      ],
    );
  }
}

Future<void> pinSheet(BuildContext context, TableView v, double x, double y) =>
    sheet(
      context,
      (context) => [
        const Mid('What does this part do?', F.ti, slab: true),
        const Gap(3),
        LineEdit(
          start: '',
          save: 'ADD THE PIN',
          hint: 'Press twice: sends a silent alert',
          onSave: (t) => client.plan.put(
            v.sittingId,
            PlanPiece(kind: PieceKind.pin, text: t, x: x, y: y),
          ),
        ),
      ],
    );

Future<void> pieceSheet(BuildContext context, TableView v, PlanPiece p) {
  final held = v.holds
      .where((h) => h.pieceId == p.id && h.playerId != v.meId)
      .firstOrNull;
  final chit = v.chit(p.chitId);
  final arrows = v.pieces.where(
    (a) => a.kind == PieceKind.arrow && a.fromId == p.id,
  );
  return sheet(context, (context) {
    Future<void> then(Future<void> f) async {
      await f;
      if (context.mounted) shut(context);
    }

    return [
      if (held != null)
        Note('${v.nameOf(held.playerId)} is moving this box.')
      else ...[
        const Mid('Change it', F.ti, slab: true),
        const Gap(3),
        LineEdit(
          start: p.text ?? '',
          save: 'SAVE',
          onSave: (t) => client.plan.put(v.sittingId, p.copyWith(text: t)),
        ),
      ],
      if (chit != null) ...[
        const Sc('It came from'),
        ChitRow(chit, v.by(chit)),
      ],
      for (final a in arrows)
        R(
          'Remove the arrow to “${v.pieces.where((q) => q.id == a.toId).firstOrNull?.text ?? ''}”',
          icon: FontAwesomeIcons.arrowRight,
          onTap: () => then(client.plan.remove(v.sittingId, a.id)),
        ),
      const Gap(1),
      Btn.bone(
        'Take it out',
        () => then(client.plan.remove(v.sittingId, p.id)),
      ),
    ];
  });
}

Future<void> traySheet(BuildContext context, TableView v) => sheet(context, (
  context,
) {
  final loose = looseChits(v);
  return [
    const Mid('Everything we said', F.ti, slab: true),
    const Gap(3),
    if (v.chits.isEmpty)
      const Mid('No chits this time. Make it up as you go.', F.bd),
    if (loose.isNotEmpty) const Sc('Tap to put it on the board'),
    for (final c in loose)
      ChitRow(
        c,
        v.by(c),
        onTap: () async {
          await _place(v, c);
          if (context.mounted) shut(context);
        },
      ),
    if (loose.length < v.chits.length) const Sc('On the board'),
    for (final c in v.chits)
      if (!loose.contains(c)) ChitRow(c, v.by(c), on: true),
  ];
});

// ------------------------------------------------------------------ seal

class SealPage extends StatelessWidget {
  const SealPage(this.v, {super.key});
  final TableView v;
  @override
  Widget build(BuildContext context) {
    final head = Clock(
      'READ IT',
      v.secondsLeft(v.endsMs),
      _whole(v),
      right: StopBtn(v),
    );
    if (v.mySeal != null) {
      return Page56(
        sky: Sky.sunset,
        floor: 32,
        head: head,
        children: [
          Round(
            60,
            r: 14.5,
            seats: sitters(v.seats),
            onTap: (i) => chairSheet(context, v, v.seats[i]),
            on: [chitOn(0, 0, 13, c050, 4)],
            badge: (i) => !v.seats[i].sealed
                ? null
                : Builder(
                    builder: (context) => CircleAvatar(
                      radius: 2.4 * context.u,
                      backgroundColor: h400,
                      child: Ic(
                        FontAwesomeIcons.solidThumbsUp,
                        F.cap,
                        color: context.c.n800,
                      ),
                    ),
                  ),
          ),
          Mid(
            '${v.sealCount} of ${v.seats.length} have sealed',
            F.ti,
            slab: true,
          ),
          const Gap(1),
          Mid('${v.sealNeed} are needed', F.sm, w: 700),
          const Gap(3),
          Builder(
            builder: (context) => Padding(
              padding: EdgeInsets.symmetric(horizontal: 8 * context.u),
              child: Meter(v.sealCount / v.seats.length),
            ),
          ),
        ],
      );
    }
    final boxes = numbered(v.pieces);
    return Page56(
      sky: Sky.sunset,
      floor: 26,
      head: head,
      children: [
        Pan(
          pad: const EdgeInsets.all(3.4),
          child: Builder(
            builder: (context) => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 2.4 * context.u,
              children: [
                Mid(titleOf(v.pieces), F.md, slab: true),
                if (boxes.isEmpty)
                  const Mid('The page is empty. The owl will notice.', F.sm),
                for (final (i, p) in boxes.indexed)
                  Row(
                    spacing: 2 * context.u,
                    children: [
                      CircleAvatar(
                        radius: 2.7 * context.u,
                        backgroundColor: context.c.j800,
                        child: Tx.al('${i + 1}', F.sm, color: context.c.s400),
                      ),
                      Expanded(child: Tx(p.text ?? '', F.sm)),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ],
      foot: [
        Btn('SEAL IT', () => client.plan.seal(v.sittingId, true, null)),
        Btn.bone(
          'NOT YET',
          () => v.notYetUsed
              ? client.plan.seal(v.sittingId, false, null)
              : go(context, _NotYet(v)),
        ),
      ],
    );
  }
}

class _NotYet extends StatefulWidget {
  const _NotYet(this.v);
  final TableView v;
  @override
  State<_NotYet> createState() => _NotYetState();
}

class _NotYetState extends State<_NotYet> {
  String _why = 'We forgot someone';
  static const _all = {
    'We forgot someone': FontAwesomeIcons.userGroup,
    'A step is unclear': FontAwesomeIcons.route,
    'It could go wrong': FontAwesomeIcons.triangleExclamation,
    'I do not agree with it': FontAwesomeIcons.heartCrack,
  };
  @override
  Widget build(BuildContext context) => Page56(
    sky: Sky.gloomy,
    head: const Bar('WHAT IS MISSING?'),
    children: [
      for (final e in _all.entries)
        R(
          e.key,
          icon: e.value,
          on: _why == e.key,
          onTap: () => setState(() => _why = e.key),
        ),
      const Gap(1),
      const Note('The table sees the reason, never your name.'),
    ],
    foot: [
      Builder(
        builder: (context) => Btn('ASK FOR 30 SECONDS', () async {
          try {
            await client.plan.seal(widget.v.sittingId, false, _why);
          } finally {
            if (context.mounted) shut(context);
          }
        }),
      ),
    ],
  );
}
