import 'dart:math';

import 'flutter.dart';
import 'palette.dart';
import 'scene.dart';
import 'tikz.dart';

/// Where a table stands. Only for looking at: no place changes a clock, a
/// score or the owl. The same drawings are in `payments/art.tex` of the spec.
class Place {
  const Place(this.name, this.sky, this.wood, this.says, [this.low, this.wall]);
  final String name, wood, says;

  /// Its light, which also decides how words are coloured on it.
  final Sky sky;

  /// The floor. Null keeps the terrace's own.
  final Color? low;

  /// One stretch of wall, 40 wide, standing on 0 with y up. Null is the city.
  final void Function(Pen p)? wall;

  /// No lights on strings indoors.
  bool get inside => wall == _train || wall == _books;
}

const places = {
  'roof': Place('City roof', Sky.sunny, 'mango', 'Same roof, same friends.'),
  'stall': Place(
    'Chai stall',
    Sky.dawn,
    'brass',
    'Two cutting and one bun maska!',
    Color(0xFFCB9C80),
    _stall,
  ),
  'train': Place(
    'Night train',
    Sky.night,
    'night',
    'Wake me when chai comes.',
    Color(0xFF2A1E4C),
    _train,
  ),
  'rain': Place(
    'Monsoon balcony',
    Sky.gloomy,
    'mango',
    'Who is making pakoras?',
    Color(0xFF5E4A3E),
    _rain,
  ),
  'books': Place(
    'Old library',
    Sky.sunset,
    'brass',
    'Shh. Whisper your ideas.',
    Color(0xFF6A2A14),
    _books,
  ),
  'court': Place(
    'Courtyard',
    Sky.dawn,
    'marble',
    'Nani says eat first.',
    Color(0xFFDDB46A),
    _court,
  ),
};
Place placeOf(String? id) => places[id] ?? places['roof']!;

/// What friends say about a chair or a cup.
const chairs = {
  'stool': ('Wooden stool', 'A classic.'),
  'wedding': ('Wedding chair', 'Whose wedding is that from?'),
  'mooda': ('Cane mooda', 'My nani has that one!'),
  'school': ('School chair', 'Last bench, please.'),
  'bean': ('Bean bag', 'Is that a bean bag?'),
  'arm': ('Armchair', 'Make way for grandfather.'),
};
const cups = {
  'glass': ('Cutting glass', 'Half is enough.'),
  'kulhad': ('Kulhad', 'I can smell the rain in it.'),
  'steel': ('Steel tumbler', 'Careful, it is hot!'),
  'enamel': ('Enamel mug', 'Like at camp.'),
  'coconut': ('Coconut', 'Who brought the beach?'),
};

// Letters after a colour: w is the width of a line, r a round corner.
const _seatArt = {
  'stool': '''
draw[n900,w=0.26,cap] (-0.6,1.2) -- (-0.85,0.08);
draw[n900,w=0.26,cap] (0.6,1.2) -- (0.85,0.08);
draw[n900,w=0.26,cap] (0,1.1) -- (0,0);
fill[n900] (0,1.3) ellipse (1.08 and 0.4);
fill[h600] (0,1.3) ellipse (0.94 and 0.28);
fill[h400] (0,1.38) ellipse (0.94 and 0.26);''',
  'wedding': '''
draw[n900,w=0.26,cap] (-0.75,1.2) -- (-0.95,0.08);
draw[n900,w=0.26,cap] (0.75,1.2) -- (0.95,0.08);
fill[n900,r=0.36] (-1.08,1.1) rectangle (1.08,3.3);
fill[tBad!85!h400,r=0.26] (-0.93,1.2) rectangle (0.93,3.15);
fill[n900,o=0.75,r=0.07] (-0.49,1.75) rectangle (-0.31,2.75);
fill[n900,o=0.75,r=0.07] (-0.09,1.75) rectangle (0.09,2.75);
fill[n900,o=0.75,r=0.07] (0.31,1.75) rectangle (0.49,2.75);
fill[n900] (0,1.2) ellipse (1.2 and 0.42);
fill[tBad!70!h200] (0,1.26) ellipse (1.05 and 0.3);''',
  'mooda': '''
fill[n900] (-1.05,1.45) -- (-0.62,0.75) -- (-1.05,0) -- (1.05,0) -- (0.62,0.75) -- (1.05,1.45) -- cycle;
fill[h200] (-0.9,1.4) -- (-0.48,0.75) -- (-0.88,0.12) -- (0.88,0.12) -- (0.48,0.75) -- (0.9,1.4) -- cycle;
draw[h600,w=0.09] (-0.75,1.4) -- (0.75,0.12);
draw[h600,w=0.09] (-0.37,1.4) -- (0.37,0.12);
draw[h600,w=0.09] (0,1.4) -- (0,0.12);
draw[h600,w=0.09] (0.37,1.4) -- (-0.37,0.12);
draw[h600,w=0.09] (0.75,1.4) -- (-0.75,0.12);
fill[n900] (0,1.48) ellipse (1.12 and 0.42);
fill[j400] (0,1.52) ellipse (0.98 and 0.3);
fill[h400] (0,1.52) ellipse (0.5 and 0.14);''',
  'school': '''
draw[n900,w=0.26,cap] (-0.7,1.2) -- (-0.8,0.08);
draw[n900,w=0.26,cap] (0.7,1.2) -- (0.8,0.08);
draw[n900,w=0.26,cap] (-0.75,1.2) -- (-0.8,3);
draw[n900,w=0.26,cap] (0.6,1.2) -- (0.62,3);
fill[n900,r=0.15] (-1,2.25) rectangle (0.85,3.2);
fill[h400,r=0.1] (-0.87,2.38) rectangle (0.72,3.07);
fill[n900,r=0.12] (-0.95,1.02) rectangle (0.95,1.42);
fill[h400] (-0.82,1.14) rectangle (0.82,1.3);
draw[n900,w=0.26,cap] (1,1.2) -- (1.15,2);
fill[n900,r=0.12] (0.45,1.85) rectangle (1.75,2.2);
fill[h200] (0.57,1.95) rectangle (1.63,2.1);''',
  'bean': '''
fill[n900] (-1.4,0.1) .. controls (-1.75,1.3) and (-0.9,2.2) .. (-0.2,2.75) .. controls (0.25,3.05) and (0.7,2.6) .. (0.85,2.1) .. controls (1.75,1.6) and (1.7,0.5) .. (1.4,0.1) .. controls (0.9,-0.15) and (-0.9,-0.15) .. (-1.4,0.1) -- cycle;
fill[j400] (-1.25,0.2) .. controls (-1.55,1.25) and (-0.8,2.05) .. (-0.1,2.58) .. controls (0.25,2.8) and (0.55,2.5) .. (0.7,2) .. controls (1.55,1.5) and (1.5,0.6) .. (1.25,0.2) .. controls (0.8,0) and (-0.8,0) .. (-1.25,0.2) -- cycle;
fill[j200] (-0.75,1.05) .. controls (-0.55,1.7) and (-0.1,2.2) .. (0.25,2.25) .. controls (0.1,1.6) and (-0.3,1.2) .. (-0.75,1.05) -- cycle;''',
  'arm': '''
draw[n900,w=0.26,cap] (-0.95,0.5) -- (-1.05,0.08);
draw[n900,w=0.26,cap] (0.95,0.5) -- (1.05,0.08);
fill[n900,r=0.5] (-1.15,0.45) rectangle (1.15,3.5);
fill[j600,r=0.4] (-1,0.6) rectangle (1,3.35);
fill[h400] (-0.45,2.7) circle (0.11);
fill[h400] (0.45,2.7) circle (0.11);
fill[h400] (0,2.25) circle (0.11);
fill[n900,r=0.3] (-1.6,0.35) rectangle (-0.85,2);
fill[n900,r=0.3] (0.85,0.35) rectangle (1.6,2);
fill[j400,r=0.22] (-1.47,0.48) rectangle (-0.98,1.87);
fill[j400,r=0.22] (0.98,0.48) rectangle (1.47,1.87);
fill[n900,r=0.18] (-0.98,0.75) rectangle (0.98,1.6);
fill[j200,r=0.13] (-0.86,0.88) rectangle (0.86,1.48);''',
};

/// These rise behind the person, and hide them from behind.
bool tallChair(String? id) =>
    const {'wedding', 'school', 'bean', 'arm'}.contains(id);

const _steam = '''
draw[h600,w=0.1,cap,o=0.7] (-0.28,1.95) .. controls (-0.03,2.2) and (-0.53,2.45) .. (-0.23,2.75);
draw[h600,w=0.1,cap,o=0.7] (0.22,1.95) .. controls (0.47,2.2) and (-0.03,2.45) .. (0.27,2.75);''';

/// The cup, and what is in it.
const _cupArt = {
  'kulhad': (
    '''
fill[n900] (-0.5,-0.1) .. controls (-0.72,0.6) and (-0.8,1.2) .. (-0.88,1.72) -- (0.88,1.72) .. controls (0.8,1.2) and (0.72,0.6) .. (0.5,-0.1) -- cycle;
fill[tBad!45!h400] (-0.4,0) .. controls (-0.6,0.7) and (-0.68,1.2) .. (-0.75,1.6) -- (0.75,1.6) .. controls (0.68,1.2) and (0.6,0.7) .. (0.4,0) -- cycle;
draw[h800,w=0.1,o=0.55] (-0.63,1.02) -- (0.63,1.02);
draw[h800,w=0.1,o=0.55] (-0.52,0.55) -- (0.52,0.55);
fill[h800] (0,1.6) ellipse (0.72 and 0.17);''',
    'fill[h400] (0,1.56) ellipse (0.56 and 0.1);$_steam',
  ),
  'steel': (
    '''
fill[n900] (-1.05,0.62) -- (-0.85,-0.1) -- (0.85,-0.1) -- (1.05,0.62) -- cycle;
fill[j200!55!c050] (-0.92,0.5) -- (-0.75,0.02) -- (0.75,0.02) -- (0.92,0.5) -- cycle;
fill[n900] (-0.5,0.3) -- (-0.68,1.9) -- (0.68,1.9) -- (0.5,0.3) -- cycle;
fill[c050] (-0.4,0.4) -- (-0.55,1.78) -- (0.55,1.78) -- (0.4,0.4) -- cycle;
fill[j200] (0.12,0.4) -- (0.2,1.78) -- (0.55,1.78) -- (0.4,0.4) -- cycle;
fill[n800] (0,1.78) ellipse (0.52 and 0.13);''',
    'fill[h600] (0,1.78) ellipse (0.52 and 0.13);$_steam',
  ),
  'enamel': (
    '''
draw[n900,w=0.32] (0.7,0.45) .. controls (1.45,0.4) and (1.45,1.35) .. (0.7,1.3);
fill[n900,r=0.1] (-0.88,-0.1) rectangle (0.88,1.7);
fill[c050] (-0.75,0.02) rectangle (0.75,1.58);
fill[j400] (-0.75,1.38) rectangle (0.75,1.58);
fill[h400] (0,0.72) circle (0.3);''',
    _steam,
  ),
  'coconut': (
    '''
fill[n900] (0,0.75) circle (0.98);
fill[h800!70!j600] (0,0.75) circle (0.84);
fill[c050] (0,1.28) ellipse (0.6 and 0.2);
fill[h800] (0,1.26) ellipse (0.44 and 0.12);''',
    '''
fill[c200] (0,1.26) ellipse (0.44 and 0.12);
draw[h400,w=0.17] (0.17,1.3) -- (0.65,2.6);''',
  ),
};

extension Things on Pen {
  void _art(String art, double x, double y, double s) {
    canvas
      ..save()
      ..translate(x, y)
      ..scale(s, -s);
    drawArt(canvas, art, brandColor);
    canvas.restore();
  }

  /// A chair from the front. (x, y) is between its feet; 1.7 [s] is half as
  /// wide as the widest.
  void seat(String? id, double x, double y, double s) {
    oval(x, y, 1.2 * s, 0.16 * s, c.n900, 0.3);
    _art(_seatArt[id] ?? _seatArt['stool']!, x, y, s);
  }

  /// A cup on the table. Clay and steel do not show how full they are: chai
  /// steams, an empty one does not. Pouring an idea always uses the glass.
  void cup(String? id, double x, double y, double s, double level) {
    final art = _cupArt[id];
    if (art == null) return chai(x, y, s, level);
    _art(art.$1, x, y, s);
    if (level > 0) _art(art.$2, x, y, s);
  }

  /// A picture of a place, [w] by [h], with its table in front.
  void postcard(String id, double x, double y, double w, double h) {
    const k = 0.42;
    box(x - 0.5, y - 0.5, w + 1, h + 1, brand.n900, r: 1.4);
    canvas
      ..save()
      ..clipRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x, y, w, h),
          const Radius.circular(1),
        ),
      )
      ..translate(x, y)
      ..scale(k);
    final p = Pen(canvas, placeOf(id).sky);
    p
      ..background(w / k, h / k, h / k * 0.68, place: placeOf(id))
      ..sideTable(w / k / 2, h / k * 0.74, w / k * 0.2, look: id);
    canvas.restore();
  }

  /// The wall of [place] along the whole window, standing on [floor].
  void walls(Place place, double w, double floor, double base, double pan) {
    final s = base / 20;
    canvas
      ..save()
      ..clipRect(Rect.fromLTWH(0, 0, w, floor + 0.2));
    for (var x = -(pan % (40 * s)); x < w; x += 40 * s) {
      canvas
        ..save()
        ..translate(x, floor)
        ..scale(s, -s);
      place.wall!(this);
      canvas.restore();
    }
    canvas.restore();
  }

  void _run(double from, double step, int n, void Function(double x) draw) {
    for (var i = 0; i < n; i++) {
      draw(from + i * step);
    }
  }

  void _curve(Color color, List<double> v) => canvas.drawPath(
    Path()
      ..moveTo(v[0], v[1])
      ..cubicTo(v[2], v[3], v[4], v[5], v[6], v[7])
      ..close(),
    Paint()..color = color,
  );
}

const _red = Color(0xFFC04425), _leaf = Color(0xFF5E8F63);
Color get _ink => brand.n900;

// A neighbour's piece of wall must not leave a seam, so walls are a little
// wider than 40.
void _stall(Pen p) {
  p
    ..box(-0.1, 0, 40.3, 60, const Color(0xFFF7C496))
    ..box(-0.1, 0, 5.1, 11, const Color(0xFFD68C6E))
    ..box(34, 0, 6.2, 14, const Color(0xFFD68C6E))
    ..box(5, 0, 30, 17, h800)
    ..box(6, 7.4, 28, 0.8, h600)
    ..box(6, 11.8, 28, 0.7, h600);
  for (final (x, color) in [
    (8.0, _red),
    (11.4, _leaf),
    (14.8, h400),
    (25.0, brand.j200),
    (28.4, h200),
    (31.6, _red),
  ]) {
    p
      ..box(x - 1.2, 8.1, 2.4, 3.3, _ink, r: 0.3)
      ..box(x - 0.95, 8.35, 1.9, 2.3, color);
  }
  p
    ..box(4.4, -0.2, 31.2, 5.4, _ink)
    ..box(5, 0.4, 30, 4.2, h400)
    .._run(7, 4, 7, (x) => p.box(x, 0.4, 0.4, 4.2, h600))
    // The kettle.
    ..oval(20, 7.2, 3, 2.4, _ink)
    ..oval(20, 7.2, 2.5, 1.9, brand.j200)
    ..poly(const [
      Offset(22.4, 7.4),
      Offset(25.3, 9.2),
      Offset(24.9, 9.9),
      Offset(22, 8.6),
    ], _ink)
    ..box(19.5, 9.3, 1, 1.1, _ink);
  for (var i = 0; i < 9; i++) {
    final color = i.isEven ? _red : c050;
    p
      ..poly([
        Offset(2 + i * 4, 14.6),
        Offset(5 + i * 3.333, 20),
        Offset(8.333 + i * 3.333, 20),
        Offset(6 + i * 4, 14.6),
      ], color)
      ..canvas.drawArc(
        Rect.fromCenter(
          center: Offset(4 + i * 4, 14.65),
          width: 4,
          height: 3,
        ),
        pi,
        pi,
        true,
        Paint()..color = color,
      );
  }
}

void _train(Pen p) {
  p.box(-0.1, 0, 40.3, 60, const Color(0xFF553061));
  for (final x in [3.0, 21.5]) {
    p.box(x - 0.7, 4.3, 16.9, 14.4, _ink, r: 1);
    p.canvas
      ..save()
      ..clipRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x, 5, 15.5, 13),
          const Radius.circular(0.8),
        ),
      );
    p
      ..box(x, 5, 15.5, 13, const Color(0xFF2B2463))
      ..circle(x + 11.5, 15, 1.4, h100)
      ..circle(x + 4.6, 15.6, 0.2, h100)
      ..circle(x + 8.4, 13.4, 0.2, h100);
    p.canvas.drawPath(
      Path()
        ..moveTo(x, 5)
        ..lineTo(x, 9)
        ..cubicTo(x + 4, 12.5, x + 7, 7, x + 10, 9.5)
        ..cubicTo(x + 12, 11, x + 13.6, 10, x + 15.5, 8)
        ..lineTo(x + 15.5, 5)
        ..close(),
      Paint()..color = brand.n800,
    );
    for (final q in [1.5, 3.2, 8.0, 12.6]) {
      p.box(x + q, 6.6, 0.6, 0.6, h400);
    }
    for (final q in [5.5, 8.7, 12.0]) {
      p.box(x + q, 5, 0.25, 11, _ink);
    }
    p.canvas.restore();
    for (final q in [0.0, 13.1]) {
      p
        .._curve(h400, [
          x + q - 0.3, 18.4, x + q + 0.2, 14, x + q + 0.4, 11, //
          x + q + 0.4, 9.8,
        ])
        ..poly([
          Offset(x + q - 0.3, 18.4),
          Offset(x + q + 2.7, 18.4),
          Offset(x + q + 2.2, 9.8),
          Offset(x + q + 0.4, 9.8),
        ], h400)
        ..box(x + q + 0.2, 11.4, 2.2, 0.6, h600);
    }
  }
  p
    ..box(-0.1, 20, 40.3, 0.6, _ink)
    ..circle(20, 14, 0.9, h200)
    ..box(-0.1, -0.3, 40.3, 2.5, _ink)
    ..box(-0.1, 0, 40.3, 1.7, brand.j400)
    .._run(0, 5, 8, (x) => p.box(x, 0, 0.25, 1.7, _ink, o: 0.35));
}

/// The city and the rain are behind it: see [Pen.background].
void _rain(Pen p) {
  for (final x in [2.0, 20.0]) {
    p.box(x - 0.55, 0, 1.1, 6.8, _ink);
  }
  p
    ..box(-0.1, 5.6, 40.3, 1, _ink)
    .._run(0.6, 2.2, 18, (x) => p.box(x, 0, 0.45, 5.8, _ink));
  for (final x in [11.0, 31.0]) {
    p.box(x - 0.12, 14.6, 0.24, 60, _ink);
    for (final a in [200, 225, 250, 290, 315, 340]) {
      final r = a * pi / 180;
      p.poly([
        Offset(x, 13.4),
        Offset(x + 3.4 * cos(r), 13.4 + 3.4 * sin(r)),
        Offset(
          x + 3.4 * cos(r) - 0.8 * sin(r),
          13.4 + 3.4 * sin(r) + 0.8 * cos(r),
        ),
      ], _leaf);
    }
    p
      ..box(x - 1.8, 12.2, 3.6, 2.6, _ink)
      ..box(x - 1.5, 12.5, 3, 2, const Color(0xFFD67330));
  }
}

void _books(Pen p) {
  final backs = [h400, brand.j400, _red, c100, _leaf, brand.j200];
  p.box(-0.1, 0, 40.3, 60, const Color(0xFF47300D));
  for (var r = 0; r < 6; r++) {
    for (var i = 0; i < 26; i++) {
      if (i > 10 && i < 16 && r < 4) continue; // the window
      p.box(
        0.6 + i * 1.5,
        r * 4.8 + 0.8,
        1.25,
        2.8 + (i * 5 + r * 3) % 4 * 0.35,
        backs[(i * 7 + r * 5) % 6],
      );
    }
    p.box(-0.1, r * 4.8 + 0.1, 40.3, 0.65, h600);
  }
  p
    ..box(15.6, 3.8, 9.4, 15.2, _ink, r: 1)
    ..box(16.4, 4.6, 7.8, 13.6, h400)
    ..box(16.4, 4.6, 7.8, 5, const Color(0xFFDFA06B))
    ..box(20, 4.6, 0.6, 13.6, _ink)
    ..box(16.4, 11, 7.8, 0.6, _ink);
  p.canvas
    ..drawLine(const Offset(30, 0), const Offset(33, 20), p.line(h200, 0.5))
    ..drawLine(const Offset(33.4, 0), const Offset(36.4, 20), p.line(h200, .5));
  for (var r = 1; r < 7; r++) {
    p.box(30 + r * 0.42, r * 2.8, 3.4, 0.4, h200);
  }
}

void _court(Pen p) {
  p
    ..box(-0.1, 15, 40.3, 60, const Color(0xFFF9BC95))
    ..box(-0.1, 0, 40.3, 15.4, const Color(0xFFFAE3A4))
    ..box(-0.1, 15.4, 40.3, 3, const Color(0xFFB44818))
    .._run(
      0.5,
      2,
      20,
      (x) => p.box(x, 15.4, 0.25, 3, const Color(0xFF7D3A0F)),
    );
  void arch(double x, double w, double low, double top, Color color) =>
      p.canvas.drawPath(
        Path()
          ..moveTo(x, 0)
          ..lineTo(x, low)
          ..cubicTo(x, low + 3.6, x + w * 0.34, top - 1.4, x + w / 2, top)
          ..cubicTo(x + w * 0.66, top - 1.4, x + w, low + 3.6, x + w, low)
          ..lineTo(x + w, 0)
          ..close(),
        Paint()..color = color,
      );
  for (final x in [2.2, 15.5, 28.8]) {
    arch(x - 0.5, 10, 8.2, 14, _ink);
    arch(x, 9, 8, 13.2, const Color(0xFF75305A));
  }
  p
    // A swing in the middle, tulsi at the side.
    ..box(17.6, 3, 0.3, 9, h200)
    ..box(22.2, 3, 0.3, 9, h200)
    ..box(16.6, 2.3, 6.8, 1.2, _ink)
    ..box(16.9, 2.6, 6.2, 0.6, h400)
    ..box(4.3, 0, 5, 4.2, c050)
    ..box(3.9, 4.2, 5.8, 0.8, const Color(0xFFB4501A));
  for (final a in [40, 65, 90, 115, 140]) {
    final r = a * pi / 180;
    p.poly([
      const Offset(6.4, 4.8),
      const Offset(7.2, 4.8),
      Offset(6.8 + 4.6 * cos(r), 4.8 + 4.6 * sin(r)),
    ], _leaf);
  }
}
