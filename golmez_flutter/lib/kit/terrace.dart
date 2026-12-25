import 'dart:async';
import 'dart:math';

import 'package:flutter/gestures.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:golmez_client/golmez_client.dart' show SeatView;

import 'kit.dart';

/// Where we look from. One for the whole app, so the skyline stays turned the
/// same way from page to page.
class View3 extends ChangeNotifier {
  double turn = 0, tilt = home, zoom = 1;
  static const home = 0.5;

  void look({double? turn, double? tilt, double? zoom}) {
    this.turn = turn ?? this.turn;
    this.tilt = (tilt ?? this.tilt).clamp(0.22, 1.15);
    this.zoom = (zoom ?? this.zoom).clamp(0.75, 1.5);
    notifyListeners();
  }
}

final view3 = View3();

/// A camera that walks around the table. Millimetres: x to the right, h up from
/// the table top, z towards us. No library: turn, tilt, divide by distance.
class Eye {
  const Eye(this.cx, this.cy, this.turn, this.tilt, [this.zoom = 1]);
  final double cx, cy, turn, tilt, zoom;
  static const far = 150.0;

  /// Towards us (above 0) or away from us.
  double near(double x, double z) => z * cos(turn) - x * sin(turn);

  double size(double x, double h, double z) =>
      zoom * far / (far - near(x, z) * cos(tilt) - h * sin(tilt));

  Offset at(double x, double h, double z) {
    final s = size(x, h, z);
    return Offset(
      cx + (x * cos(turn) + z * sin(turn)) * s,
      cy - (h * cos(tilt) - near(x, z) * sin(tilt)) * s,
    );
  }

  /// A flat circle at height [h].
  Path disc(double r, double h, {double x = 0, double z = 0}) =>
      Path()..addPolygon([
        for (var i = 0; i < 96; i++)
          at(x + r * cos(i * pi / 48), h, z + r * sin(i * pi / 48)),
      ], true);
}

/// How far above the table the terrace ends when we look down by [tilt].
double terraceEdge(double tilt) =>
    80 * sin(tilt) * Eye.far / (Eye.far + 80 * cos(tilt));

const _legs = 8.5; // how high the table is

extension Table3 on Pen {
  void _disc(
    Eye e,
    double r,
    double h,
    Color c, {
    double x = 0,
    double z = 0,
  }) => canvas.drawPath(e.disc(r, h, x: x, z: z), Paint()..color = c);

  void table3(Eye e, double r, {String? look, bool legs = true}) {
    final (wood, edge, shine, mid) = woodsOf(look ?? tableLook);
    const thick = 1.7;
    if (legs) {
      _disc(e, r * 1.12, -_legs, c.n900.withValues(alpha: 0.2));
      _disc(e, r * 0.46, -_legs + 0.3, c.n900);
      _disc(e, r * 0.43, -_legs + 0.8, edge);
      final a = e.at(0, -_legs + 0.8, 0), b = e.at(0, -thick, 0);
      final w = r * 0.13 * e.zoom;
      poly([
        a.translate(-w * 1.5, 0),
        a.translate(w * 1.5, 0),
        b.translate(w, 0),
        b.translate(-w, 0),
      ], edge);
    }
    for (final (grow, color) in [(0.45, c.n900), (0.0, edge)]) {
      for (var i = 0; i <= 5; i++) {
        _disc(e, r + grow, -thick * i / 5 - (grow > 0 ? 0.25 : 0), color);
      }
    }
    _disc(e, r, 0, wood);
    // Planks, so that a turn can be seen in the wood.
    for (var i = 0; i < 12; i++) {
      final p = i * pi / 6, q = p + pi / 6;
      if (i.isEven) {
        poly(
          [
            e.at(0, 0, 0),
            for (var k = 0; k <= 4; k++)
              e.at(
                r * 0.93 * cos(p + (q - p) * k / 4),
                0,
                r * 0.93 * sin(p + (q - p) * k / 4),
              ),
          ],
          edge,
          0.13,
        );
      }
    }
    canvas.drawPath(e.disc(r * 0.93, 0), line(edge, 0.25, 0.5));
    _disc(e, r * 0.76, 0, shine.withValues(alpha: 0.35));
    _disc(e, r * 0.45, 0, mid.withValues(alpha: 0.35));
  }

  void stool3(Eye e, double x, double z, double h) {
    for (final a in [0.5, 2.6, 4.7]) {
      canvas.drawLine(
        e.at(x + 1.6 * cos(a), h, z + 1.6 * sin(a)),
        e.at(x + 2.6 * cos(a), -_legs, z + 2.6 * sin(a)),
        line(c.n900, 0.7),
      );
    }
    _disc(e, 3.5, h - 0.5, c.n900, x: x, z: z);
    _disc(e, 3.1, h - 0.2, c.j600, x: x, z: z);
    _disc(e, 3.1, h + 0.4, c.j400, x: x, z: z);
  }

  /// Somebody's own chair. All but the stool are flat pictures that face us.
  void seat3(Eye e, double x, double z, String? id) {
    if (id == null || id == 'stool' || !chairs.containsKey(id)) {
      return stool3(e, x, z, -4);
    }
    final o = e.at(x, -_legs, z);
    seat(id, o.dx, o.dy, 3.5 * e.size(x, -_legs, z));
  }

  /// A chit lying on the table.
  void chit3(Eye e, double x, double z, double w, Color color, double deg) {
    final a = deg * pi / 180;
    Offset p(double dx, double dz, [double h = 0.15]) => e.at(
      x + dx * w * cos(a) - dz * w * sin(a),
      h,
      z + dx * w * sin(a) + dz * w * cos(a),
    );
    List<Offset> page([double h = 0.15]) => [
      p(-0.5, -0.36, h),
      p(0.5, -0.36, h),
      p(0.5, 0.36, h),
      p(-0.5, 0.36, h),
    ];
    poly([for (final o in page(0)) o.translate(0.2, 0.45)], c.n900, 0.4);
    poly(page(), color);
    canvas
      ..drawLine(p(-0.34, -0.13), p(0.28, -0.13), line(h800, 0.045 * w, 0.55))
      ..drawLine(p(-0.34, 0.12), p(0.06, 0.12), line(h800, 0.045 * w, 0.55));
  }

  /// The floor of the terrace: a rug, and tiles that turn with us.
  void floor3(Eye e) {
    for (final r in [40.0, 58.0]) {
      canvas.drawPath(e.disc(r, -_legs), line(c.skyR, 0.2, 0.35));
    }
    for (var i = 0; i < 16; i++) {
      final a = i * pi / 8;
      canvas.drawLine(
        e.at(30 * cos(a), -_legs, 30 * sin(a)),
        e.at(66 * cos(a), -_legs, 66 * sin(a)),
        line(c.skyR, 0.18, 0.3),
      );
    }
    _disc(e, 29, -_legs, c.j600.withValues(alpha: 0.85));
    _disc(e, 27.6, -_legs, c.j200);
    _disc(e, 26, -_legs, c.j600.withValues(alpha: 0.55));
    for (var i = 0; i < 24; i++) {
      final a = i * pi / 12;
      _disc(e, 0.8, -_legs, h400, x: 27 * cos(a), z: 27 * sin(a));
    }
  }

  /// Lights on strings between six poles. What would stand between us and the
  /// table is left out.
  void strings3(Eye e, double t) {
    (double, double) pole(int i) {
      final a = i * pi / 3 + 0.26;
      return (44 * cos(a), 44 * sin(a));
    }

    for (var i = 0; i < 6; i++) {
      final (x, z) = pole(i);
      final (x2, z2) = pole(i + 1);
      if (e.near(x, z) > 8) continue;
      canvas.drawLine(
        e.at(x, -_legs, z),
        // Straight up: a leaning pole looks like a mistake.
        Offset(e.at(x, -_legs, z).dx, e.at(x, 17, z).dy),
        line(c.n900, 0.9 * e.size(x, 0, z)),
      );
      if (e.near(x2, z2) > 8) continue;
      final from = Offset(e.at(x, -_legs, z).dx, e.at(x, 17, z).dy);
      final to = Offset(e.at(x2, -_legs, z2).dx, e.at(x2, 17, z2).dy);
      Offset hang(double k) =>
          Offset.lerp(from, to, k)!.translate(0, 22 * k * (1 - k));
      canvas.drawPath(
        Path()..addPolygon([for (var k = 0; k <= 12; k++) hang(k / 12)], false),
        line(c.n900, 0.25),
      );
      for (var k = 1; k < 7; k++) {
        final o = hang(k / 7);
        if (!day) {
          circle(o.dx, o.dy + 0.6, 1.5, h200, 0.2 + 0.1 * sin(t * 2 + k + i));
        }
        circle(o.dx, o.dy + 0.6, 0.62, k.isEven ? h400 : h200);
      }
    }
  }

  void plant(double x, double y, double s) {
    for (final (dx, dy) in [(-1.6, 4.4), (0.0, 5.6), (1.6, 4.4)]) {
      canvas.drawPath(
        Path()
          ..moveTo(x, y - 2 * s)
          ..quadraticBezierTo(
            x + dx * s - 0.9 * s,
            y - (dy - 1) * s,
            x + dx * s,
            y - dy * s,
          )
          ..quadraticBezierTo(
            x + dx * s + 0.9 * s,
            y - (dy - 1.4) * s,
            x,
            y - 2 * s,
          ),
        Paint()..color = c.j600,
      );
    }
    circle(x, y - 5.7 * s, 0.7 * s, h400);
    poly([
      Offset(x - 1.5 * s, y - 2.3 * s),
      Offset(x + 1.5 * s, y - 2.3 * s),
      Offset(x + 1.1 * s, y),
      Offset(x - 1.1 * s, y),
    ], h600);
    box(x - 1.7 * s, y - 2.7 * s, 3.4 * s, 0.8 * s, h800, r: 0.2 * s);
  }
}

/// Turning by hand: follows the finger, then runs out slowly. Whoever uses it
/// calls [spin] and [let].
mixin Orbit<T extends StatefulWidget> on State<T>, TickerProvider {
  late final Ticker _tick = createTicker(_step);
  final clock = ValueNotifier<double>(0);
  double _speed = 0, _last = 0;

  /// Whether something moves by itself, so the clock always runs.
  bool get lives => false;

  /// Nobody has turned it yet, so the app still explains that they can.
  static bool turned = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (lives) _run();
  }

  void _run() {
    if (_tick.isActive) return;
    _last = 0;
    _tick.start();
  }

  void _step(Duration d) {
    final t = d.inMicroseconds / 1e6, dt = min(t - _last, 0.05);
    _last = t;
    if (_speed.abs() > 0.02) {
      view3.look(turn: view3.turn + _speed * dt);
      _speed *= exp(-2.6 * dt);
    } else if (!lives) {
      return _tick.stop();
    }
    clock.value = t;
  }

  /// The finger moved [dx] millimetres.
  void spin(double dx, {double dy = 0}) {
    _speed = 0;
    turned = true;
    view3.look(turn: view3.turn + dx / 26, tilt: view3.tilt + dy / 60);
  }

  void let(double speed) {
    _speed = context.calm ? 0 : (speed / 26).clamp(-7.0, 7.0);
    _run();
  }

  @override
  void dispose() {
    _tick.dispose();
    clock.dispose();
    super.dispose();
  }
}

/// Somebody at the table.
class Sitter {
  const Sitter(
    this.person,
    this.name, {
    this.id,
    this.chair,
    this.host = false,
    this.online = true,
    this.says = const [],
    this.invite,
    this.near = false,
    this.onTap,
  });

  /// One of the eight, or 0 for the monkey.
  final int person;
  final String name;
  final int? id;
  final String? chair;
  final bool host, online;

  /// Is on the same Wi-Fi right now, and wears their name to show it.
  final bool near;

  /// What they answer when they are tapped.
  final List<String> says;

  /// Stays in a bubble above them until somebody taps.
  final String? invite;
  final VoidCallback? onTap;
}

List<Sitter> sitters(List<SeatView> seats) => [
  for (final s in seats)
    Sitter(
      s.person,
      s.nickname,
      id: s.playerId,
      chair: s.chair,
      host: s.host,
      online: s.online,
    ),
];

typedef _Thing = ({
  String id,
  String label,
  double x,
  double h, // the middle, for the finger
  double z,
  double r,
  bool top, // stands on the table
  void Function(Pen p, Eye e, double t, double hop) draw,
  List<String> says,
  VoidCallback? onTap,
});

/// The rooftop as a place: drag to walk around it, pinch or scroll to come
/// closer, tap anything. Fills a [Page56.world].
class Terrace extends StatefulWidget {
  const Terrace({
    super.key,
    required this.seats,
    this.cy = 55,
    this.onEmpty,
    this.onChit,
    this.onLight,
    this.hint = false,
    this.free,
  });

  /// The chair that nobody sits on yet.
  final String? free;

  /// Says once that the terrace can be turned.
  final bool hint;

  /// The first sits on the far side and looks at us. Null is an empty chair.
  final List<Sitter?> seats;
  final double cy;
  final VoidCallback? onEmpty, onChit, onLight;
  @override
  State<Terrace> createState() => _TerraceState();
}

class _TerraceState extends State<Terrace>
    with SingleTickerProviderStateMixin, Orbit {
  final _since = <String, double>{}; // when each thing was last tapped
  final _turns = <String, int>{};
  final _chai = <String, int>{};
  String? _talks;
  double _zoom = 1;

  @override
  bool get lives => true;

  void _tap(_Thing th) {
    final now = clock.value;
    setState(() {
      _since[th.id] = now;
      _turns[th.id] = (_turns[th.id] ?? -1) + 1;
      _talks = th.says.isEmpty ? null : th.id;
    });
    th.onTap?.call();
  }

  double _hop(String id, double t) {
    final a = t - (_since[id] ?? -9);
    return context.calm || a < 0 || a > 0.9
        ? 0
        : sin(a / 0.9 * pi * 3).abs() * 2.4 * (1 - a);
  }

  List<_Thing> _things(SkyColors c, bool day) {
    final n = widget.seats.length;
    (double, double) on(double r, double a) => (r * cos(a), r * sin(a));
    _Thing prop(
      String id,
      String label,
      double angle,
      double r,
      double tall,
      List<String> says,
      void Function(Pen p, Offset o, double s, double t) draw,
    ) {
      final (x, z) = on(r, angle);
      return (
        id: id,
        label: label,
        x: x,
        h: -_legs + tall / 2,
        z: z,
        r: tall / 2 + 1,
        top: false,
        says: says,
        onTap: null,
        draw: (p, e, t, hop) {
          final s = e.size(x, -_legs, z);
          p.oval(
            e.at(x, -_legs, z).dx,
            e.at(x, -_legs, z).dy,
            tall * 0.34 * s,
            tall * 0.1 * s,
            p.c.n900,
            0.25,
          );
          draw(p, e.at(x, -_legs + hop, z), s, t);
        },
      );
    }

    return [
      for (final (i, s) in widget.seats.indexed)
        if (on(21, -pi / 2 + 2 * pi * i / n) case (final x, final z)) ...[
          (
            id: 'seat$i',
            label: s == null
                ? 'An empty chair. Call a friend'
                : [s.name, ?s.invite].join('. '),
            x: x,
            h: s == null ? -2.0 : 2.0,
            z: z,
            r: 5.4,
            top: false,
            says: s?.says ?? const [],
            onTap: s == null ? widget.onEmpty : s.onTap,
            draw: (p, e, t, hop) {
              // A high back hides whoever sits with their back to us.
              final behind =
                  s != null && tallChair(s.chair) && e.near(x, z) > 7;
              if (!behind) p.seat3(e, x, z, s == null ? widget.free : s.chair);
              if (s?.person == 0) {
                final o = e.at(x, -3.8 + hop, z);
                p.monkey(o.dx, o.dy, 4.6 * e.size(x, 0, z));
              } else if (s != null) {
                final o = e.at(x, -4 + hop, z);
                p.guy(
                  s.person,
                  o.dx,
                  o.dy + 0.12 * sin(t * 1.6 + i),
                  5.6 * e.size(x, 0, z),
                  pose: hop > 0 ? Pose.cheer : Pose.stand,
                  sitting: true,
                  away: e.near(x, z) > 7,
                );
                if (behind) p.seat3(e, x, z, s.chair);
              } else if (widget.onEmpty != null) {
                final o = e.at(x, 0.6 + 0.4 * sin(t * 2.4 + i), z);
                p
                  ..circle(o.dx, o.dy, 2.3, p.c.n900)
                  ..circle(o.dx, o.dy, 1.9, h400)
                  ..box(o.dx - 1, o.dy - 0.25, 2, 0.5, p.c.n800)
                  ..box(o.dx - 0.25, o.dy - 1, 0.5, 2, p.c.n800);
              }
            },
          ),
          if (s != null)
            if (on(10.4, -pi / 2 + 2 * pi * i / n + 0.24) case (
              final gx,
              final gz,
            ))
              (
                id: 'chai$i',
                label: 'Chai. Tap to pour',
                x: gx,
                h: 1.5,
                z: gz,
                r: 2.6,
                top: true,
                says: const [],
                onTap: () => _chai['chai$i'] = ((_chai['chai$i'] ?? 3) + 1) % 6,
                draw: (p, e, t, hop) {
                  final o = e.at(gx, hop * 0.4, gz);
                  p.cup(
                    tableCup,
                    o.dx,
                    o.dy,
                    1.6 * e.size(gx, 0, gz),
                    (_chai['chai$i'] ?? 3).toDouble(),
                  );
                },
              ),
        ],
      (
        id: 'chit',
        label: 'A chit on the table',
        x: 0.0,
        h: 0.0,
        z: 2.0,
        r: 4.2,
        top: true,
        says: const [],
        onTap: widget.onChit,
        draw: (p, e, t, hop) => p
          ..chit3(e, -3.4, -1.6, 5.6, h100, -24)
          ..chit3(e, 1.4, 2.2 - hop, 6.4, c050, 14 + hop * 20),
      ),
      prop('owl', 'Vakil Ullu, the owl', -2.3, 36, 12, owlSays, (p, o, s, t) {
        p.box(o.dx - 0.5 * s, o.dy - 6 * s, s, 6 * s, p.c.n900);
        // He sleeps by day, until somebody taps him.
        p.owl(
          o.dx,
          o.dy - 5.6 * s,
          3.7 * s,
          asleep: day && t - (_since['owl'] ?? -9) > 4,
        );
      }),
      prop('tota', 'Tota, the parrot', -0.75, 35, 11, const [
        'Ask me. I never push in.',
        'I only talk when somebody taps me. Like now.',
      ], (p, o, s, t) => p.tota(o.dx, o.dy, 5 * s)),
      if (!widget.seats.any((s) => s?.person == 0))
        prop('monkey', 'The monkey', 1.15, 34, 10, const [
          'Two bananas. Final offer.',
          'The cat stays until Thursday.',
        ], (p, o, s, t) => p.monkey(o.dx, o.dy, 5 * s)),
      prop('cat', 'The cat', 1.75, 33, 9, const [
        'I live with the monkey now.',
        'Purr.',
        'Nobody asked me.',
      ], (p, o, s, t) => p.cat(o.dx, o.dy, 4.6 * s)),
      for (final (i, a) in [-1.5, 0.2, 2.45, 3.4].indexed)
        prop(
          'plant$i',
          'A plant',
          a,
          41,
          8,
          const ['Thank you for the water.'],
          (p, o, s, t) => p.plant(o.dx, o.dy, 1.5 * s),
        ),
    ];
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final u = context.u, w = box.maxWidth / u, h = box.maxHeight / u;
      final day = context.sky == Sky.dawn || context.sky == Sky.sunny;
      final things = _things(context.c, day);
      // In a short window the table steps back, to stay above the buttons.
      final under = 118 - widget.cy - 27;
      final fit = min(1.0, max(0.35, (h - under - 20) / 49));
      final cy = min(widget.cy, h - under - 27 * fit);
      Eye eye() => Eye(w / 2, cy, view3.turn, view3.tilt, view3.zoom * fit);
      double order(Eye e, _Thing t) =>
          t.top ? 0.01 + e.near(t.x, t.z) * 1e-4 : e.near(t.x, t.z);
      return CallbackShortcuts(
        bindings: {
          const SingleActivator(LogicalKeyboardKey.arrowLeft): () => spin(-6),
          const SingleActivator(LogicalKeyboardKey.arrowRight): () => spin(6),
          const SingleActivator(LogicalKeyboardKey.arrowUp): () =>
              spin(0, dy: -6),
          const SingleActivator(LogicalKeyboardKey.arrowDown): () =>
              spin(0, dy: 6),
        },
        child: Listener(
          onPointerSignal: (s) {
            if (s is PointerScrollEvent) {
              view3.look(zoom: view3.zoom * exp(-s.scrollDelta.dy / 900));
            }
          },
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onDoubleTap: () => view3.look(turn: 0, tilt: View3.home, zoom: 1),
            onScaleStart: (_) => _zoom = view3.zoom,
            onScaleUpdate: (d) {
              spin(d.focalPointDelta.dx / u, dy: d.focalPointDelta.dy / u);
              if (d.pointerCount > 1) view3.look(zoom: _zoom * d.scale);
            },
            onScaleEnd: (d) {
              let(d.velocity.pixelsPerSecond.dx / u);
            },
            child: Semantics(
              container: true,
              explicitChildNodes: true,
              child: ListenableBuilder(
                listenable: Listenable.merge([view3, clock]),
                builder: (context, _) {
                  final e = eye(), t = clock.value;
                  final seen = [
                    for (final x in things)
                      if (x.top ||
                          x.id.startsWith('seat') ||
                          e.near(x.x, x.z) < 14)
                        x,
                  ]..sort((a, b) => order(e, a).compareTo(order(e, b)));
                  final sun = Offset(Pen.sunX(w, view3.turn), 21);
                  final said = seen.where((x) => x.id == _talks).firstOrNull;
                  final speaking =
                      said != null && t - (_since[said.id] ?? -9) < 2.6;
                  return Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Positioned.fill(
                        child: Art(w, h, (p) {
                          p.floor3(e);
                          if (!placeOf(tableLook).inside) p.strings3(e, t);
                          var table = false;
                          for (final x in seen) {
                            if (!table && order(e, x) > 0) {
                              p.table3(e, 15);
                              table = true;
                            }
                            x.draw(p, e, context.calm ? 0 : t, _hop(x.id, t));
                          }
                          if (!table) p.table3(e, 15);
                          if (!day) p.light(w / 2, 13, 3.6);
                        }),
                      ),
                      if (widget.onLight != null)
                        _spot(
                          day ? sun : Offset(w / 2, 16.5),
                          5,
                          day
                              ? 'The sun. Tap for another hour'
                              : 'The lamp. Tap for another hour',
                          widget.onLight!,
                          'light',
                        ),
                      for (final x in seen)
                        _spot(
                          e.at(x.x, x.h, x.z),
                          x.r * e.size(x.x, x.h, x.z),
                          x.label,
                          () => _tap(x),
                          x.id,
                        ),
                      if (widget.hint && fit == 1 && !Orbit.turned)
                        Positioned(
                          top: 18.5 * u,
                          left: 0,
                          right: 0,
                          child: const IgnorePointer(
                            child: Center(child: Plate('Drag to look around')),
                          ),
                        ),
                      for (final x in seen)
                        if (x.id.startsWith('seat') &&
                            !(speaking && x.id == said.id))
                          if (widget.seats[int.parse(x.id.substring(4))]
                              case Sitter(
                                near: true,
                                invite: null,
                                :final name,
                              ))
                            _Tag(e.at(x.x, x.h + x.r * 1.3, x.z), name, h),
                      if (!speaking)
                        for (final x in seen)
                          if (x.id.startsWith('seat'))
                            if (widget.seats[int.parse(x.id.substring(4))]
                                case Sitter(:final invite?, :final onTap))
                              _Says(
                                e.at(x.x, x.h + x.r * 1.25, x.z),
                                invite,
                                w,
                                h,
                                wide: 22,
                                onTap: onTap,
                              ),
                      if (speaking)
                        _Says(
                          e.at(said.x, said.h + said.r * 1.25, said.z),
                          said.says[_turns[said.id]! % said.says.length],
                          w,
                          h,
                        ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      );
    },
  );

  Widget _spot(Offset at, double r, String label, VoidCallback go, String id) =>
      Builder(
        key: ValueKey(id),
        builder: (context) => Positioned(
          left: (at.dx - r) * context.u,
          top: (at.dy - r) * context.u,
          width: 2 * r * context.u,
          height: 2 * r * context.u,
          child: Tap(
            onTap: go,
            label: label,
            builder: (_, _) => const SizedBox.expand(),
          ),
        ),
      );
}

/// The name of somebody on the same Wi-Fi, above their head.
class _Tag extends StatelessWidget {
  const _Tag(this.at, this.name, this.h);
  final Offset at;
  final String name;
  final double h;
  @override
  Widget build(BuildContext context) {
    final u = context.u;
    return Positioned(
      left: (at.dx - 12) * u,
      bottom: (h - at.dy) * u,
      width: 24 * u,
      child: IgnorePointer(
        child: ExcludeSemantics(
          child: Center(child: NearTag(name)),
        ),
      ),
    );
  }
}

/// A name with the waves of a Wi-Fi: this person is here now.
class NearTag extends StatelessWidget {
  const NearTag(this.name, {super.key, this.gold = false});
  final String name;
  final bool gold;
  @override
  Widget build(BuildContext context) {
    final u = context.u;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 1.5 * u, vertical: 0.6 * u),
      decoration: BoxDecoration(
        color: gold ? h400 : c050,
        borderRadius: BorderRadius.circular(1.6 * u),
        border: Border.all(color: context.c.n900, width: 0.4 * u),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 1 * u,
        children: [
          Ic(FontAwesomeIcons.wifi, F.tiny, color: brand.j400),
          Flexible(child: Tx.al(name, F.cap, color: brand.n800, lines: 1)),
        ],
      ),
    );
  }
}

/// A few words above somebody's head, kept inside the window.
class _Says extends StatelessWidget {
  const _Says(this.at, this.text, this.w, this.h, {this.wide = 30, this.onTap});
  final Offset at;
  final String text;
  final double w, h, wide;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    final u = context.u;
    final left = (at.dx - wide / 2).clamp(1.0, max(1.0, w - wide - 1));
    return Positioned(
      left: left * u,
      // Not moved up by a transform: that would leave it deaf to taps.
      bottom: (h - at.dy) * u,
      width: wide * u,
      child: IgnorePointer(
        ignoring: onTap == null,
        child: PopIn(
          key: ValueKey(text),
          child: Semantics(
            liveRegion: true,
            child: GestureDetector(
              onTap: onTap,
              child: Bubble(
                text,
                size: F.sm,
                tail: ((at.dx - left - 2) / wide).clamp(0.08, 0.8),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Something lying on the table of a [Round].
typedef On = void Function(Pen p, Eye e);
On chitOn(double x, double z, double w, Color color, double deg) =>
    (p, e) => p.chit3(e, x, z, w, color, deg);
On chaiOn(double x, double z, double s, double level) => (p, e) {
  final o = e.at(x, 0, z);
  p.cup(tableCup, o.dx, o.dy, s * e.size(x, 0, z), level);
};

/// The table during a sitting: the same table from higher up, with everybody's
/// face and name around it. Drag sideways to turn it.
class Round extends StatefulWidget {
  const Round(
    this.h, {
    super.key,
    required this.seats,
    this.cx = 28,
    this.r = 14,
    this.ring = 20,
    this.face = 4.4,
    this.talking,
    this.onTap,
    this.badge,
    this.on = const [],
  });
  final double h, cx, r, ring, face;
  final List<Sitter> seats;
  final int? talking;

  /// Gets the place of the person in [seats].
  final void Function(int i)? onTap;
  final Widget? Function(int i)? badge;
  final List<On> on;
  @override
  State<Round> createState() => _RoundState();
}

class _RoundState extends State<Round>
    with SingleTickerProviderStateMixin, Orbit {
  @override
  Widget build(BuildContext context) {
    final u = context.u, n = widget.seats.length;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onHorizontalDragUpdate: (d) => spin(d.delta.dx / u),
      onHorizontalDragEnd: (d) => let((d.primaryVelocity ?? 0) / u),
      child: ListenableBuilder(
        listenable: view3,
        builder: (context, _) {
          final e = Eye(widget.cx, widget.h / 2 - 1, view3.turn, 1.02);
          final all = [
            for (var i = 0; i < n; i++)
              if (pi / 2 + 2 * pi * i / n case final a)
                (i, widget.ring * cos(a), widget.ring * sin(a)),
          ]..sort((a, b) => e.near(a.$2, a.$3).compareTo(e.near(b.$2, b.$3)));
          return Scene(
            widget.h,
            draw: (p) {
              p.canvas.drawPath(
                e.disc(widget.ring * 1.12, -_legs),
                Paint()..color = h200.withValues(alpha: 0.16),
              );
              for (final (i, x, z) in all) {
                p.seat3(e, x * 0.95, z * 0.95, widget.seats[i].chair);
              }
              p.table3(e, widget.r);
              for (final o in widget.on) {
                o(p, e);
              }
            },
            children: [
              for (final (i, x, z) in all)
                if (e.at(x, 2, z) case final o)
                  At(
                    o.dx,
                    o.dy,
                    key: ValueKey(i),
                    child: _token(context, i, e.size(x, 2, z)),
                  ),
            ],
          );
        },
      ),
    );
  }

  Widget _token(BuildContext context, int i, double size) {
    final s = widget.seats[i], talks = widget.talking;
    final speaks = talks != null && talks == s.id;
    final badge = widget.badge?.call(i);
    final whole = Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.center,
      children: [
        Face(
          s.person,
          widget.face * size,
          label:
              '${s.name}${s.host ? ', host' : ''}${s.online ? '' : ', away'}',
          ring: speaks ? h400 : null,
          talk: speaks,
          faded: !s.online,
        ),
        Positioned(
          bottom: -1.7 * context.u,
          child: ExcludeSemantics(child: Plate(s.name, size: F.tiny)),
        ),
        if (badge != null)
          Positioned(
            right: -1.4 * context.u,
            top: -1 * context.u,
            child: badge,
          ),
      ],
    );
    return widget.onTap == null
        ? whole
        : Tap(onTap: () => widget.onTap!(i), builder: (_, _) => whole);
  }
}

/// A picture as a [Prop], 11 wide.
void Function(Pen p) stood(FaIconData icon) => (p) {
  p.canvas
    ..translate(0, 0.4)
    ..scale(1.1);
  pics[icon]!(p);
};

/// A drawn thing or person standing beside the table, with its name on a plate.
class Prop extends StatelessWidget {
  const Prop(
    this.name,
    this.w,
    this.draw, {
    super.key,
    required this.onTap,
    this.label,
    this.on = false,
    this.near = false,
  });
  final String name;
  final String? label;

  /// Millimetres wide; every one is 11.5 high and stands on the lower edge.
  final double w;
  final void Function(Pen p) draw;
  final bool on, near;
  final FutureOr<void> Function()? onTap;
  @override
  Widget build(BuildContext context) => Tap(
    label: label ?? name,
    selected: on ? true : null,
    onTap: onTap,
    builder: (context, down) => AnimatedSlide(
      duration: Duration(milliseconds: context.calm ? 0 : 160),
      offset: Offset(0, down ? -0.12 : 0),
      child: Column(
        children: [
          Art(w, 11.5, draw),
          near ? NearTag(name, gold: on) : Plate(name, gold: on),
        ],
      ),
    ),
  );
}

/// What Vakil Ullu says outside a sitting.
const owlSays = [
  'I only read sealed plans.',
  'Whoo wrote this? Do not tell me.',
  'What if it rains?',
];

/// A drawn character that answers a tap: it hops and says something.
class Poke extends StatefulWidget {
  const Poke(this.child, {super.key, this.says = const [], this.label});
  final Widget child;
  final List<String> says;
  final String? label;
  @override
  State<Poke> createState() => _PokeState();
}

class _PokeState extends State<Poke> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 700),
  );
  int _n = -1;
  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Tap(
    label: widget.label,
    onTap: () {
      if (!context.calm) _c.forward(from: 0);
      if (widget.says.isNotEmpty) {
        toast(context, widget.says[++_n % widget.says.length]);
      }
    },
    builder: (context, _) => AnimatedBuilder(
      animation: _c,
      builder: (context, child) => Transform.translate(
        offset: Offset(
          0,
          -sin(_c.value * pi * 2).abs() * 3 * (1 - _c.value) * context.u,
        ),
        child: child,
      ),
      child: widget.child,
    ),
  );
}
