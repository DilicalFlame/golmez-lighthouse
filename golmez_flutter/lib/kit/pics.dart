import 'dart:math';

import 'kit.dart';

typedef _F = FontAwesomeIcons;

const _ink = 0.55; // the outline of every picture

/// Shapes with the dark outline that buttons and stars have, in a 10 by 10 box.
extension on Pen {
  void ink(Path p, Color color) => canvas
    ..drawPath(p, line(c.n900, _ink * 2)..strokeJoin = StrokeJoin.round)
    ..drawPath(p, Paint()..color = color);
  void card(
    double x,
    double y,
    double w,
    double h,
    Color color, [
    double r = 1,
  ]) => ink(
    Path()..addRRect(
      RRect.fromRectAndRadius(Rect.fromLTWH(x, y, w, h), Radius.circular(r)),
    ),
    color,
  );
  void ball(double x, double y, double r, Color color) => ink(
    Path()..addOval(Rect.fromCircle(center: Offset(x, y), radius: r)),
    color,
  );
  void cut(List<double> xy, Color color) => ink(
    Path()..addPolygon([
      for (var i = 0; i < xy.length; i += 2) Offset(xy[i], xy[i + 1]),
    ], true),
    color,
  );
  void stroke(List<double> xy, Color color, double w) => canvas.drawPath(
    Path()..addPolygon([
      for (var i = 0; i < xy.length; i += 2) Offset(xy[i], xy[i + 1]),
    ], false),
    line(color, w)..strokeJoin = StrokeJoin.round,
  );

  /// A thick line with an outline: handles, arms, arrows.
  void rod(List<double> xy, Color color, double w) => this
    ..stroke(xy, c.n900, w + 2 * _ink)
    ..stroke(xy, color, w);
  void strike() => rod([1.6, 8.6, 8.4, 1.4], _red, 0.7);
  void tilted(double degrees, void Function() draw) {
    canvas
      ..save()
      ..translate(5, 5)
      ..rotate(degrees * pi / 180)
      ..translate(-5, -5);
    draw();
    canvas.restore();
  }

  void says(double x, double y, double w, double h, Color color) {
    ink(
      Path.combine(
        PathOperation.union,
        Path()..addRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(x, y, w, h),
            const Radius.circular(1.4),
          ),
        ),
        Path()..addPolygon([
          Offset(x + 1.4, y + h - 0.4),
          Offset(x + 1.4, y + h + 1.8),
          Offset(x + 3.6, y + h - 0.4),
        ], true),
      ),
      color,
    );
  }

  void puff(double x, double y, double s, Color color) => ink(
    [
      for (final (dx, dy, r) in [
        (-1.8, 0.0, 1.3),
        (0.0, -0.8, 1.8),
        (1.9, 0.0, 1.3),
      ])
        Path()..addOval(
          Rect.fromCircle(
            center: Offset(x + dx * s, y + dy * s),
            radius: r * s,
          ),
        ),
      Path()
        ..addRect(Rect.fromLTWH(x - 1.8 * s, y - 0.2 * s, 3.7 * s, 1.5 * s)),
    ].reduce((p, q) => Path.combine(PathOperation.union, p, q)),
    color,
  );

  /// A chit with two lines on it.
  void note(double x, double y, double w, Color color, double degrees) {
    canvas
      ..save()
      ..translate(x, y)
      ..rotate(degrees * pi / 180);
    card(-w / 2, -w * 0.36, w, w * 0.72, color, 0.3);
    stroke([-w * .3, -w * .12, w * .3, -w * .12], h800, 0.4);
    stroke([-w * .3, w * .12, w * .05, w * .12], h800, 0.4);
    canvas.restore();
  }
}

const _red = Color(0xFFC9372C);
Color get _plum => brand.j400;
Color get _lilac => brand.j200;

/// The game's own drawing for an icon. Menus stay icons only where no drawing
/// says it better.
final Map<FaIconData, void Function(Pen p)> pics = {
  // Who lives here.
  _F.gavel: (p) => p.owl(5, 9.7, 4.3),
  _F.graduationCap: (p) => p.monkey(4.6, 9.6, 4.6),
  _F.paw: (p) => p.monkey(4.6, 9.6, 4.6),
  _F.robot: (p) => p.tota(5, 9.7, 4.6),
  _F.feather: (p) => p.tota(5, 9.7, 4.6),
  _F.users: (p) => p
    ..face(5, 2.9, 4.2, 2.2)
    ..face(4, 7.1, 4.2, 2.2)
    ..face(2, 5, 6.6, 2.6),
  _F.userGroup: (p) => p
    ..face(7, 2.5, 6.4, 2)
    ..face(8, 7.5, 6.4, 2)
    ..face(6, 5, 3.4, 2),
  _F.user: (p) => p.face(2, 5, 5, 3.9),
  _F.solidUser: (p) => p.face(3, 5, 5, 3.9),
  _F.userTie: (p) => p.face(4, 5, 5, 3.9),
  _F.userSlash: (p) => p
    ..face(3, 5, 5, 3.9)
    ..strike(),
  // Kinds of table.
  _F.circleDot: (p) {
    for (var i = 0; i < 5; i++) {
      final a = -pi / 2 + i * 2 * pi / 5;
      p.ball(
        5 + 3.7 * cos(a),
        5.1 + 3.7 * sin(a),
        0.95,
        i.isEven ? _plum : h200,
      );
    }
    p
      ..ball(5, 5.1, 2.6, h600)
      ..circle(5, 5.1, 1.5, h400, 0.6);
  },
  _F.bolt: (p) => p
    ..face(3, 2.4, 6.2, 2.1)
    ..face(5, 7.6, 6.2, 2.1)
    ..cut([5.8, 0.8, 3.6, 4.4, 5, 4.4, 4.3, 7.4, 6.8, 3.4, 5.3, 3.4], h400),
  _F.hatWizard: (p) => p
    ..cut([5.9, 0.9, 7.9, 7.4, 2.1, 7.4], _plum)
    ..card(0.9, 7, 8.2, 1.8, _plum, 0.9)
    ..box(2.6, 6, 4.9, 1.1, h400)
    ..star(5.2, 4.2, 1, h200, border: 0.15),
  _F.wrench: (p) => p.tilted(-6, () {
    p
      ..card(2, 1.2, 6, 7.8, c050, 0.5)
      ..stroke([3.2, 3, 6.6, 3], h800, 0.4)
      ..stroke([5.6, 1.2, 4.4, 3.8, 5.9, 5.4, 4.6, 9], _red, 0.5)
      ..tilted(-38, () => p.card(2.7, 4.3, 4.8, 1.7, h200, 0.8));
  }),
  _F.microphoneSlash: (p) => p
    ..face(8, 5, 5, 3.9)
    ..card(3, 6, 4, 1.5, h200, 0.6),
  _F.tableCellsLarge: (p) {
    for (final (x, y) in [(2.7, 2.8), (7.3, 2.8), (2.7, 7.3), (7.3, 7.3)]) {
      p
        ..ball(x, y, 1.6, h600)
        ..circle(x, y, 0.8, h400);
    }
  },
  // On the table.
  _F.mugHot: (p) => p.chai(5, 9.2, 4.5, 4),
  _F.scroll: (p) => p
    ..note(4.6, 3.8, 6, h200, -8)
    ..note(5.4, 6.4, 6, c050, 7),
  _F.shuffle: (p) => p
    ..note(3.6, 3, 5, h400, -12)
    ..note(6.4, 7, 5, c050, 10),
  _F.lightbulb: (p) => p
    ..card(3.7, 6.4, 2.6, 2.6, c200, 0.6)
    ..ball(5, 4, 2.9, h400)
    ..circle(4, 3.1, 0.7, c050, 0.8),
  _F.triangleExclamation: (p) => p
    ..cut([5, 1.2, 9, 8.6, 1, 8.6], h400)
    ..stroke([5, 4, 5, 5.9], p.c.n900, 0.9)
    ..circle(5, 7.4, 0.5, p.c.n900),
  _F.sliders: (p) {
    for (final (y, x) in [(2.4, 6.6), (5.0, 3.2), (7.6, 5.8)]) {
      p
        ..rod([1.4, y, 8.6, y], _lilac, 0.5)
        ..ball(x, y, 1, h400);
    }
  },
  _F.comment: (p) => p
    ..says(1.2, 1.6, 7.6, 5.4, _lilac)
    ..stroke([3, 3.5, 7, 3.5], p.c.n900, 0.5)
    ..stroke([3, 5.1, 5.6, 5.1], p.c.n900, 0.5),
  _F.comments: (p) => p
    ..says(3, 1, 6, 4, _plum)
    ..says(1, 4, 5.6, 3.6, c050),
  _F.link: (p) => p.tilted(-35, () {
    for (final (x, color) in [(1.2, h400), (4.6, _lilac)]) {
      p.canvas
        ..drawRRect(_loop(x), p.line(p.c.n900, 2))
        ..drawRRect(_loop(x), p.line(color, 0.95));
    }
  }),
  // Sizes of topic.
  _F.house: (p) => p
    ..card(2.2, 4.4, 5.6, 4.6, c050, 0.4)
    ..cut([5, 0.9, 9.2, 4.9, 0.8, 4.9], _plum)
    ..card(4.1, 6.2, 1.8, 2.8, h600, 0.3),
  _F.buildingColumns: (p) {
    p
      ..cut([5, 0.9, 9, 3.6, 1, 3.6], h400)
      ..card(1.8, 3.8, 6.4, 4.4, c100, 0.2);
    for (final x in [2.6, 4.5, 6.4]) {
      p.box(x, 4.2, 1, 4, _plum);
    }
    p.card(1, 8, 8, 1.1, h600, 0.3);
  },
  _F.earthAsia: (p) => p
    ..ball(5, 5, 3.9, const Color(0xFF4AA3DF))
    ..oval(3.8, 3.4, 1.7, 1.1, h400)
    ..oval(6.6, 5.9, 1.5, 1.8, h400)
    ..oval(3.2, 6.8, 0.9, 0.7, h400),
  _F.solidHeart: (p) => p.ink(
    Path()
      ..moveTo(5, 9)
      ..cubicTo(-1.5, 4.6, 1.6, -0.6, 5, 2.6)
      ..cubicTo(8.4, -0.6, 11.5, 4.6, 5, 9),
    const Color(0xFFD9536F),
  ),
  _F.heartCrack: (p) => p.puff(5, 5.4, 1.5, _lilac),
  _F.briefcase: (p) => p
    ..card(3.5, 1.4, 3, 2.4, h200, 0.6)
    ..card(1, 3, 8, 5.8, h600, 0.9)
    ..box(1, 5.3, 8, 0.6, h800)
    ..card(4.3, 4.9, 1.4, 1.4, h400, 0.3),
  // Shapes of plan.
  _F.diagramProject: (p) => p
    ..stroke([5, 3, 5, 5, 2.6, 7, 5, 5, 7.4, 7], p.c.n900, 0.6)
    ..card(2.8, 0.9, 4.4, 2, h400, 0.6)
    ..cut([5, 3.6, 7, 5, 5, 6.4, 3, 5], _lilac)
    ..card(0.8, 7.2, 3.6, 1.9, c050, 0.5)
    ..card(5.6, 7.2, 3.6, 1.9, h200, 0.5),
  _F.listOl: (p) {
    for (final (i, color) in [h400, _lilac, h200].indexed) {
      p.card(0.9 + i * 2.8, 6.4 - i * 2.4, 2.6, 2.6 + i * 2.4, color, 0.3);
    }
  },
  _F.bullhorn: (p) => p.tilted(-12, () {
    p
      ..card(3, 5.6, 1.6, 3.4, h800, 0.4)
      ..cut([1.6, 3.8, 4.2, 3.8, 8.6, 1.4, 8.6, 8.4, 4.2, 6.2, 1.6, 6.2], h400)
      ..card(8, 1.2, 1.1, 7.4, _plum, 0.5);
  }),
  _F.penRuler: (p) {
    for (var i = 0; i < 8; i++) {
      final a = i * pi / 4;
      p.ball(4.2 + 2.7 * cos(a), 5.8 + 2.7 * sin(a), 0.75, _lilac);
    }
    p
      ..circle(4.2, 5.8, 2.7, _lilac)
      ..ball(4.2, 5.8, 1.1, p.c.n900)
      ..star(7.6, 2.6, 1.9, h400);
  },
  _F.image: (p) => p
    ..card(1.6, 0.9, 6.8, 8.2, _plum, 0.6)
    ..circle(5, 4, 2, h400)
    ..stroke([3, 7.4, 7, 7.4], c050, 0.7),
  _F.masksTheater: (p) => p
    ..tilted(14, () => p._mask(4, 0.4, _lilac, false))
    ..tilted(-10, () => p._mask(0.8, 2.2, h400, true)),
  // Getting things done.
  _F.pen: (p) => p.tilted(45, () {
    p
      ..cut([3.7, 7.2, 6.3, 7.2, 5, 9.9], h100)
      ..card(3.7, 1.4, 2.6, 5.9, h400, 0.2)
      ..card(3.7, 0.1, 2.6, 1.6, const Color(0xFFD9536F), 0.5)
      ..circle(5, 9.4, 0.4, p.c.n900);
  }),
  _F.wandMagicSparkles: (p) => p
    ..rod([1.6, 8.6, 5.4, 4.6], _plum, 1)
    ..star(6.5, 3.4, 2.6, h400),
  _F.solidStar: (p) => p.star(5, 5.2, 3.9, h400, border: _ink),
  _F.crown: (p) => p
    ..cut([1.2, 3, 3.4, 5, 5, 1.6, 6.6, 5, 8.8, 3, 8, 8.4, 2, 8.4], h400)
    ..circle(5, 6.6, 0.7, _plum),
  _F.trophy: _cup,
  _F.award: _cup,
  _F.handshake: (p) => p
    ..face(1, 2.7, 6.3, 2.3)
    ..face(7, 7.3, 6.3, 2.3)
    ..star(5, 2.5, 1.7, h400),
  _F.chartPie: (p) => p
    ..puff(5.2, 4.4, 1.55, c050)
    ..ball(2.6, 8.4, 0.6, c050)
    ..box(3.4, 3.6, 0.9, 2.2, h400)
    ..box(4.8, 2.6, 0.9, 3.2, _plum)
    ..box(6.2, 4.2, 0.9, 1.6, h600),
  _F.gift: (p) => p
    ..card(1.6, 4.4, 6.8, 4.6, _plum, 0.4)
    ..card(1.1, 3, 7.8, 1.9, _lilac, 0.4)
    ..box(4.4, 3, 1.2, 6, h400)
    ..ball(3.8, 2, 0.9, h400)
    ..ball(6.2, 2, 0.9, h400),
  _F.layerGroup: (p) => p
    ..tilted(-16, () => p.card(2.4, 1.6, 4.8, 6.8, _plum, 0.7))
    ..tilted(0, () => p.card(2.7, 1.5, 4.8, 6.8, _lilac, 0.7))
    ..tilted(14, () {
      p
        ..card(3, 1.6, 4.8, 6.8, c050, 0.7)
        ..star(5.4, 5, 1.2, h400, border: 0.2);
    }),
  _F.chair: (p) => p
    ..rod([3.2, 5.4, 2.4, 9], p.c.n900, 0.4)
    ..rod([6.8, 5.4, 7.6, 9], p.c.n900, 0.4)
    ..card(1.6, 3.6, 6.8, 2, _plum, 1),
  _F.plus: (p) => p
    ..ball(5, 5, 3.7, h400)
    ..stroke([5, 3.2, 5, 6.8], p.c.n900, 1)
    ..stroke([3.2, 5, 6.8, 5], p.c.n900, 1),
  // The weather of a plan: did it work?
  _F.check: (p) => p
    ..ball(5, 5, 4, c050)
    ..circle(5, 5, 2.9, h400),
  _F.circleHalfStroke: (p) => p
    ..ball(6.2, 3.8, 2.6, h400)
    ..puff(4.4, 6.8, 1.15, c050),
  _F.xmark: (p) {
    p.puff(5, 4.4, 1.4, _lilac);
    for (final x in [2.8, 5.0, 7.2]) {
      p.rod([x, 8, x - 0.6, 9.2], const Color(0xFF4AA3DF), 0.4);
    }
  },
  // Around the house.
  _F.doorOpen: (p) => p
    ..card(2, 1, 6, 8, p.c.n800, 0.4)
    ..cut([2, 1, 6.2, 2.2, 6.2, 9.6, 2, 9], h600)
    ..circle(5.4, 5.8, 0.4, h200),
  _F.calendarWeek: (p) => p
    ..card(1.2, 2, 7.6, 7, c050, 0.8)
    ..card(1.2, 2, 7.6, 2.2, _plum, 0.8)
    ..rod([3.2, 1.2, 3.2, 2.6], h400, 0.4)
    ..rod([6.8, 1.2, 6.8, 2.6], h400, 0.4)
    ..star(5, 6.6, 1.3, h400, border: 0.2),
  _F.clock: (p) => p
    ..ball(5, 5, 3.9, h400)
    ..circle(5, 5, 2.9, c050)
    ..stroke([5, 3.2, 5, 5, 6.4, 5.8], p.c.n900, 0.6),
  _F.tv: (p) => p
    ..card(3.6, 7.4, 2.8, 1.6, h800, 0.4)
    ..card(0.8, 1.4, 8.4, 6, _plum, 0.8)
    ..sunmark(2.4, 7, 5.2),
  _F.lock: (p) => p
    ..rod(
      [3.2, 4.6, 3.2, 2.8, 4.2, 1.6, 5.8, 1.6, 6.8, 2.8, 6.8, 4.6],
      c200,
      0.8,
    )
    ..card(1.8, 4.4, 6.4, 4.6, h400, 0.8)
    ..circle(5, 6.3, 0.7, p.c.n900)
    ..stroke([5, 6.4, 5, 7.5], p.c.n900, 0.5),
  _F.key: (p) => p.tilted(-45, () {
    p
      ..rod([5, 5, 5, 9.4], h400, 0.7)
      ..rod([5, 9, 6.6, 9], h400, 0.6)
      ..rod([5, 7.4, 6.4, 7.4], h400, 0.6)
      ..ball(5, 2.8, 2.2, h400)
      ..circle(5, 2.8, 0.8, p.c.n900);
  }),
  _F.gear: (p) {
    for (var i = 0; i < 8; i++) {
      final a = i * pi / 4;
      p.ball(5 + 3.2 * cos(a), 5 + 3.2 * sin(a), 0.85, _lilac);
    }
    p
      ..circle(5, 5, 3.3, _lilac)
      ..ball(5, 5, 1.2, h400);
  },
  _F.envelope: (p) => p
    ..card(1, 2.2, 8, 5.8, c050, 0.6)
    ..stroke([1.3, 2.7, 5, 5.6, 8.7, 2.7], p.c.n900, 0.5)
    ..ball(5, 5.7, 0.9, _red),
  _F.paperPlane: (p) => p
    ..cut([0.8, 4.8, 9.2, 1.2, 6.6, 8.8, 4.4, 6.2], c050)
    ..cut([9.2, 1.2, 4.4, 6.2, 4, 8.8], _lilac),
  _F.microphone: (p) => p
    ..rod([5, 8, 5, 9], _plum, 0.6)
    ..rod([2.6, 5, 3, 7, 5, 8, 7, 7, 7.4, 5], _plum, 0.5)
    ..card(3.4, 0.9, 3.2, 5.8, h400, 1.6)
    ..stroke([4.2, 3, 5.8, 3], p.c.n900, 0.35)
    ..stroke([4.2, 4.4, 5.8, 4.4], p.c.n900, 0.35),
  _F.eye: _eye,
  _F.eyeSlash: (p) => p
    .._see()
    ..strike(),
  _F.keyboard: (p) {
    p.card(0.8, 2.6, 8.4, 5, _lilac, 0.8);
    for (var i = 0; i < 8; i++) {
      p.box(1.8 + (i % 4) * 1.7, 3.5 + (i ~/ 4) * 1.4, 1.2, 0.9, c050, r: 0.2);
    }
    p.box(3, 6.3, 4, 0.7, h400, r: 0.2);
  },
  _F.download: (p) => p
    ..card(1.4, 5, 7.2, 4, h600, 0.6)
    ..cut([
      4.1,
      0.9,
      5.9,
      0.9,
      5.9,
      3.6,
      7.6,
      3.6,
      5,
      6.6,
      2.4,
      3.6,
      4.1,
      3.6,
    ], h400),
  _F.wind: (p) => p.puff(5, 5.4, 1.6, c050),
  _F.closedCaptioning: (p) => p
    ..says(1, 1.6, 8, 5.4, h400)
    ..stroke([2.8, 3.6, 7.2, 3.6], p.c.n900, 0.6)
    ..stroke([2.8, 5.2, 5.4, 5.2], p.c.n900, 0.6),
  _F.hand: (p) => p
    ..rod([3.4, 5.4, 3.2, 2.6], skA, 0.8)
    ..rod([4.8, 5, 4.8, 1.6], skA, 0.8)
    ..rod([6.2, 5, 6.4, 2.2], skA, 0.8)
    ..rod([6.6, 7, 8.4, 5], skA, 0.8)
    ..card(2.8, 4.6, 4.2, 4.4, skA, 1.4),
  _F.arrowsRotate: _again,
  _F.arrowRotateRight: _again,
  _F.circleCheck: (p) => p
    ..ball(5, 5, 3.8, h400)
    ..stroke([3.1, 5.2, 4.5, 6.6, 7, 3.6], p.c.n900, 0.9),
  _F.commentSlash: (p) => p
    ..says(1.2, 1.8, 7.6, 5, _lilac)
    ..strike(),
  _F.exclamation: (p) => pics[_F.triangleExclamation]!(p),
  _F.quoteLeft: (p) => pics[_F.comment]!(p),
  _F.ellipsis: (p) => p
    ..ball(2.2, 5, 0.9, h400)
    ..ball(5, 5, 0.9, _lilac)
    ..ball(7.8, 5, 0.9, h200),
  _F.userSecret: (p) => p
    ..face(7, 5, 5.6, 3.4)
    ..card(1.8, 4.6, 6.4, 1.6, p.c.n800, 0.8)
    ..circle(3.8, 5.4, 0.45, c050)
    ..circle(6.2, 5.4, 0.45, c050)
    ..card(2.6, 0.9, 4.8, 2.4, _plum, 0.8)
    ..card(1, 2.6, 8, 1, _plum, 0.5),
  _F.flag: (p) => p
    ..cut([2.6, 1.4, 8.8, 2.6, 7, 4.2, 8.6, 6, 2.6, 5.8], _red)
    ..rod([2.4, 1, 2.4, 9.2], h600, 0.6),
  _F.forward: (p) => p
    ..cut([1.2, 2, 5, 5, 1.2, 8], h400)
    ..cut([5.2, 2, 9, 5, 5.2, 8], _lilac),
  _F.laptop: (p) => p
    ..card(1.8, 1.8, 6.4, 4.8, _plum, 0.6)
    ..circle(5, 4.2, 1.1, h400)
    ..card(0.7, 6.9, 8.6, 1.3, c200, 0.6),
  _F.phone: (p) => p
    ..card(2.7, 0.9, 4.6, 8.2, _plum, 0.9)
    ..box(3.3, 2, 3.4, 5.2, c050)
    ..circle(5, 8.2, 0.35, h400),
  _F.moon: (p) => p.ink(
    Path.combine(
      PathOperation.difference,
      Path()..addOval(Rect.fromCircle(center: const Offset(5, 5), radius: 3.9)),
      Path()
        ..addOval(Rect.fromCircle(center: const Offset(7, 3.8), radius: 3.3)),
    ),
    h400,
  ),
  _F.route: (p) => p
    ..rod([2, 8, 4, 5, 6.4, 6, 8, 2.6], _lilac, 0.6)
    ..ball(2, 8, 1, h400)
    ..ball(8, 2.4, 1.1, _red),
  _F.reply: (p) => p.cut([
    0.9, 4.6, 4.6, 1.2, 4.6, 3.2, 8.8, 3.6, 8.8, 8.4, 7, 6.2, 4.6, 6, 4.6, 8, //
  ], _lilac),
  _F.scaleBalanced: (p) => p
    ..rod([5, 1.4, 5, 8.6], h600, 0.5)
    ..rod([1.8, 2.6, 8.2, 2.6], h600, 0.4)
    ..card(2.8, 8.2, 4.4, 1, h800, 0.4)
    ..cut([0.7, 5.4, 3.9, 5.4, 3, 6.8, 1.6, 6.8], h400)
    ..cut([6.1, 5.4, 9.3, 5.4, 8.4, 6.8, 7, 6.8], h400),
  _F.trash: (p) => p
    ..cut([2.2, 3.2, 7.8, 3.2, 7.2, 9, 2.8, 9], _lilac)
    ..card(1.4, 2, 7.2, 1.3, _plum, 0.5)
    ..stroke([4, 4.8, 4.2, 7.6], p.c.n900, 0.4)
    ..stroke([6, 4.8, 5.8, 7.6], p.c.n900, 0.4),
  _F.tag: (p) => p
    ..note(4.8, 5.6, 7, c050, 6)
    ..tilted(20, () => p.oval(6.8, 3, 0.8, 2.4, h400)),
};

RRect _loop(double x) => RRect.fromRectAndRadius(
  Rect.fromLTWH(x, 3.6, 4.2, 2.8),
  const Radius.circular(1.4),
);

void _cup(Pen p) => p
  ..rod([2.6, 2.4, 1, 2.4, 1.6, 4.6, 3.4, 5], h200, 0.5)
  ..rod([7.4, 2.4, 9, 2.4, 8.4, 4.6, 6.6, 5], h200, 0.5)
  ..rod([5, 6, 5, 8], h600, 0.8)
  ..card(3, 7.9, 4, 1.2, _plum, 0.4)
  ..cut([2.6, 1.2, 7.4, 1.2, 6.8, 5, 5.8, 6.4, 4.2, 6.4, 3.2, 5], h400);

void _again(Pen p) {
  final arc = [
    for (var i = 0; i <= 14; i++)
      for (final v in [
        5 + 3 * cos(-0.4 + i * pi / 9),
        5 + 3 * sin(-0.4 + i * pi / 9),
      ])
        v,
  ];
  p
    ..rod(arc, _plum, 1)
    ..cut([5.9, 5.2, 9.6, 4.8, 7.4, 1.6], h400);
}

void _eye(Pen p) => p._see();

extension on Pen {
  void _see() {
    ink(
      Path()
        ..moveTo(0.9, 5)
        ..quadraticBezierTo(5, -0.4, 9.1, 5)
        ..quadraticBezierTo(5, 10.4, 0.9, 5),
      c050,
    );
    circle(5, 5, 1.9, _plum);
    circle(5, 5, 0.9, c.n900);
  }

  void _mask(double x, double y, Color color, bool glad) {
    ink(
      Path()
        ..moveTo(x, y)
        ..quadraticBezierTo(x + 2.6, y + 1, x + 5.2, y)
        ..cubicTo(x + 5.6, y + 4, x + 4.2, y + 6.4, x + 2.6, y + 6.6)
        ..cubicTo(x + 1, y + 6.4, x - 0.4, y + 4, x, y),
      color,
    );
    circle(x + 1.6, y + 2.4, 0.5, c.n900);
    circle(x + 3.6, y + 2.4, 0.5, c.n900);
    final bend = glad ? 1.4 : -1.2;
    canvas.drawPath(
      Path()
        ..moveTo(x + 1.4, y + (glad ? 4 : 4.9))
        ..quadraticBezierTo(
          x + 2.6,
          y + (glad ? 4 : 4.9) + bend,
          x + 3.8,
          y + (glad ? 4 : 4.9),
        ),
      line(c.n900, 0.5),
    );
  }
}

/// The drawing for [icon], [size] wide. Falls back to the plain icon.
class Pic extends StatelessWidget {
  const Pic(this.icon, this.size, {super.key, this.color});
  final FaIconData icon;
  final double size;
  final Color? color;
  @override
  Widget build(BuildContext context) => switch (pics[icon]) {
    final draw? => Art(size, size, (p) {
      p.canvas.scale(size / 10);
      draw(p);
    }),
    // A letter's points are about a third of the page's millimetres.
    null => SizedBox.square(
      dimension: size * context.u,
      child: Center(child: Ic(icon, size * 1.7, color: color)),
    ),
  };
}

typedef Choice = ({
  FaIconData icon,
  String name,
  String? sub,
  bool on,
  VoidCallback onTap,
});

/// Things to choose from, two in a row: a picture, a name, a few words.
class Tiles extends StatelessWidget {
  const Tiles(this.all, {super.key, this.pic = 11});
  final List<Choice> all;
  final double pic;
  @override
  Widget build(BuildContext context) {
    final u = context.u;
    Widget tile(Choice t) => Expanded(
      child: Pan(
        color: t.on ? h400 : c050,
        selected: t.on ? true : null,
        label: t.sub == null ? t.name : '${t.name}. ${t.sub}',
        onTap: t.onTap,
        pad: const EdgeInsets.fromLTRB(1, 1.8, 1, 1.8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Pic(t.icon, pic, color: context.c.j600),
            const Gap(0.8),
            Tx.al(t.name, F.bd, color: context.c.n800, align: TextAlign.center),
            if (t.sub != null)
              Tx(t.sub!, F.cap, w: 700, color: h800, align: TextAlign.center),
          ],
        ),
      ),
    );
    return Column(
      children: [
        for (var i = 0; i < all.length; i += 2)
          Padding(
            padding: EdgeInsets.only(bottom: 1.6 * u),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 2 * u,
                children: [
                  tile(all[i]),
                  if (i + 1 < all.length) tile(all[i + 1]),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
