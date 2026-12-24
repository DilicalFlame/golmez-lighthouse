import '../generated/protocol.dart';

const boxKinds = {
  PieceKind.start,
  PieceKind.step,
  PieceKind.question,
  PieceKind.end,
  PieceKind.line,
};

/// Any plan as a numbered list. A screen reader reads it, and it is exactly
/// what the owl reads. Numbers follow the page, so they stay the same when
/// [reversed] lists the boxes in the other order for the second reading.
String planToText(
  PlanShape? shape,
  List<PlanPiece> pieces, {
  bool reversed = false,
}) {
  final live = pieces.where((p) => !p.removed).toList();
  final boxes = numberedBoxes(live);
  final number = {for (var i = 0; i < boxes.length; i++) boxes[i].id: i + 1};
  final lines = <String>[];
  for (final b in boxes) {
    final arrows = live
        .where((a) => a.kind == PieceKind.arrow && a.fromId == b.id)
        .where((a) => number.containsKey(a.toId))
        .map((a) {
          final label = (a.label ?? '').trim();
          return '${label.isEmpty ? '' : '$label '}-> [${number[a.toId]}]';
        })
        .join(', ');
    final text = (b.text ?? '').replaceAll(RegExp(r'\s+'), ' ').trim();
    lines.add(
      '[${number[b.id]}] ${b.kind.name}: ${text.isEmpty ? '(empty)' : text}'
      '${arrows.isEmpty ? '' : ' | $arrows'}',
    );
  }
  final title = live
      .where((p) => p.kind == PieceKind.title)
      .map((p) => p.text ?? '')
      .join();
  return [
    'SHAPE: ${shape?.name ?? 'none'}',
    'TITLE: $title',
    ...(reversed ? lines.reversed : lines),
  ].join('\n');
}

/// Boxes and pins from top to bottom, then left to right.
List<PlanPiece> numberedBoxes(List<PlanPiece> pieces) =>
    pieces
        .where(
          (p) =>
              !p.removed &&
              (boxKinds.contains(p.kind) || p.kind == PieceKind.pin),
        )
        .toList()
      ..sort((a, b) {
        final y = a.y.compareTo(b.y);
        final x = y != 0 ? y : a.x.compareTo(b.x);
        return x != 0 ? x : a.id - b.id;
      });
