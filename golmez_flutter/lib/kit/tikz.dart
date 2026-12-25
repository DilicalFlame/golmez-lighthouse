import 'dart:ui';

import 'palette.dart';

/// Draws the small part of TikZ that the design kit uses for its characters,
/// so the app shows the very same shapes as the design book. y points up.
void drawArt(Canvas canvas, String art, Color Function(String) color) {
  for (final c in _cache[art] ??= _parse(art)) {
    final paint = Paint()
      ..color = _mix(c.color, color).withValues(alpha: c.opacity)
      ..isAntiAlias = true;
    if (c.width != null) {
      paint
        ..style = PaintingStyle.stroke
        ..strokeWidth = c.width!
        ..strokeCap = c.round ? StrokeCap.round : StrokeCap.butt;
    }
    canvas.drawPath(c.path, paint);
  }
}

typedef _Cmd = ({
  Path path,
  String color,
  double opacity,
  double? width,
  bool round,
});
final _cache = <String, List<_Cmd>>{};

/// `a!60!b` is 60 per cent a and the rest b.
Color _mix(String name, Color Function(String) color) {
  final p = name.split('!');
  Color one(String n) => n == 'white'
      ? const Color(0xFFFFFFFF)
      : n == 'black'
      ? const Color(0xFF000000)
      : color(n);
  return p.length < 3
      ? one(p[0])
      : Color.lerp(one(p[2]), one(p[0]), double.parse(p[1]) / 100)!;
}

final _command = RegExp(r'(fill|draw)\[([^\]]*)\]\s*([^;]*);');
final _token = RegExp(
  r'cycle|controls|and|circle|ellipse|rectangle|--|\.\.|(\+\+)?\(([-\d.]+)(?:,\s*([-\d.]+))?\)|([-\d.]+)',
);

List<_Cmd> _parse(String art) => [
  for (final m in _command.allMatches(art)) _one(m[1]!, m[2]!, m[3]!),
];

_Cmd _one(String verb, String options, String body) {
  final o = <String, String>{};
  for (final part in options.split(',').skip(1)) {
    final kv = part.split('=');
    o[kv[0].trim()] = kv.length > 1 ? kv[1] : '';
  }
  double? num(String k) => o[k] == null ? null : double.parse(o[k]!);
  return (
    path: _path(body, num('r') ?? 0),
    color: options.split(',').first,
    opacity: num('o') ?? 1,
    width: verb == 'draw' ? num('w') ?? 0.03 : null,
    round: o.containsKey('cap'),
  );
}

Path _path(String body, double corner) {
  final path = Path()..fillType = PathFillType.nonZero;
  final t = _token.allMatches(body).toList();
  var at = Offset.zero, start = Offset.zero;
  var i = 0;

  Offset point() {
    final m = t[i++];
    final p = Offset(double.parse(m[2]!), double.parse(m[3]!));
    return m[1] == null ? p : at + p;
  }

  while (i < t.length) {
    final w = t[i][0]!;
    if (w == '--') {
      i++;
      if (t[i][0] == 'cycle') {
        i++;
        path.close();
      } else {
        at = point();
        path.lineTo(at.dx, at.dy);
      }
    } else if (w == '..') {
      i += 2; // .. controls
      final a = point();
      var b = a;
      if (t[i][0] == 'and') {
        i++;
        b = point();
      }
      i++; // ..
      if (t[i][0] == 'cycle') {
        i++;
        path.cubicTo(a.dx, a.dy, b.dx, b.dy, start.dx, start.dy);
        path.close();
        continue;
      }
      at = point();
      path.cubicTo(a.dx, a.dy, b.dx, b.dy, at.dx, at.dy);
    } else if (w == 'cycle') {
      i++;
      path.close();
    } else if (w == 'circle') {
      final r = double.parse(t[i + 1][2]!);
      path.addOval(Rect.fromCircle(center: at, radius: r));
      i += 2;
    } else if (w == 'ellipse') {
      final e = RegExp(r'\(([\d.]+) and ([\d.]+)\)').matchAsPrefix(
        body,
        body.indexOf('(', t[i].end),
      )!;
      path.addOval(
        Rect.fromCenter(
          center: at,
          width: 2 * double.parse(e[1]!),
          height: 2 * double.parse(e[2]!),
        ),
      );
      i++;
      while (i < t.length && t[i].start < e.end) {
        i++;
      }
    } else if (w == 'rectangle') {
      i++;
      final to = point();
      path.addRRect(
        RRect.fromRectAndRadius(
          Rect.fromPoints(at, to),
          Radius.circular(corner),
        ),
      );
      at = to;
    } else {
      at = start = point();
      path.moveTo(at.dx, at.dy);
    }
  }
  return path;
}

/// The names used by the drawings, under the brand colours.
Color brandColor(String n) => switch (n) {
  'h100' => h100,
  'h200' => h200,
  'h400' => h400,
  'h600' => h600,
  'h800' => h800,
  'c050' => c050,
  'c100' => c100,
  'c200' => c200,
  'j100' => brand.j100,
  'j200' => brand.j200,
  'j400' => brand.j400,
  'j600' => brand.j600,
  'n800' => brand.n800,
  'n900' => brand.n900,
  'skA' => skA,
  'skB' => skB,
  'skC' => skC,
  'skD' => skD,
  'tInk' => tInk,
  'tBad' => tBad,
  'hair' => Color.lerp(skD, brand.j600, 0.82)!,
  _ => throw ArgumentError('no colour $n'),
};
