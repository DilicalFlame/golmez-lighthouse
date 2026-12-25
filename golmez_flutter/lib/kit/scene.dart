import 'dart:math';
import 'dart:ui' as ui;

import 'art.dart';
import 'flutter.dart';
import 'palette.dart';
import 'places.dart';
import 'tikz.dart';

/// Background, skin and shirt of each of the eight people.
final _faces = [
  (h200, skB, brand.j600),
  (brand.j200, skA, h400),
  (c200, skC, brand.j400),
  (brand.j100, skB, h600),
  (h100, skA, brand.j400),
  (brand.j400, skD, h200),
  (c100, skC, h600),
  (h400, skA, brand.j600),
];

/// Wood, its dark edge, its shine and its middle.
final _woods = {
  'mango': (h600, h800, h400, h200),
  'night': (brand.j600, brand.n800, brand.j400, brand.j200),
  'marble': (c200, const Color(0xFFB9A98C), c050, c050),
  'brass': (h800, const Color(0xFF4A3205), h200, h100),
};

/// The place and the cups of the table we sit at, set by the page that shows one.
// ponytail: one for the whole app, since one table is on screen at a time.
String tableLook = 'roof', tableCup = 'glass';

enum Pose { stand, speak, cheer }

/// Wood, dark edge, shine and middle of the table in place [look].
(Color, Color, Color, Color) woodsOf(String look) =>
    _woods[placeOf(look).wood]!;

/// Draws with the design book's own millimetres: x to the right, y down.
class Pen {
  Pen(this.canvas, this.sky) : c = skies[sky]!;
  final Canvas canvas;
  final Sky sky;
  final SkyColors c;

  bool get day => sky == Sky.dawn || sky == Sky.sunny;

  Paint _p(Color color, [double o = 1]) =>
      Paint()..color = color.withValues(alpha: color.a * o);
  Paint line(Color color, double w, [double o = 1]) => _p(color, o)
    ..style = PaintingStyle.stroke
    ..strokeCap = StrokeCap.round
    ..strokeWidth = w;

  void circle(double x, double y, double r, Color color, [double o = 1]) =>
      canvas.drawCircle(Offset(x, y), r, _p(color, o));
  void oval(
    double x,
    double y,
    double rx,
    double ry,
    Color color, [
    double o = 1,
  ]) => canvas.drawOval(
    Rect.fromCenter(center: Offset(x, y), width: 2 * rx, height: 2 * ry),
    _p(color, o),
  );
  void box(
    double x,
    double y,
    double w,
    double h,
    Color color, {
    double r = 0,
    double o = 1,
  }) => canvas.drawRRect(
    RRect.fromRectAndRadius(Rect.fromLTWH(x, y, w, h), Radius.circular(r)),
    _p(color, o),
  );
  void poly(List<Offset> p, Color color, [double o = 1]) =>
      canvas.drawPath(Path()..addPolygon(p, true), _p(color, o));

  // ---------------------------------------------------------- characters

  void _at(double x, double y, double s, void Function() draw) {
    canvas
      ..save()
      ..translate(x, y)
      ..scale(s, -s);
    draw();
    canvas.restore();
  }

  Color Function(String) _of(int id) {
    final f = _faces[(id - 1) % 8];
    return (n) => switch (n) {
      'fcb' => f.$1,
      'fcs' => f.$2,
      'fct' => f.$3,
      _ => brandColor(n),
    };
  }

  void _head(int id, bool talk) {
    final col = _of(id);
    final i = (id - 1) % 8;
    drawArt(canvas, headsArt[i], col);
    drawArt(canvas, eyesArt, col);
    if (i == 2) {
      for (final x in [-0.2, 0.2]) {
        canvas.drawCircle(Offset(x, 0), 0.14, line(brand.n800, 0.05));
      }
      canvas.drawLine(
        const Offset(-0.06, 0),
        const Offset(0.06, 0),
        line(brand.n800, 0.05),
      );
    }
    if (talk) {
      drawArt(canvas, sayArt, col);
    } else if (i == 3) {
      canvas.drawPath(
        Path()
          ..moveTo(-0.13, -0.34)
          ..cubicTo(-0.05, -0.4, 0.05, -0.4, 0.13, -0.34),
        line(Color.lerp(Colors.white, skB, 0.6)!, 0.07),
      );
    } else {
      drawArt(canvas, mouthArt, col);
    }
  }

  /// A round portrait.
  void face(int id, double x, double y, double r, {bool talk = false}) =>
      _at(x, y, r, () {
        final f = _faces[(id - 1) % 8];
        canvas
          ..drawCircle(Offset.zero, 1.13, _p(brand.n900))
          ..drawCircle(Offset.zero, 1, _p(f.$1))
          ..save()
          ..clipPath(
            Path()..addOval(Rect.fromCircle(center: Offset.zero, radius: 1)),
          );
        oval(0, -1.12, 0.82, 0.52, f.$3);
        box(-0.17, -0.78, 0.34, 0.38, Color.lerp(Colors.black, f.$2, 0.88)!);
        _head(id, talk);
        canvas.restore();
      });

  /// A whole person. (x, y) is between the feet; [s] is the size of the head.
  void guy(
    int id,
    double x,
    double y,
    double s, {
    Pose pose = Pose.stand,
    bool talk = false,
    bool sitting = false,
    bool away = false,
  }) => _at(x, y, s, () {
    final col = _of(id);
    // On a chair (x, y) is the seat, and the table hides the legs.
    sitting ? canvas.translate(0, -0.34) : drawArt(canvas, legsArt, col);
    drawArt(canvas, posesArt[pose.index], col);
    drawArt(canvas, bodyArt, col);
    canvas
      ..save()
      ..translate(0, 1.6);
    _head(id, talk);
    if (away) {
      // From behind there is only hair, or whatever is worn over it.
      final i = (id - 1) % 8;
      canvas.drawOval(
        Rect.fromCenter(
          center: const Offset(0, 0.02),
          width: 1.04,
          height: 1.16,
        ),
        _p(brandColor(const {3: 'h400', 4: 'j400', 5: 'h400'}[i] ?? 'hair')),
      );
    }
    canvas.restore();
  });

  void owl(double x, double y, double s, {bool asleep = false}) {
    _at(x, y, s, () => drawArt(canvas, owlArt, brandColor));
    if (!asleep) return;
    for (final side in [-1, 1]) {
      final ex = x + side * 0.31 * s, ey = y - 1.38 * s;
      circle(ex, ey, 0.34 * s, brand.j400);
      canvas.drawPath(
        Path()
          ..moveTo(ex - 0.27 * s, ey + 0.05 * s)
          ..cubicTo(
            ex - 0.13 * s,
            ey + 0.25 * s,
            ex + 0.13 * s,
            ey + 0.25 * s,
            ex + 0.27 * s,
            ey + 0.05 * s,
          ),
        line(brand.n800, 0.033 * s),
      );
    }
  }

  void tota(double x, double y, double s) =>
      _at(x, y, s, () => drawArt(canvas, totaArt, brandColor));
  void monkey(double x, double y, double s) =>
      _at(x, y, s, () => drawArt(canvas, monkeyArt, brandColor));
  void cat(double x, double y, double s) =>
      _at(x, y, s, () => drawArt(canvas, catArt, brandColor));
  void crown(double x, double y, double s) =>
      _at(x, y, s, () => drawArt(canvas, crownArt, brandColor));
  void mic(double x, double y, double s) => _at(
    x,
    y,
    s,
    () =>
        drawArt(canvas, micArt, (n) => n == 'accent' ? c.j400 : brandColor(n)),
  );

  /// Five people around the sun: the mark. (x, y) is its lower left corner.
  void sunmark(
    double x,
    double y,
    double s, {
    Color sun = h400,
    Color people = h200,
    Color table = c050,
  }) => _at(x, y, s, () {
    canvas.drawArc(
      Rect.fromCircle(center: const Offset(0.5, 0.455), radius: 0.22),
      0,
      pi,
      true,
      _p(sun),
    );
    for (final a in [14, 52, 90, 128, 166]) {
      final r = a * pi / 180;
      circle(0.5 + 0.345 * cos(r), 0.46 + 0.345 * sin(r), 0.058, people);
    }
    box(0.13, 0.342, 0.74, 0.078, table, r: 0.039);
    box(0.351, 0.152, 0.298, 0.058, table, r: 0.029);
    poly(const [
      Offset(0.444, 0.345),
      Offset(0.556, 0.345),
      Offset(0.572, 0.2),
      Offset(0.428, 0.2),
    ], table);
  });

  // ---------------------------------------------------------- small things

  /// A glass of cutting chai, [level] 0 to 5. (x, y) is its base.
  void chai(double x, double y, double s, double level) => _at(x, y, s, () {
    const outer = [
      Offset(-0.5, -0.1),
      Offset(-0.68, 1.72),
      Offset(0.68, 1.72),
      Offset(0.5, -0.1),
    ];
    const glass = [
      Offset(-0.4, 0),
      Offset(-0.57, 1.62),
      Offset(0.57, 1.62),
      Offset(0.4, 0),
    ];
    poly(outer, c.n900);
    poly(glass, Color.lerp(c.j200, c050, 0.55)!);
    canvas
      ..save()
      ..clipPath(Path()..addPolygon(glass, true));
    if (level > 0) {
      final top = 0.12 + level / 5 * 1.2;
      box(-0.7, 0, 1.4, top, h600);
      box(-0.7, top - 0.16, 1.4, 0.16, h400);
    }
    for (final dx in [-0.28, 0.0, 0.28]) {
      canvas.drawLine(
        Offset(dx * 0.8, 0),
        Offset(dx * 1.3, 1.62),
        line(Colors.white, 0.05, 0.4),
      );
    }
    canvas.restore();
    if (level > 3.5) {
      for (final dx in [-0.28, 0.22]) {
        canvas.drawPath(
          Path()
            ..moveTo(dx, 1.95)
            ..cubicTo(dx + 0.22, 2.2, dx - 0.22, 2.4, dx, 2.7),
          line(c050, 0.09, 0.75),
        );
      }
    }
  });

  void star(double x, double y, double r, Color color, {double border = 0.32}) {
    final p = Path()
      ..addPolygon([
        for (var i = 0; i < 10; i++)
          Offset(
            x + sin(i * pi / 5) * (i.isEven ? r : r / 2.1),
            y - cos(i * pi / 5) * (i.isEven ? r : r / 2.1),
          ),
      ], true);
    canvas
      ..drawPath(p, line(c.n900, border * 2)..strokeJoin = StrokeJoin.round)
      ..drawPath(p, _p(color));
  }

  /// A star that is lit or still waiting.
  void bulb(double x, double y, double s, bool on) {
    if (on) circle(x, y, 1.5 * s, h200, 0.28);
    star(x, y, s * 0.95, on ? h400 : c.j600);
  }

  void three(double x, double y, double s, int on) {
    for (var i = 0; i < 3; i++) {
      bulb(x + (i - 1) * s * 2.3, y, s, i < on);
    }
  }

  /// A blank chit, seen from above.
  void slip(double x, double y, double w, Color color, double degrees) {
    canvas
      ..save()
      ..translate(x, y)
      ..rotate(-degrees * pi / 180);
    box(-w / 2 + 0.25, -w * 0.36 + 0.4, w, w * 0.72, c.n900, o: 0.4);
    box(-w / 2, -w * 0.36, w, w * 0.72, color);
    canvas
      ..drawLine(
        Offset(-w * 0.34, -w * 0.13),
        Offset(w * 0.28, -w * 0.13),
        line(h800, 0.045 * w, 0.55),
      )
      ..drawLine(
        Offset(-w * 0.34, w * 0.12),
        Offset(w * 0.06, w * 0.12),
        line(h800, 0.045 * w, 0.55),
      )
      ..restore();
  }

  void rays(
    double x,
    double y,
    double r, [
    Color color = h400,
    double turn = 0,
  ]) {
    for (var a = 0; a < 360; a += 30) {
      final p = a * pi / 180 + turn, q = p + 14 * pi / 180;
      poly(
        [
          Offset(x, y),
          Offset(x + r * cos(p), y - r * sin(p)),
          Offset(x + r * cos(q), y - r * sin(q)),
        ],
        color,
        0.16,
      );
    }
  }

  // ---------------------------------------------------------- furniture

  /// The round table from above.
  void table(double x, double y, double r, {String? look}) {
    final (wood, edge, shine, mid) = woodsOf(look ?? tableLook);
    circle(x, y, r * 1.5, h200, 0.10);
    circle(x, y + 0.05 * r, r * 1.05, c.n900);
    circle(x, y + 0.045 * r, r, edge);
    circle(x, y, r, wood);
    canvas.drawCircle(Offset(x, y), r * 0.93, line(edge, 0.25, 0.5));
    circle(x, y, r * 0.8, shine, 0.35);
    circle(x, y, r * 0.55, mid, 0.35);
  }

  /// Where person [i] of [n] sits; the first is at the bottom.
  static Offset chair(double x, double y, double r, int i, int n) {
    final a = pi / 2 + 2 * pi / n * i;
    return Offset(x + r * cos(a), y + r * sin(a));
  }

  /// The table from the side; y is its top.
  void sideTable(double x, double y, double w, {String? look}) {
    final (wood, edge, shine, _) = woodsOf(look ?? tableLook);
    oval(x, y + 0.95 * w, 0.62 * w, 0.1 * w, c.n900, 0.4);
    box(x - 0.09 * w, y, 0.18 * w, 0.9 * w, edge);
    canvas.drawPath(
      Path()
        ..moveTo(x - 0.42 * w, y + 0.95 * w)
        ..cubicTo(
          x - 0.2 * w,
          y + 0.8 * w,
          x + 0.2 * w,
          y + 0.8 * w,
          x + 0.42 * w,
          y + 0.95 * w,
        )
        ..close(),
      _p(edge),
    );
    oval(x, y + 0.04 * w, w * 1.03, w * 0.36, c.n900);
    oval(x, y + 0.06 * w, w, w * 0.32, edge);
    oval(x, y, w, w * 0.32, wood);
    oval(x, y, w * 0.76, w * 0.22, shine, 0.45);
    oval(x, y, w * 0.44, w * 0.12, h100, 0.4);
  }

  /// People behind a side table.
  void sit(
    double x,
    double y,
    double w,
    List<int> ids,
    double size, {
    Pose pose = Pose.stand,
    double bob = 0,
  }) {
    for (var i = 0; i < ids.length; i++) {
      final off = i - (ids.length - 1) / 2;
      guy(
        ids[i],
        x + off * (2 * w / ids.length) * 0.92,
        y - 0.12 * w + off.abs() * 0.05 * w + sin(bob * 2 * pi + i) * 0.15,
        size,
        pose: pose,
      );
    }
    sideTable(x, y, w);
  }

  void sun(double x, double y, double r) {
    circle(x, y, r * 1.9, h100, 0.28);
    circle(x, y, r * 1.4, h100, 0.45);
    circle(x, y, r, h400);
    circle(x, y, r * 0.8, h200);
  }

  void crescent(double x, double y, double r) {
    circle(x, y, r * 1.7, h100, 0.14);
    final a = Offset(x + r * cos(pi / 3), y - r * sin(pi / 3));
    canvas.drawPath(
      Path()
        ..moveTo(a.dx, a.dy)
        ..arcTo(
          Rect.fromCircle(center: Offset(x, y), radius: r),
          -pi / 3,
          -4 * pi / 3,
          false,
        )
        ..cubicTo(
          x + 0.02 * r,
          y + 0.5 * r,
          x + 0.02 * r,
          y - 0.5 * r,
          a.dx,
          a.dy,
        ),
      _p(h100),
    );
  }

  /// The light over the table: the sun by day, a lamp from dusk.
  void light(double x, double y, double s) {
    poly(
      [
        Offset(x - 0.7 * s, y + 0.7 * s),
        Offset(x + 0.7 * s, y + 0.7 * s),
        Offset(x + 3.4 * s, y + 7 * s),
        Offset(x - 3.4 * s, y + 7 * s),
      ],
      day ? h100 : h200,
      day ? 0.22 : 0.10,
    );
    if (day) return sun(x, y + 0.7 * s, 0.8 * s);
    canvas.drawLine(Offset(x, -200), Offset(x, y), line(c.n900, 0.35));
    circle(x, y + 0.95 * s, 0.9 * s, h100, 0.35);
    void shade(double w, double top, double low, Color color) =>
        canvas.drawPath(
          Path()
            ..moveTo(x - w * s, y + low * s)
            ..cubicTo(
              x - w * 0.84 * s,
              y + top * s,
              x + w * 0.84 * s,
              y + top * s,
              x + w * s,
              y + low * s,
            )
            ..close(),
          _p(color),
        );
    shade(0.95, -0.05, 0.9, c.n900);
    shade(0.8, 0.08, 0.82, h400);
    circle(x, y + 0.95 * s, 0.26 * s, h100);
  }

  // ---------------------------------------------------------- the sky

  void _shade(Rect r, Color a, Color b, Color d) => canvas.drawRect(
    r,
    Paint()
      ..shader = ui.Gradient.linear(
        r.topCenter,
        r.bottomCenter,
        [a, b, d],
        const [0, 0.5, 1],
      ),
  );

  void _cloud(double x, double y, double s, Color color, double o) {
    // One layer, so overlapping circles do not show through each other.
    canvas.saveLayer(
      Rect.fromLTWH(x - 3 * s, y - 2.5 * s, 7 * s, 4 * s),
      Paint()..color = Colors.black.withValues(alpha: o),
    );
    for (final (dx, dy, r) in const [
      (-1.5, 0.0, 0.62),
      (-0.7, 0.42, 0.86),
      (0.35, 0.62, 1.0),
      (1.35, 0.18, 0.74),
      (2.0, -0.12, 0.5),
    ]) {
      circle(x + dx * s, y - dy * s, r * s, color);
    }
    box(x - 1.5 * s, y - 0.3 * s, 3.5 * s, 0.92 * s, color);
    canvas.restore();
  }

  void _streak(double x, double y, double w, Color color, double o) {
    box(x, y, w, 1.1, color, r: 0.55, o: o);
    box(x + 0.24 * w, y - 1.5, 0.5 * w, 1.1, color, r: 0.55, o: o);
  }

  /// How far the skyline moves for [turn], on a window [w] wide. Six rows of
  /// houses go once around the terrace.
  static (double pan, double round) _pan(double w, double turn) {
    final round = 56.0 * 6 * (w > 90 ? 1.62 : 1);
    return (turn / (2 * pi) * round, round);
  }

  /// Something in the sky at [x], after a turn.
  static double skyX(double x, double w, double turn) {
    final (pan, round) = _pan(w, turn);
    return (x - pan + 24) % round - 24;
  }

  static double sunX(double w, double turn) => skyX(w / 2 + 14, w, turn);

  void weather(double w, double h, double k, [double turn = 0]) {
    // Clouds and stars come back in at the other side.
    double wrap(double x) =>
        turn == 0 ? x : (x - _pan(w, turn).$1 * 0.6 + 24) % (w + 48) - 24;
    canvas
      ..save()
      ..clipRect(Rect.fromLTWH(0, 0, w, h));
    final cw = min(w, 90.0); // clouds keep their size on a wide window
    switch (sky) {
      case Sky.dawn:
        _streak(wrap(0.05 * w), 0.42 * h, 0.3 * w, Colors.white, 0.5 * k);
        _streak(wrap(0.62 * w), 0.26 * h, 0.34 * w, Colors.white, 0.42 * k);
        _streak(wrap(0.36 * w), 0.68 * h, 0.3 * w, Colors.white, 0.5 * k);
      case Sky.sunny:
        _cloud(
          wrap(0.16 * w),
          0.34 * h,
          0.055 * cw + 0.4,
          Colors.white,
          0.8 * k,
        );
        _cloud(
          wrap(0.78 * w),
          0.6 * h,
          0.045 * cw + 0.5,
          Colors.white,
          0.72 * k,
        );
        _cloud(
          wrap(0.36 * w),
          0.84 * h,
          0.035 * cw + 0.4,
          Colors.white,
          0.6 * k,
        );
      case Sky.gloomy:
        final dark = Color.lerp(Colors.black, c.skyT, 0.78)!;
        _cloud(wrap(0.2 * w), 0.1 * h, 0.09 * cw + 0.4, dark, 0.6 * k);
        _cloud(wrap(0.74 * w), 0.17 * h, 0.1 * cw + 0.4, dark, 0.6 * k);
        for (var i = 0; i < 55; i++) {
          final x = (i * 37 % 101) / 100 * w;
          final y = (0.24 + (i * 53 % 97) / 97 * 0.76) * h;
          canvas.drawLine(
            Offset(x, y),
            Offset(x - 0.7, y + 2.6),
            line(c050, 0.18, 0.26 * k),
          );
        }
      case Sky.sunset:
        _streak(wrap(0.0), 0.36 * h, 0.36 * w, h400, 0.34 * k);
        _streak(wrap(0.56 * w), 0.52 * h, 0.4 * w, h200, 0.32 * k);
        _streak(wrap(0.2 * w), 0.74 * h, 0.36 * w, h400, 0.36 * k);
      case Sky.night:
        box(0, 0.4 * h, w, 0.07 * h, c050, o: 0.05 * k);
        box(0, 0.66 * h, w, 0.12 * h, c050, o: 0.05 * k);
      case Sky.starry:
        canvas.drawPath(
          Path()
            ..moveTo(0, 0.75 * h)
            ..cubicTo(0.35 * w, 0.6 * h, 0.6 * w, 0.3 * h, w, 0.05 * h)
            ..lineTo(w, 0.4 * h)
            ..cubicTo(0.7 * w, 0.55 * h, 0.45 * w, 0.85 * h, 0, 1.05 * h)
            ..close(),
          _p(c.j200, 0.07 * k),
        );
        for (final (i, (x, y)) in starSpots.indexed) {
          circle(wrap(x * w), y * h, 0.1 + ((i + 1) % 5) * 0.055, h100, k);
        }
        for (final (fx, fy) in const [
          (0.14, 0.2),
          (0.87, 0.44),
          (0.63, 0.12),
          (0.3, 0.6),
        ]) {
          final x = wrap(fx * w), y = fy * h;
          poly(
            [
              for (final (dx, dy) in const [
                (0.0, 1.3),
                (0.26, 0.26),
                (1.3, 0.0),
                (0.26, -0.26),
                (0.0, -1.3),
                (-0.26, -0.26),
                (-1.3, 0.0),
                (-0.26, 0.26),
              ])
                Offset(x + dx, y - dy),
            ],
            h100,
            k,
          );
        }
    }
    canvas.restore();
  }

  void roofs(double w, double floor, double s, [double turn = 0]) {
    const houses = [
      (0.0, 7.0, 9.0),
      (7.4, 5.0, 14.0),
      (13.0, 8.0, 7.0),
      (21.5, 4.0, 16.0),
      (26.0, 9.0, 10.0),
      (35.4, 6.0, 13.0),
      (41.8, 8.0, 8.0),
      (50.4, 5.6, 12.0),
    ];
    for (var x0 = -(_pan(w, turn).$1 % (56 * s)); x0 < w; x0 += 56 * s) {
      for (final (x, hw, h) in houses) {
        box(x0 + x * s, floor - h * s, hw * s, h * s, c.skyR);
        for (final q in [1, 2]) {
          if ((x * 3 + q * 5 + h).toInt() % 3 != 0) continue;
          box(
            x0 + (x + hw * 0.28 * q) * s,
            floor - (h - 2.2) * s,
            0.9 * s,
            1.2 * s,
            c.skyW,
            o: 0.85,
          );
        }
      }
      box(x0 + 22.4 * s, floor - 18.4 * s, 2.2 * s, 2.4 * s, c.skyR);
      canvas.drawLine(
        Offset(x0 + 10 * s, floor - 14 * s),
        Offset(x0 + 10 * s, floor - 18 * s),
        line(c.skyR, 0.18),
      );
    }
  }

  /// The whole background. With a [floor] it is the terrace, else plain sky.
  /// [world] says that the sun stands in the sky and turns with it. A [place]
  /// other than the roof has its own wall, as high as [base].
  void background(
    double w,
    double h,
    double? floor, {
    double turn = 0,
    bool world = false,
    Place? place,
    double? base,
  }) {
    if (floor == null) {
      _shade(
        Rect.fromLTWH(0, 0, w, h),
        c.skyT,
        c.skyM,
        Color.lerp(c.skyB, c.skyM, 0.52)!,
      );
      if (sky == Sky.sunny) sun(w - 1, 3, 7);
      return weather(w, h, 0.5);
    }
    final wide = w > 90;
    canvas.drawRect(Rect.fromLTWH(0, 0, w, h), _p(c.skyB));
    _shade(Rect.fromLTWH(0, 0, w, floor), c.skyT, c.skyM, c.skyB);
    if (sky == Sky.sunset) sun(skyX(0.24 * w, w, turn), floor - 10.75, 6.25);
    if (sky == Sky.night) {
      crescent(skyX(0.88 * w, w, turn), 0.62 * (floor - 9), 2.75);
    }
    weather(w, floor, 1, turn);
    final wall = place?.wall;
    if (world && day && wall == null) sun(sunX(w, turn), 21, 3.4);
    roofs(w, floor, wide ? 1.62 : 1, turn);
    if (wall == null) {
      box(0, floor - 1.6, w, 1.7, Color.lerp(c.n900, c.skyR, 0.7)!);
    } else {
      walls(place!, w, floor, base ?? floor, _pan(w, turn).$1);
    }
    final ground = Rect.fromLTWH(0, floor, w, max(0, h - floor));
    canvas.drawRect(
      ground,
      Paint()
        ..shader = ui.Gradient.linear(
          ground.topCenter,
          ground.bottomCenter,
          place?.low == null
              ? [c.skyF, c.skyG]
              : [place!.low!, Color.lerp(place.low, c.skyG, 0.35)!],
        ),
    );
    if (wide || world) return;
    for (var i = 1; i <= 6; i++) {
      final y = floor + i * i * 1.6;
      canvas.drawLine(Offset(0, y), Offset(w, y), line(c.skyR, 0.14, 0.35));
    }
  }
}
