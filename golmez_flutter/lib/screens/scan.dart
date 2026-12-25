import 'package:mobile_scanner/mobile_scanner.dart';

import '../kit/kit.dart';

/// The four digits in what a camera read: our link, or the bare code.
String? codeIn(String? words) =>
    RegExp(r'(?:/t/|^)(\d{4})$').firstMatch(words?.trim() ?? '')?.group(1);

/// Aim at the big screen or a friend's phone. Gives back the table's code.
class ScanPage extends StatefulWidget {
  const ScanPage({super.key, this.camera});

  /// Something else to look at, where there is no camera.
  final Widget? camera;
  @override
  State<ScanPage> createState() => _ScanPageState();
}

class _ScanPageState extends State<ScanPage> {
  bool _found = false;
  String _say = 'Aim at the big screen';

  void _saw(BarcodeCapture seen) {
    if (_found || !mounted || seen.barcodes.isEmpty) return;
    final code = seen.barcodes.map((b) => codeIn(b.rawValue)).nonNulls;
    if (code.isEmpty) {
      setState(() => _say = 'That is not a table. Try the other code.');
      return;
    }
    _found = true;
    Navigator.of(context).pop(code.first);
  }

  Widget _blocked(BuildContext context, MobileScannerException e) => Center(
    child: Padding(
      padding: EdgeInsets.all(4 * context.u),
      child: Tx(
        e.errorCode == MobileScannerErrorCode.permissionDenied
            ? 'Allow the camera for Golmez in your phone or browser settings, '
                  'or type the code.'
            : 'The camera does not open here. Type the code instead.',
        F.bd,
        color: c050,
        align: TextAlign.center,
      ),
    ),
  );

  @override
  Widget build(BuildContext context) => Page56(
    sky: Sky.dawn,
    scroll: false,
    head: const Bar('SCAN TO SIT'),
    children: [
      const Gap(2),
      Expanded(
        child: Builder(
          builder: (context) => ClipRRect(
            borderRadius: BorderRadius.circular(3 * context.u),
            child: ColoredBox(
              color: context.c.n900,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  widget.camera ??
                      MobileScanner(onDetect: _saw, errorBuilder: _blocked),
                  const IgnorePointer(child: CustomPaint(painter: _Corners())),
                ],
              ),
            ),
          ),
        ),
      ),
      const Gap(3),
      Mid(_say, F.bd),
      const Gap(2),
    ],
    foot: [Btn.bone('Type the code', () => Navigator.of(context).pop())],
  );
}

class _Corners extends CustomPainter {
  const _Corners();
  @override
  void paint(Canvas canvas, Size s) {
    final m = s.shortestSide * 0.09, n = s.shortestSide * 0.2;
    final pen = Paint()
      ..color = h400
      ..style = PaintingStyle.stroke
      ..strokeWidth = m * 0.3
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;
    for (final (x, y, dx, dy) in [
      (m, m, n, n),
      (s.width - m, m, -n, n),
      (m, s.height - m, n, -n),
      (s.width - m, s.height - m, -n, -n),
    ]) {
      canvas.drawPath(
        Path()
          ..moveTo(x + dx, y)
          ..lineTo(x, y)
          ..lineTo(x, y + dy),
        pen,
      );
    }
  }

  @override
  bool shouldRepaint(_Corners old) => false;
}
