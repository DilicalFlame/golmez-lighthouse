import 'dart:math';

import 'package:flutter/rendering.dart';

import 'kit.dart';

/// The part of a page that may be longer than the window. A page that is only a
/// little too long is drawn a little smaller, so nothing scrolls by accident;
/// a longer one scrolls, and fades where there is more to see.
class Roll extends StatefulWidget {
  const Roll({super.key, required this.pad, required this.child});
  final EdgeInsets pad;
  final Widget child;
  @override
  State<Roll> createState() => _RollState();
}

class _RollState extends State<Roll> {
  double _above = 0, _below = 0;

  bool _look(ScrollMetrics m) {
    final a = min(m.extentBefore, 1.0), b = min(m.extentAfter, 1.0);
    if (m.axis == Axis.vertical && (a != _above || b != _below)) {
      // Sizes are told while the page is laid out, so wait for the next frame.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          setState(() {
            _above = a;
            _below = b;
          });
        }
      });
    }
    return false;
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final u = context.u;
      return NotificationListener<ScrollMetricsNotification>(
        onNotification: (n) => n.depth == 0 && _look(n.metrics),
        child: NotificationListener<ScrollUpdateNotification>(
          onNotification: (n) => n.depth == 0 && _look(n.metrics),
          child: ShaderMask(
            blendMode: BlendMode.dstIn,
            shaderCallback: (r) {
              final edge = min(0.5, 5 * u / max(1, r.height));
              return LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.white.withValues(alpha: 1 - _above),
                  Colors.white,
                  Colors.white,
                  Colors.white.withValues(alpha: 1 - _below),
                ],
                stops: [0, edge, 1 - edge, 1],
              ).createShader(r);
            },
            child: SingleChildScrollView(
              padding: widget.pad,
              child: _Snug(
                max(0, box.maxHeight - widget.pad.vertical),
                child: widget.child,
              ),
            ),
          ),
        ),
      );
    },
  );
}

class _Snug extends SingleChildRenderObjectWidget {
  const _Snug(this.room, {super.child});
  final double room;
  @override
  RenderObject createRenderObject(BuildContext context) => _RenderSnug(room);
  @override
  void updateRenderObject(BuildContext context, _RenderSnug r) => r.room = room;
}

class _RenderSnug extends RenderProxyBox {
  _RenderSnug(this._room);
  static const _least = 0.88;
  double _room, _s = 1;
  set room(double v) {
    if (v == _room) return;
    _room = v;
    markNeedsLayout();
  }

  @override
  void performLayout() {
    _s = 1;
    child!.layout(constraints, parentUsesSize: true);
    final h = child!.size.height;
    if (h > _room && h * _least <= _room) {
      // Wider and then smaller, so that it still fills the page sideways.
      _s = _room / h;
      child!.layout(
        constraints.copyWith(
          minWidth: constraints.minWidth / _s,
          maxWidth: constraints.maxWidth / _s,
        ),
        parentUsesSize: true,
      );
    }
    size = constraints.constrain(child!.size * _s);
  }

  Matrix4 get _by => Matrix4.diagonal3Values(_s, _s, 1);

  @override
  void applyPaintTransform(RenderObject child, Matrix4 transform) =>
      transform.multiply(_by);

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) =>
      result.addWithPaintTransform(
        transform: _by,
        position: position,
        hitTest: (r, p) => child!.hitTest(r, position: p),
      );

  @override
  void paint(PaintingContext context, Offset offset) {
    if (_s == 1) {
      layer = null;
      return super.paint(context, offset);
    }
    layer = context.pushTransform(
      needsCompositing,
      offset,
      _by,
      super.paint,
      oldLayer: layer as TransformLayer?,
    );
  }
}
