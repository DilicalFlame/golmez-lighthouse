import 'dart:async';
import 'dart:math';

import 'package:flutter/services.dart';
import 'package:golmez_client/golmez_client.dart';

import 'flutter.dart';
import 'palette.dart';
import 'fit.dart';
import 'pics.dart';
import 'places.dart';
import 'scene.dart';
import 'terrace.dart';

export 'fit.dart';
export 'flutter.dart';
export 'palette.dart';
export 'pics.dart';
export 'places.dart';
export 'scene.dart';
export 'terrace.dart';

// ------------------------------------------------------------------ measure

/// One millimetre of the design book, in pixels, and the sky above us.
class Mm extends InheritedWidget {
  const Mm({
    super.key,
    required this.u,
    required this.sky,
    this.onPaper = false,
    this.wall = false,
    required super.child,
  });
  final double u;
  final Sky sky;
  final bool onPaper;

  /// A place with a wall of its own is behind the top of the page.
  final bool wall;

  static Mm of(BuildContext c) => c.dependOnInheritedWidgetOfExactType<Mm>()!;

  @override
  bool updateShouldNotify(Mm old) =>
      u != old.u ||
      sky != old.sky ||
      wall != old.wall ||
      onPaper != old.onPaper;
}

/// What this person set under Easier to see. Follows the player.
abstract final class Ease {
  static double words = 1;
  static bool calm = false, captions = true, type = false;

  static void follow(Player? p) {
    words = const [1.0, 1.12, 1.25][p?.textSize ?? 0];
    calm = p?.calm ?? false;
    captions = p?.captions ?? true;
    type = p?.alwaysType ?? false;
  }
}

extension Measure on BuildContext {
  double get u => Mm.of(this).u;
  Sky get sky => Mm.of(this).sky;
  SkyColors get c => skies[sky]!;

  /// Words: strong, soft and highlighted, on the sky or on paper.
  Color get ink => Mm.of(this).onPaper ? c.n800 : c.s050;
  Color get soft => Mm.of(this).onPaper ? slate : c.s200;
  Color get glow => Mm.of(this).onPaper ? c.j600 : c.s400;
  Color get slate => Color.lerp(c200, c.j600, 0.82)!;
  bool get calm => Ease.calm || MediaQuery.of(this).disableAnimations;
}

/// The measure a [Page56] will use, for widgets that are built above it.
double unitOf(BuildContext context) {
  final s = MediaQuery.sizeOf(context);
  return min(s.width / 56, max(s.height / 118, 4.6));
}

/// Letter sizes of the design book, in points.
abstract final class F {
  static const tiny = 3.9, cap = 4.6, sm = 5.3, bd = 6.1, md = 6.9, hd = 8.4;
  static const ti = 10.4, hu = 13.5;
}

/// Text. Weight 0 is the slab display face; other weights are Nunito.
class Tx extends StatelessWidget {
  const Tx(
    this.text,
    this.size, {
    super.key,
    this.w = 800,
    this.color,
    this.align,
    this.lines,
    this.height = 1.2,
  });
  const Tx.al(
    this.text,
    this.size, {
    super.key,
    this.color,
    this.align,
    this.lines,
    this.height = 1.15,
  }) : w = 0;

  final String text;
  final double size, height;
  final int w;
  final Color? color;
  final TextAlign? align;
  final int? lines;

  @override
  Widget build(BuildContext context) => Text(
    text,
    textAlign: align,
    maxLines: lines,
    overflow: lines == null ? null : TextOverflow.ellipsis,
    style: style(context, size, w, color ?? context.ink, height),
  );

  static TextStyle style(
    BuildContext context,
    double size,
    int w, [
    Color? color,
    double height = 1.2,
  ]) => TextStyle(
    fontFamily: w == 0 ? 'AlfaSlabOne' : 'Nunito',
    fontWeight: w == 0 ? FontWeight.w400 : FontWeight(w),
    fontSize: size * 0.3515 * context.u * Ease.words,
    color: color,
    height: height,
    decoration: TextDecoration.none,
    letterSpacing: 0,
  );
}

class Gap extends StatelessWidget {
  const Gap(this.mm, {super.key});
  final double mm;
  @override
  Widget build(BuildContext context) =>
      SizedBox(height: mm * context.u, width: mm * context.u);
}

/// A drawing [w] by [h] millimetres.
class Art extends StatelessWidget {
  const Art(this.w, this.h, this.draw, {super.key, this.label});
  final double w, h;
  final void Function(Pen p) draw;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final u = context.u;
    return Semantics(
      label: label,
      image: label != null,
      excludeSemantics: true,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(w * u, h * u),
          painter: _ArtPainter(draw, u, context.sky),
        ),
      ),
    );
  }
}

class _ArtPainter extends CustomPainter {
  _ArtPainter(this.draw, this.u, this.sky);
  final void Function(Pen) draw;
  final double u;
  final Sky sky;
  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(u);
    draw(Pen(canvas, sky));
  }

  @override
  bool shouldRepaint(_ArtPainter old) => true;
}

/// The sky is costly, so it is painted again only when something changed.
class _SkyPainter extends CustomPainter {
  _SkyPainter(this.sky, this.floor, this.u, this.world, this.place)
    : super(repaint: floor == null ? null : view3);
  final Sky sky;
  final bool world;
  final Place? place;
  final double? floor;
  final double u;
  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(u);
    Pen(canvas, sky).background(
      size.width / u,
      size.height / u,
      // Looking further down lifts the edge of the terrace.
      floor == null || !world
          ? floor
          : floor! * min(1, size.height / u / 118) +
                terraceEdge(View3.home) -
                terraceEdge(view3.tilt),
      turn: view3.turn,
      world: world,
      place: place,
      base: floor == null ? null : floor! * min(1, size.height / u / 118),
    );
  }

  @override
  bool shouldRepaint(_SkyPainter old) =>
      place != old.place ||
      sky != old.sky ||
      floor != old.floor ||
      u != old.u ||
      world != old.world;
}

class SkyBox extends StatelessWidget {
  const SkyBox(
    this.sky,
    this.floor,
    this.u, {
    super.key,
    this.world = false,
    this.place,
  });
  final bool world;
  final Place? place;
  final Sky sky;
  final double? floor;
  final double u;
  @override
  Widget build(BuildContext context) => RepaintBoundary(
    child: CustomPaint(painter: _SkyPainter(sky, floor, u, world, place)),
  );
}

/// Builds again a few times a second, for clocks.
class Ticking extends StatefulWidget {
  const Ticking(this.builder, {super.key});
  final WidgetBuilder builder;
  @override
  State<Ticking> createState() => _TickingState();
}

class _TickingState extends State<Ticking> {
  late final _t = Timer.periodic(
    const Duration(milliseconds: 250),
    (_) => setState(() {}),
  );
  @override
  void initState() {
    super.initState();
    _t;
  }

  @override
  void dispose() {
    _t.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(context);
}

/// Runs a value round and round, or holds it still for people who asked their
/// phone for less motion.
class Loop extends StatefulWidget {
  const Loop(this.period, this.builder, {super.key});
  final Duration period;
  final Widget Function(BuildContext, double t) builder;
  @override
  State<Loop> createState() => _LoopState();
}

class _LoopState extends State<Loop> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(vsync: this, duration: widget.period);
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    context.calm ? _c.stop() : _c.repeat();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _c,
    builder: (context, _) => widget.builder(context, _c.value),
  );
}

/// Something that lands with a small bounce when it first appears.
class PopIn extends StatelessWidget {
  const PopIn({super.key, required this.child, this.ms = 500});
  final Widget child;
  final int ms;
  @override
  Widget build(BuildContext context) => context.calm
      ? child
      : TweenAnimationBuilder(
          tween: Tween(begin: 0.6, end: 1.0),
          duration: Duration(milliseconds: ms),
          curve: Curves.elasticOut,
          builder: (_, v, child) => Transform.scale(scale: v, child: child),
          child: child,
        );
}

// ------------------------------------------------------------------ the page

/// A phone page: sky behind, a 56 mm column in the middle, the main button at
/// the bottom. On a wide window the sky grows and the column stays.
class Page56 extends StatelessWidget {
  const Page56({
    super.key,
    required this.sky,
    this.floor,
    this.back,
    this.head,
    this.children = const [],
    this.foot = const [],
    this.nav,
    this.side,
    this.scroll = true,
    this.world,
  });
  final Sky sky;

  /// Behind the words and as wide as the window: the [Terrace]. It gets every
  /// touch that lands beside the words.
  final Widget? world;

  /// Where the terrace begins, in millimetres from the top. Null is plain sky.
  final double? floor;

  /// Drawn behind the words, 56 mm wide.
  final void Function(Pen p)? back;
  final Widget? head, nav;

  /// Shown to the left when the window is wide enough for both.
  final Widget? side;
  final List<Widget> children, foot;
  final bool scroll;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final u = unitOf(context);
      final w = box.maxWidth / u, h = box.maxHeight / u;
      final pad = MediaQuery.paddingOf(context);
      final split = side != null && splits(context);
      // The table stands in its host's place. Bad news and the starry end of
      // an evening look the same everywhere.
      final place =
          floor != null &&
              (world != null || (sky != Sky.gloomy && sky != Sky.starry))
          ? placeOf(tableLook)
          : null;
      final light = place?.wall == null ? sky : place!.sky;
      final body = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      );
      return Mm(
        u: u,
        sky: light,
        wall: place?.wall != null,
        child: Builder(
          builder: (context) => Stack(
            children: [
              Positioned.fill(
                child: AnimatedSwitcher(
                  duration: Duration(milliseconds: context.calm ? 0 : 1200),
                  child: SizedBox.expand(
                    key: ValueKey((light, floor, place)),
                    child: SkyBox(
                      light,
                      floor,
                      u,
                      world: world != null,
                      place: place,
                    ),
                  ),
                ),
              ),
              if (back != null)
                Positioned(
                  left: (w - 56) / 2 * u,
                  top: 0,
                  child: IgnorePointer(child: Art(56, h, back!)),
                ),
              if (world != null) Positioned.fill(child: world!),
              if (split)
                Positioned(
                  left: (w - _wide(w) - 56) / 2 * u,
                  width: 56 * u,
                  top: max(pad.top, 3.5 * u),
                  bottom: 0,
                  child: Roll(
                    pad: EdgeInsets.symmetric(horizontal: 4.5 * u),
                    child: side!,
                  ),
                ),
              Align(
                alignment: split
                    ? Alignment(56 / (w - _wide(w)), 0)
                    : Alignment.center,
                child: SizedBox(
                  width: (split ? _wide(w) : 56) * u,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(height: max(pad.top, 3.5 * u)),
                      ?head,
                      Expanded(
                        child: scroll
                            ? Roll(
                                pad: EdgeInsets.fromLTRB(
                                  4.5 * u,
                                  u,
                                  4.5 * u,
                                  3 * u,
                                ),
                                child: body,
                              )
                            : Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 4.5 * u,
                                ),
                                child: body,
                              ),
                      ),
                      if (foot.isNotEmpty)
                        Padding(
                          padding: EdgeInsets.fromLTRB(
                            4.5 * u,
                            u,
                            4.5 * u,
                            nav == null ? max(pad.bottom, 3 * u) : 3 * u,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            spacing: 0.8 * u,
                            children: foot,
                          ),
                        ),
                      if (nav != null) SizedBox(height: NavBar.high(context)),
                    ],
                  ),
                ),
              ),
              if (nav != null)
                Positioned(left: 0, right: 0, bottom: 0, child: nav!),
            ],
          ),
        ),
      );
    },
  );
}

/// Whether a [Page56] has room to show its side.
bool splits(BuildContext context) =>
    MediaQuery.sizeOf(context).width / unitOf(context) >= 56 + 72;

/// How wide the main part is beside a [Page56.side], in a window [w] wide.
double _wide(double w) => min(w - 56, 100);

/// A block of fixed height where things are placed by millimetres.
class Scene extends StatelessWidget {
  const Scene(this.h, {super.key, this.draw, this.children = const []});
  final double h;
  final void Function(Pen p)? draw;
  final List<Widget> children;
  @override
  Widget build(BuildContext context) {
    final u = context.u;
    return SizedBox(
      height: h * u,
      child: OverflowBox(
        maxWidth: 56 * u,
        minWidth: 56 * u,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            if (draw != null) Positioned.fill(child: Art(56, h, draw!)),
            ...children,
          ],
        ),
      ),
    );
  }
}

/// Puts [child]'s centre at (x, y) millimetres of a [Scene].
class At extends StatelessWidget {
  const At(this.x, this.y, {super.key, required this.child});
  final double x, y;
  final Widget child;
  @override
  Widget build(BuildContext context) => Positioned(
    left: x * context.u,
    top: y * context.u,
    child: FractionalTranslation(
      translation: const Offset(-0.5, -0.5),
      child: child,
    ),
  );
}

// ------------------------------------------------------------------ pressing

/// Everything that can be pressed: finger, mouse, keyboard and screen reader.
/// While its work is running it cannot be pressed again, and a refusal from the
/// server is shown in words.
class Tap extends StatefulWidget {
  const Tap({
    super.key,
    required this.onTap,
    required this.builder,
    this.label,
    this.selected,
  });
  final FutureOr<void> Function()? onTap;
  final Widget Function(BuildContext, bool down) builder;
  final String? label;
  final bool? selected;
  @override
  State<Tap> createState() => _TapState();
}

class _TapState extends State<Tap> {
  bool down = false, busy = false, focus = false;

  Future<void> _go() async {
    if (busy || widget.onTap == null) return;
    HapticFeedback.selectionClick();
    busy = true;
    try {
      await widget.onTap!();
    } catch (e) {
      debugPrint('Tap failed: $e');
      if (mounted) toast(context, wordsFor(e));
    } finally {
      busy = false;
    }
  }

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    enabled: widget.onTap != null,
    selected: widget.selected,
    label: widget.label,
    excludeSemantics: widget.label != null,
    onTap: widget.onTap == null ? null : _go,
    child: FocusableActionDetector(
      enabled: widget.onTap != null,
      mouseCursor: widget.onTap == null
          ? MouseCursor.defer
          : SystemMouseCursors.click,
      onShowFocusHighlight: (v) => setState(() => focus = v),
      actions: {
        ActivateIntent: CallbackAction<ActivateIntent>(onInvoke: (_) => _go()),
      },
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        excludeFromSemantics: true,
        onTapDown: (_) => setState(() => down = true),
        onTapUp: (_) => setState(() => down = false),
        onTapCancel: () => setState(() => down = false),
        onTap: widget.onTap == null ? null : _go,
        child: DecoratedBox(
          position: DecorationPosition.foreground,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(3 * context.u),
            border: focus ? Border.all(color: Colors.white, width: 3) : null,
          ),
          child: widget.builder(context, down && widget.onTap != null),
        ),
      ),
    ),
  );
}

/// Plain words for anything that can go wrong.
String wordsFor(Object e) =>
    e is TableException ? e.message : 'The line is weak. Try once more.';

void toast(BuildContext context, String text) {
  final mm = Mm.of(context);
  final overlay = Overlay.of(context);
  late final OverlayEntry entry;
  entry = OverlayEntry(
    builder: (context) => Mm(
      u: mm.u,
      sky: mm.sky,
      onPaper: true,
      child: Align(
        alignment: const Alignment(0, 0.66),
        child: SizedBox(
          width: 47 * mm.u,
          child: PopIn(
            child: Pan(
              color: h400,
              pad: const EdgeInsets.all(2.4),
              child: Semantics(
                liveRegion: true,
                child: Tx(text, F.bd, align: TextAlign.center),
              ),
            ),
          ),
        ),
      ),
    ),
  );
  overlay.insert(entry);
  Timer(Duration(milliseconds: 1800 + text.length * 40), entry.remove);
}

// ------------------------------------------------------------------ surfaces

/// Paper with a dark edge and a lip: everything readable sits on it.
class Pan extends StatelessWidget {
  const Pan({
    super.key,
    this.child,
    this.color = c050,
    this.pad = EdgeInsets.zero,
    this.r = 2.5,
    this.onTap,
    this.label,
    this.selected,
  });
  final Widget? child;
  final Color color;
  final EdgeInsets pad; // millimetres
  final double r;
  final FutureOr<void> Function()? onTap;
  final String? label;
  final bool? selected;

  @override
  Widget build(BuildContext context) {
    final u = context.u;
    Widget body(BuildContext context, bool down) => Container(
      margin: EdgeInsets.only(bottom: 0.8 * u),
      padding: EdgeInsets.fromLTRB(0.5 * u, 0.5 * u, 0.5 * u, 0.5 * u),
      decoration: BoxDecoration(
        color: context.c.n900,
        borderRadius: BorderRadius.circular((r + 0.4) * u),
      ),
      child: Container(
        padding: EdgeInsets.only(
          top: down ? 0.7 * u : 0,
          bottom: down ? 0.4 * u : 1.1 * u,
        ),
        decoration: BoxDecoration(
          color: Color.lerp(h600, color, 0.72),
          borderRadius: BorderRadius.circular(r * u),
        ),
        child: Container(
          padding: pad * u,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(r * u),
          ),
          child: child,
        ),
      ),
    );
    return Mm(
      u: u,
      sky: context.sky,
      onPaper: true,
      child: Builder(
        builder: (context) => onTap == null
            ? body(context, false)
            : Tap(
                onTap: onTap,
                label: label,
                selected: selected,
                builder: body,
              ),
      ),
    );
  }
}

enum BtnKind { gold, plum, bone, bad }

/// The chunky button. Without [onTap] it is asleep.
class Btn extends StatelessWidget {
  const Btn(
    this.text,
    this.onTap, {
    super.key,
    this.kind = BtnKind.gold,
    this.h,
    this.size = F.md,
    this.icon,
    this.label,
  });
  const Btn.bone(
    this.text,
    this.onTap, {
    super.key,
    this.h,
    this.size = F.md,
    this.icon,
    this.label,
  }) : kind = BtnKind.bone;
  const Btn.plum(
    this.text,
    this.onTap, {
    super.key,
    this.h,
    this.size = F.md,
    this.icon,
    this.label,
  }) : kind = BtnKind.plum;

  final String text;
  final FutureOr<void> Function()? onTap;
  final BtnKind kind;
  final double? h;
  final double size;
  final FaIconData? icon;

  /// Said aloud when the button shows only an icon.
  final String? label;

  @override
  Widget build(BuildContext context) {
    final c = context.c, u = context.u;
    final (face, lip, ink) = onTap == null
        ? (Color.lerp(c.n800, c.j600, 0.6)!, c.n800, c.j200)
        : switch (kind) {
            BtnKind.gold => (h400, h600, c.n800),
            BtnKind.plum => (c.j400, c.j600, c050),
            BtnKind.bone => (c100, c200, c.n800),
            BtnKind.bad => (tBad, Color.lerp(c.n900, tBad, 0.6)!, c050),
          };
    final height = h ?? (kind == BtnKind.gold ? 9.0 : 8.4);
    return Tap(
      onTap: onTap,
      label: label ?? text,
      builder: (context, down) => Container(
        padding: EdgeInsets.all(0.55 * u),
        margin: EdgeInsets.only(bottom: 0.7 * u),
        decoration: BoxDecoration(
          color: c.n900,
          borderRadius: BorderRadius.circular(2.9 * u),
        ),
        child: Container(
          padding: EdgeInsets.only(
            top: down ? 1.0 * u : 0,
            bottom: down ? 0.4 * u : 1.4 * u,
          ),
          decoration: BoxDecoration(
            color: lip,
            borderRadius: BorderRadius.circular(2.4 * u),
          ),
          child: Container(
            constraints: BoxConstraints(minHeight: height * u),
            decoration: BoxDecoration(
              color: face,
              borderRadius: BorderRadius.circular(2.4 * u),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Positioned(
                  top: 0.8 * u,
                  left: 1.8 * u,
                  right: 1.8 * u,
                  height: 1.3 * u,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(
                        alpha: onTap == null ? 0.08 : 0.28,
                      ),
                      borderRadius: BorderRadius.circular(0.7 * u),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 1.6 * u,
                    vertical: u,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 1.4 * u,
                    children: [
                      if (icon != null) Ic(icon!, size, color: ink),
                      Flexible(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Tx.al(text, size, color: ink),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Quiet words that can be pressed.
class Quiet extends StatelessWidget {
  const Quiet(this.text, this.onTap, {super.key});
  final String text;
  final FutureOr<void> Function()? onTap;
  @override
  Widget build(BuildContext context) => Tap(
    onTap: onTap,
    label: text,
    builder: (context, _) => Padding(
      padding: EdgeInsets.symmetric(vertical: 2.2 * context.u),
      child: Tx(text, F.bd, color: context.soft, align: TextAlign.center),
    ),
  );
}

class Ic extends StatelessWidget {
  const Ic(this.icon, this.size, {super.key, this.color});
  final FaIconData icon;
  final double size;
  final Color? color;
  @override
  Widget build(BuildContext context) => FaIcon(
    icon,
    size: size * 0.3515 * context.u,
    color: color ?? context.ink,
  );
}

/// Round button at the top of a page.
class RoundBtn extends StatelessWidget {
  const RoundBtn(
    this.icon,
    this.label,
    this.onTap, {
    super.key,
    this.on = false,
  });
  final FaIconData icon;
  final String label;
  final FutureOr<void> Function()? onTap;
  final bool on;
  @override
  Widget build(BuildContext context) => Pan(
    r: 1.6,
    color: on ? h400 : c050,
    onTap: onTap,
    label: label,
    child: SizedBox(
      width: 6.8 * context.u,
      height: 6.6 * context.u,
      child: Center(child: Ic(icon, F.bd, color: context.c.n800)),
    ),
  );
}

/// Title bar.
class Bar extends StatelessWidget {
  const Bar(this.title, {super.key, this.left, this.right, this.onLeft});
  final String title;
  final Widget? left, right;
  final VoidCallback? onLeft;
  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.fromLTRB(
      2.7 * context.u,
      0,
      2.7 * context.u,
      1.5 * context.u,
    ),
    child: SizedBox(
      height: 9 * context.u,
      child: Row(
        children: [
          SizedBox(
            width: 8 * context.u,
            child:
                left ??
                (Navigator.of(context).canPop() || onLeft != null
                    ? RoundBtn(
                        FontAwesomeIcons.arrowLeft,
                        'Back',
                        onLeft ?? () => Navigator.of(context).pop(),
                      )
                    : null),
          ),
          Expanded(
            child: Center(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Semantics(
                  header: true,
                  // On a busy wall it becomes a sign.
                  child: Mm.of(context).wall && title.isNotEmpty
                      ? Plate(title, size: F.ti)
                      : Tx.al(title, 8, color: context.c.s050),
                ),
              ),
            ),
          ),
          SizedBox(width: 8 * context.u, child: right),
        ],
      ),
    ),
  );
}

// ------------------------------------------------------------------ rows

class R extends StatelessWidget {
  const R(
    this.title, {
    super.key,
    this.icon,
    this.face,
    this.sub,
    this.right,
    this.rightWidget,
    this.on = false,
    this.onTap,
  });
  final String title;
  final FaIconData? icon;
  final int? face;
  final String? sub, right;
  final Widget? rightWidget;
  final bool on;
  final FutureOr<void> Function()? onTap;

  @override
  Widget build(BuildContext context) {
    final u = context.u, c = context.c;
    return Padding(
      padding: EdgeInsets.only(bottom: 0.9 * u),
      child: Pan(
        color: on ? h400 : c050,
        onTap: onTap,
        selected: onTap == null ? null : on,
        pad: const EdgeInsets.fromLTRB(1.8, 1.3, 2, 1.3),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: 6.6 * u),
          child: Row(
            children: [
              if (face != null)
                Face(face!, 3.1)
              else if (icon != null)
                Pic(icon!, 6.6, color: on ? c.n800 : c.j600),
              const Gap(2.2),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Names are carved, sentences are written.
                    title.length <
                                (right == null && rightWidget == null
                                    ? 25
                                    : 15) &&
                            icon != null
                        ? Tx.al(title, F.bd, color: c.n800)
                        : Tx(title, F.bd, color: c.n800),
                    if (sub != null && sub!.isNotEmpty)
                      Tx(
                        sub!,
                        F.cap,
                        color: on ? h800 : context.slate,
                        w: on ? 700 : 600,
                      ),
                  ],
                ),
              ),
              if (right != null) Tx(right!, F.sm, color: on ? c.n800 : c.j600),
              ?rightWidget,
              if (on && right == null && rightWidget == null)
                Ic(FontAwesomeIcons.check, F.sm, color: c.n800),
            ],
          ),
        ),
      ),
    );
  }
}

class Toggle extends StatelessWidget {
  const Toggle(
    this.title,
    this.sub,
    this.icon,
    this.on,
    this.onTap, {
    super.key,
  });
  final String title, sub;
  final FaIconData icon;
  final bool on;
  final FutureOr<void> Function()? onTap;
  @override
  Widget build(BuildContext context) {
    final u = context.u;
    return MergeSemantics(
      child: Semantics(
        toggled: on,
        child: R(
          title,
          sub: sub,
          icon: icon,
          onTap: onTap,
          rightWidget: Container(
            width: 6.8 * u,
            height: 3.8 * u,
            decoration: BoxDecoration(
              color: on ? h400 : c200,
              borderRadius: BorderRadius.circular(1.9 * u),
              border: Border.all(color: context.c.n900, width: 0.4 * u),
            ),
            alignment: on ? Alignment.centerRight : Alignment.centerLeft,
            padding: EdgeInsets.symmetric(horizontal: 0.4 * u),
            child: CircleAvatar(radius: 1.15 * u, backgroundColor: c050),
          ),
        ),
      ),
    );
  }
}

class Face extends StatelessWidget {
  const Face(
    this.id,
    this.r, {
    super.key,
    this.label,
    this.ring,
    this.talk = false,
    this.faded = false,
  });
  final int id;
  final double r;
  final String? label;
  final Color? ring;
  final bool talk, faded;
  @override
  Widget build(BuildContext context) => Opacity(
    opacity: faded ? 0.45 : 1,
    child: Art(r * 2.3, r * 2.3, label: label, (p) {
      if (ring != null) p.circle(r * 1.15, r * 1.15, r * 1.42, ring!);
      p.face(id, r * 1.15, r * 1.15, r, talk: talk);
    }),
  );
}

/// Section label.
class Sc extends StatelessWidget {
  const Sc(this.text, {super.key, this.right});
  final String text;
  final String? right;
  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.fromLTRB(0, 1.6 * context.u, 0, 1.2 * context.u),
    child: Row(
      children: [
        Expanded(child: Tx(text, F.sm, color: context.soft)),
        if (right != null) Tx(right!, F.sm, color: context.glow),
      ],
    ),
  );
}

class Mid extends StatelessWidget {
  const Mid(
    this.text,
    this.size, {
    super.key,
    this.color,
    this.slab = false,
    this.w = 800,
  });
  final String text;
  final double size;
  final Color? color;
  final bool slab;
  final int w;
  @override
  Widget build(BuildContext context) => slab
      ? Tx.al(text, size, color: color, align: TextAlign.center)
      : Tx(text, size, color: color, align: TextAlign.center, w: w);
}

/// Chips; [on] tells which are chosen.
class Chips<T> extends StatelessWidget {
  const Chips(this.items, this.on, this.onTap, {super.key});
  final Map<T, String> items;
  final bool Function(T) on;
  final void Function(T)? onTap;
  @override
  Widget build(BuildContext context) {
    final u = context.u, c = context.c;
    return Wrap(
      spacing: 1.4 * u,
      runSpacing: 1.6 * u,
      children: [
        for (final e in items.entries)
          Tap(
            onTap: onTap == null ? null : () => onTap!(e.key),
            selected: on(e.key),
            label: e.value,
            builder: (context, _) => Container(
              constraints: BoxConstraints(minHeight: 6.4 * u),
              padding: EdgeInsets.symmetric(
                horizontal: 2.4 * u,
                vertical: 1.1 * u,
              ),
              decoration: BoxDecoration(
                color: on(e.key) ? h400 : c.j600,
                borderRadius: BorderRadius.circular(2.4 * u),
                border: Border.all(
                  color: on(e.key) ? c.n900 : c.j600,
                  width: 0.4 * u,
                ),
              ),
              child: Tx(e.value, F.sm, color: on(e.key) ? c.n800 : c.j100),
            ),
          ),
      ],
    );
  }
}

/// One of a few, side by side.
class Seg<T> extends StatelessWidget {
  const Seg(this.items, this.value, this.onTap, {super.key});
  final Map<T, String> items;
  final T value;
  final void Function(T) onTap;
  @override
  Widget build(BuildContext context) {
    final u = context.u, c = context.c;
    return Container(
      padding: EdgeInsets.all(0.8 * u),
      decoration: BoxDecoration(
        color: c.n900,
        borderRadius: BorderRadius.circular(2.6 * u),
      ),
      child: Row(
        children: [
          for (final e in items.entries)
            Expanded(
              child: Tap(
                onTap: () => onTap(e.key),
                selected: e.key == value,
                label: e.value,
                builder: (context, _) => Container(
                  height: 7 * u,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: e.key == value ? h400 : null,
                    borderRadius: BorderRadius.circular(2 * u),
                  ),
                  child: FittedBox(
                    child: Tx(
                      e.value,
                      F.bd,
                      color: e.key == value ? c.n800 : c.j200,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// A place to write.
class Field extends StatelessWidget {
  const Field(
    this.controller, {
    super.key,
    this.hint = '',
    this.max = 80,
    this.lines = 1,
    this.label,
    this.focus = false,
    this.onChanged,
    this.onDone,
    this.caps = TextCapitalization.sentences,
    this.keyboard,
    this.counter = false,
  });
  final TextEditingController controller;
  final String hint;
  final String? label;
  final int max, lines;
  final bool focus, counter;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onDone;
  final TextCapitalization caps;
  final TextInputType? keyboard;

  @override
  Widget build(BuildContext context) => Pan(
    pad: const EdgeInsets.fromLTRB(3, 2.2, 3, 2.2),
    child: Builder(
      builder: (context) => Material(
        type: MaterialType.transparency,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            TextField(
              controller: controller,
              autofocus: focus,
              maxLength: max,
              minLines: lines,
              maxLines: lines == 1 ? 1 : lines + 2,
              textCapitalization: caps,
              keyboardType: keyboard,
              autocorrect: keyboard == null,
              onChanged: onChanged,
              onSubmitted: onDone == null ? null : (_) => onDone!(),
              cursorColor: context.c.j600,
              style: Tx.style(context, F.bd, 700, context.c.n800),
              decoration: InputDecoration(
                isCollapsed: true,
                border: InputBorder.none,
                counterText: '',
                hintText: hint,
                semanticCounterText: label,
                hintStyle: Tx.style(context, F.bd, 600, context.slate),
              ),
            ),
            if (counter)
              ListenableBuilder(
                listenable: controller,
                builder: (context, _) => Tx(
                  '${controller.text.length} of $max',
                  F.cap,
                  color: context.slate,
                ),
              ),
          ],
        ),
      ),
    ),
  );
}

/// A short word of advice. The owl says it unless a picture fits better.
class Note extends StatelessWidget {
  const Note(
    this.text, {
    super.key,
    this.icon = FontAwesomeIcons.gavel,
    this.color = c100,
    this.ink,
  });
  final String text;
  final FaIconData icon;
  final Color color;
  final Color? ink;
  @override
  Widget build(BuildContext context) => Pan(
    color: color,
    pad: const EdgeInsets.fromLTRB(2.6, 2.3, 2.6, 2.3),
    child: Row(
      spacing: 2.4 * context.u,
      children: [
        Pic(icon, 6.4, color: ink ?? context.c.n800),
        Expanded(child: Tx(text, F.sm, w: 700, color: ink ?? context.c.n800)),
      ],
    ),
  );
}

class Line extends StatelessWidget {
  const Line(this.icon, this.text, {super.key});
  final FaIconData icon;
  final String text;
  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(bottom: 2.4 * context.u),
    child: Row(
      spacing: 2.4 * context.u,
      children: [
        Pic(icon, 5.4, color: context.glow),
        Expanded(child: Tx(text, F.bd, w: 600)),
      ],
    ),
  );
}

// ------------------------------------------------------------------ the game

/// Gold ribbon with a name on it.
class Rib extends StatelessWidget {
  const Rib(this.text, {super.key});
  final String text;
  @override
  Widget build(BuildContext context) {
    final u = context.u, c = context.c;
    return CustomPaint(
      painter: _Tails(u),
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 3.4 * u),
        padding: EdgeInsets.symmetric(horizontal: 3 * u),
        height: 5.6 * u,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: h400,
          border: Border.all(color: c.n900, width: 0.3 * u),
        ),
        child: Tx.al(text, F.sm, color: c.n800),
      ),
    );
  }
}

class _Tails extends CustomPainter {
  _Tails(this.u);
  final double u;
  @override
  void paint(Canvas canvas, Size s) {
    final paint = Paint()..color = h600;
    for (final flip in [false, true]) {
      double x(double v) => flip ? s.width - v * u : v * u;
      canvas.drawPath(
        Path()
          ..moveTo(x(0), 1.2 * u)
          ..lineTo(x(5), 1.2 * u)
          ..lineTo(x(5), 6 * u)
          ..lineTo(x(0), 6 * u)
          ..lineTo(x(1.7), 3.6 * u)
          ..close(),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_Tails old) => u != old.u;
}

/// The topic on its paper, under a ribbon.
class TopicPan extends StatelessWidget {
  const TopicPan(this.text, {super.key, this.ribbon = 'THE TOPIC', this.onTap});
  final String text, ribbon;
  final FutureOr<void> Function()? onTap;
  @override
  Widget build(BuildContext context) => Stack(
    alignment: Alignment.topCenter,
    children: [
      Padding(
        padding: EdgeInsets.only(top: 2.4 * context.u),
        child: SizedBox(
          width: double.infinity,
          child: Pan(
            onTap: onTap,
            pad: const EdgeInsets.fromLTRB(3, 4.6, 3, 2.8),
            child: Mid(text, F.hd, slab: true),
          ),
        ),
      ),
      Rib(ribbon),
    ],
  );
}

/// The round's clock: a ring with the seconds and a bar that empties.
class Clock extends StatelessWidget {
  const Clock(
    this.name,
    this.left,
    this.whole, {
    super.key,
    this.right,
    this.tota = false,
  });
  final String name;
  final double left, whole; // seconds
  final Widget? right;
  final bool tota;

  @override
  Widget build(BuildContext context) {
    final u = context.u, c = context.c;
    final part = whole <= 0 ? 0.0 : (left / whole).clamp(0.0, 1.0);
    final s = left.ceil().clamp(0, 5999);
    final words = s >= 100 ? '${s ~/ 60}:${'${s % 60}'.padLeft(2, '0')}' : '$s';
    final color = tota ? c.j400 : h400;
    return Semantics(
      label: '$name. $s seconds left.',
      excludeSemantics: true,
      child: Padding(
        padding: EdgeInsets.fromLTRB(4.4 * u, 0, 2.7 * u, 1.5 * u),
        child: Row(
          children: [
            Expanded(
              child: SizedBox(
                height: 11.2 * u,
                child: Stack(
                  alignment: Alignment.centerLeft,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 8 * u),
                      child: Meter(part, h: 3.6, color: color),
                    ),
                    Positioned.fill(
                      left: 12.6 * u,
                      right: 2 * u,
                      // Dark letters over the gold, light ones after it.
                      child: LayoutBuilder(
                        builder: (context, box) {
                          final w = box.maxWidth;
                          final edge = (part * (w + 6.6 * u) - 4.6 * u) / w;
                          final stop = edge.clamp(0.0, 1.0);
                          return ShaderMask(
                            blendMode: BlendMode.srcIn,
                            shaderCallback: (r) => LinearGradient(
                              colors: [c.n800, c.n800, c050, c050],
                              stops: [0, stop, stop, 1],
                            ).createShader(r),
                            child: Align(
                              alignment: part < 0.45
                                  ? Alignment.centerRight
                                  : Alignment.centerLeft,
                              child: Tx.al(name, F.cap, color: c050, lines: 1),
                            ),
                          );
                        },
                      ),
                    ),
                    Container(
                      width: 11.2 * u,
                      height: 11.2 * u,
                      decoration: BoxDecoration(
                        color: c.n900,
                        shape: BoxShape.circle,
                      ),
                      padding: EdgeInsets.all(0.8 * u),
                      child: Container(
                        decoration: BoxDecoration(
                          color: color,
                          shape: BoxShape.circle,
                        ),
                        padding: EdgeInsets.all(1.1 * u),
                        child: Container(
                          alignment: Alignment.center,
                          decoration: const BoxDecoration(
                            color: c050,
                            shape: BoxShape.circle,
                          ),
                          child: FittedBox(
                            child: Tx.al(
                              words,
                              s >= 100 ? F.sm : F.hd,
                              color: c.n800,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (right != null) ...[const Gap(1.6), right!],
          ],
        ),
      ),
    );
  }
}

class Meter extends StatelessWidget {
  const Meter(this.part, {super.key, this.h = 3, this.color = h400});
  final double part, h;
  final Color color;
  @override
  Widget build(BuildContext context) {
    final u = context.u, c = context.c;
    return Container(
      height: (h + 0.8) * u,
      padding: EdgeInsets.all(0.4 * u),
      decoration: BoxDecoration(
        color: c.n900,
        borderRadius: BorderRadius.circular((h + 0.8) / 2 * u),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(h / 2 * u),
        child: ColoredBox(
          color: Color.lerp(c.n900, c.j600, 0.55)!,
          child: Align(
            alignment: Alignment.centerLeft,
            child: FractionallySizedBox(
              widthFactor: part.clamp(0, 1),
              heightFactor: 1,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(h / 2 * u),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Loud words with a dark edge.
class Shout extends StatelessWidget {
  const Shout(this.text, this.size, {super.key, this.color = h400});
  final String text;
  final double size;
  final Color color;
  @override
  Widget build(BuildContext context) {
    final u = context.u;
    final style = Tx.style(context, size, 0, null, 1.1);
    final edge = min(0.5, size * 0.03) * u;
    return Semantics(
      label: text,
      excludeSemantics: true,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Stack(
          children: [
            for (final drop in [edge * 2, 0.0])
              Transform.translate(
                offset: Offset(0, drop),
                child: Text(
                  text,
                  textAlign: TextAlign.center,
                  style: style.copyWith(
                    foreground: Paint()
                      ..style = PaintingStyle.stroke
                      ..strokeWidth = edge * 2.6
                      ..strokeJoin = StrokeJoin.round
                      ..color = context.c.n900,
                  ),
                ),
              ),
            Text(
              text,
              textAlign: TextAlign.center,
              style: style.copyWith(color: color),
            ),
          ],
        ),
      ),
    );
  }
}

/// A folded paper chit, a little crooked.
class Chit extends StatelessWidget {
  const Chit(
    this.text, {
    super.key,
    this.w = 42,
    this.h = 12,
    this.color = c050,
    this.turn = -2,
    this.size = F.bd,
    this.onTap,
  });
  final String text;
  final double w, h, turn, size;
  final Color color;
  final FutureOr<void> Function()? onTap;
  @override
  Widget build(BuildContext context) {
    final u = context.u;
    Widget paper(BuildContext context, bool down) => Transform.rotate(
      angle: -turn * pi / 180,
      child: CustomPaint(
        painter: _ChitPaper(color, context.c.n900, u),
        child: Container(
          width: w * u,
          constraints: BoxConstraints(minHeight: h * u),
          padding: EdgeInsets.symmetric(horizontal: 1.6 * u, vertical: 1.2 * u),
          alignment: Alignment.center,
          child: Tx(text, size, color: context.c.n800, align: TextAlign.center),
        ),
      ),
    );
    return onTap == null
        ? paper(context, false)
        : Tap(onTap: onTap, builder: paper);
  }
}

class _ChitPaper extends CustomPainter {
  _ChitPaper(this.color, this.edge, this.u);
  final Color color, edge;
  final double u;
  @override
  void paint(Canvas canvas, Size s) {
    final f = 1.6 * u;
    canvas
      ..drawRect(
        (Offset(0.4 * u, 0.8 * u) & s),
        Paint()..color = edge.withValues(alpha: 0.45),
      )
      ..drawPath(
        Path()
          ..moveTo(0, 0)
          ..lineTo(s.width - f, 0)
          ..lineTo(s.width, f)
          ..lineTo(s.width, s.height)
          ..lineTo(0, s.height)
          ..close(),
        Paint()..color = color,
      )
      ..drawPath(
        Path()
          ..moveTo(s.width - f, 0)
          ..lineTo(s.width - f, f)
          ..lineTo(s.width, f)
          ..close(),
        Paint()..color = h600.withValues(alpha: 0.45),
      );
  }

  @override
  bool shouldRepaint(_ChitPaper old) => old.color != color || old.u != u;
}

const kindIcons = {
  ChitKind.idea: FontAwesomeIcons.lightbulb,
  ChitKind.problem: FontAwesomeIcons.triangleExclamation,
  ChitKind.variable: FontAwesomeIcons.sliders,
  ChitKind.opinion: FontAwesomeIcons.comment,
};
const kindNames = {
  ChitKind.idea: 'Idea',
  ChitKind.problem: 'Problem',
  ChitKind.variable: 'Variable',
  ChitKind.opinion: 'Opinion',
};

class Warmth extends StatelessWidget {
  const Warmth(this.value, {super.key});
  final int value;
  @override
  Widget build(BuildContext context) {
    final u = context.u, c = context.c;
    return Semantics(
      label: 'Warmth $value',
      excludeSemantics: true,
      child: Container(
        height: 5.8 * u,
        padding: EdgeInsets.symmetric(horizontal: 1.3 * u),
        decoration: BoxDecoration(
          color: h400,
          borderRadius: BorderRadius.circular(1.8 * u),
          border: Border.all(color: c.n900, width: 0.4 * u),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 0.9 * u,
          children: [
            Ic(FontAwesomeIcons.mugHot, F.cap, color: c.n800),
            Tx.al('$value', F.sm, color: c.n800),
          ],
        ),
      ),
    );
  }
}

/// A chit in a list.
class ChitRow extends StatelessWidget {
  const ChitRow(this.chit, this.by, {super.key, this.onTap, this.on = false});
  final ChitView chit;
  final String by;
  final bool on;
  final FutureOr<void> Function()? onTap;
  @override
  Widget build(BuildContext context) => R(
    chit.text,
    icon: chit.byTota
        ? FontAwesomeIcons.feather
        : chit.buildOnId != null
        ? FontAwesomeIcons.link
        : kindIcons[chit.kind],
    sub: by,
    on: on,
    onTap: onTap,
    rightWidget: chit.warmth == null ? null : Warmth(chit.warmth!),
  );
}

/// Five glasses of chai, cold to boiling.
class Five extends StatelessWidget {
  const Five(this.value, this.onTap, {super.key});
  final int? value;
  final void Function(int) onTap;
  static const names = ['Cold', 'Lukewarm', 'Warm', 'Hot', 'Boiling'];
  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.end,
    spacing: 0.4 * context.u,
    children: [
      for (var i = 1; i <= 5; i++)
        Expanded(
          child: Pan(
            color: value == i ? h400 : c100,
            onTap: () => onTap(i),
            selected: value == i,
            label: '${names[i - 1]}, $i of 5',
            r: 2,
            child: Column(
              children: [
                Art(8, 13, (p) => p.chai(4, 11.8, 3.5, i.toDouble())),
                FittedBox(
                  child: Tx(names[i - 1], F.tiny, color: context.c.n800),
                ),
                const Gap(1.6),
              ],
            ),
          ),
        ),
    ],
  );
}

/// What someone says, with a small tail.
class Bubble extends StatelessWidget {
  const Bubble(this.text, {super.key, this.tail = 0.4, this.size = F.bd});
  final String text;
  final double tail, size;
  @override
  Widget build(BuildContext context) => CustomPaint(
    foregroundPainter: _BubbleTail(tail, context.u),
    child: SizedBox(
      width: double.infinity,
      child: Pan(
        pad: const EdgeInsets.all(3),
        child: Mid(text, size),
      ),
    ),
  );
}

class _BubbleTail extends CustomPainter {
  _BubbleTail(this.x, this.u);
  final double x, u;
  @override
  void paint(Canvas canvas, Size s) => canvas.drawPath(
    Path()
      ..moveTo(s.width * x, s.height - 2.2 * u)
      ..lineTo(s.width * x + 2 * u, s.height + 2 * u)
      ..lineTo(s.width * x + 4.2 * u, s.height - 2.2 * u)
      ..close(),
    Paint()..color = c050,
  );
  @override
  bool shouldRepaint(_BubbleTail old) => true;
}

/// Name plate.
class Plate extends StatelessWidget {
  const Plate(this.text, {super.key, this.gold = false, this.size = F.cap});
  final String text;
  final bool gold;
  final double size;
  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.symmetric(
      horizontal: 1.9 * context.u,
      vertical: 0.7 * context.u,
    ),
    decoration: BoxDecoration(
      color: gold ? h400 : c050,
      borderRadius: BorderRadius.circular(1.6 * context.u),
      border: Border.all(color: context.c.n900, width: 0.4 * context.u),
    ),
    child: Tx.al(text, size, color: context.c.n800),
  );
}

/// The first context below a page that knows the measure.
BuildContext sheetContext(BuildContext context) {
  if (context.getInheritedWidgetOfExactType<Mm>() != null) return context;
  BuildContext? found;
  void look(Element e) {
    if (found != null) return;
    if (e.widget is Mm) {
      e.visitChildren((c) => found ??= c);
      return;
    }
    e.visitChildren(look);
  }

  (context as Element).visitChildren(look);
  return found ?? context;
}

/// A short answer to "what is this?".
Future<void> tell(BuildContext context, String title, String text) => sheet(
  context,
  (context) => [
    Mid(title, F.ti, slab: true),
    const Gap(2),
    Mid(text, F.bd, w: 700),
    const Gap(3),
    Btn('GOOD', () => shut(context)),
  ],
);

/// Closes this sheet or page, unless the table has closed it already.
void shut(BuildContext context) {
  if (context.mounted && (ModalRoute.of(context)?.isCurrent ?? false)) {
    Navigator.of(context).pop();
  }
}

/// Something that comes up from the bottom.
Future<T?> sheet<T>(
  BuildContext context,
  List<Widget> Function(BuildContext) children,
) {
  context = sheetContext(context);
  final mm = Mm.of(context);
  final c = skies[mm.sky]!;
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: c.n900.withValues(alpha: 0.72),
    constraints: BoxConstraints(maxWidth: 54 * mm.u),
    builder: (context) => Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: Mm(
        u: mm.u,
        // A sheet is always dark, so its words are the light ones.
        sky: mm.sky.index < 2 ? Sky.night : mm.sky,
        child: Container(
          decoration: BoxDecoration(
            color: c.j600,
            borderRadius: BorderRadius.vertical(top: Radius.circular(4 * mm.u)),
            border: Border.all(color: c.n900, width: 0.6 * mm.u),
          ),
          child: SafeArea(
            top: false,
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                3 * mm.u,
                2 * mm.u,
                3 * mm.u,
                3 * mm.u,
              ),
              child: Builder(
                builder: (context) => Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: Container(
                        width: 10 * mm.u,
                        height: mm.u,
                        margin: EdgeInsets.only(bottom: 3 * mm.u),
                        decoration: BoxDecoration(
                          color: c.j400,
                          borderRadius: BorderRadius.circular(mm.u),
                        ),
                      ),
                    ),
                    ...children(context),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

/// Table, Plans, Decks, You.
class NavBar extends StatelessWidget {
  const NavBar(this.at, this.go, {super.key});
  final int at;
  final void Function(int) go;

  /// It lies over the foot of the page, as wide as the window.
  static double high(BuildContext context) =>
      12.2 * context.u +
      max(2.4 * context.u, MediaQuery.paddingOf(context).bottom);
  static const items = [
    (FontAwesomeIcons.circleDot, 'Table'),
    (FontAwesomeIcons.diagramProject, 'Plans'),
    (FontAwesomeIcons.house, 'Place'),
    (FontAwesomeIcons.user, 'You'),
  ];
  @override
  Widget build(BuildContext context) {
    final u = context.u, c = context.c;
    return Container(
      padding: EdgeInsets.fromLTRB(
        1.6 * u,
        0.6 * u,
        1.6 * u,
        max(2.4 * u, MediaQuery.paddingOf(context).bottom),
      ),
      decoration: BoxDecoration(
        color: c.j600,
        border: Border(
          top: BorderSide(color: c.n900, width: 0.6 * u),
        ),
      ),
      alignment: Alignment.center,
      height: high(context),
      child: SizedBox(
        width: 52.8 * u,
        child: Row(
          children: [
            for (final (i, (icon, name)) in items.indexed)
              Expanded(
                child: Tap(
                  onTap: i == at ? () {} : () => go(i),
                  selected: i == at,
                  label: name,
                  builder: (context, _) => Container(
                    height: 11 * u,
                    decoration: i != at
                        ? null
                        : BoxDecoration(
                            color: h400,
                            borderRadius: BorderRadius.circular(2.4 * u),
                            border: Border.all(color: c.n900, width: 0.5 * u),
                          ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: u,
                      children: [
                        Ic(
                          icon,
                          i == at ? F.hd : F.md,
                          color: i == at ? c.n800 : c.j200,
                        ),
                        i == at
                            ? Tx.al(name, F.cap, color: c.n800)
                            : Tx(name, F.cap, color: c.j100),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
