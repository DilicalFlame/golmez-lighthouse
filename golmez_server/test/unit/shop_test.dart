import 'package:golmez_server/src/shop/shop.dart';
import 'package:golmez_server/src/table/topics.dart';
import 'package:test/test.dart';

void main() {
  test('an open house ends at six in the morning in India', () {
    // 9 in the evening of the 25th, and 2 at night of the 26th.
    for (final now in [
      DateTime.utc(2026, 12, 25, 15, 30),
      DateTime.utc(2026, 12, 25, 20, 30),
    ]) {
      expect(houseEnds(now), DateTime.utc(2026, 12, 26, 0, 30));
    }
    expect(
      houseEnds(DateTime.utc(2026, 12, 26, 0, 30)),
      DateTime.utc(2026, 12, 27, 0, 30),
    );
  });
  test('every topic is free and there once', () {
    expect({for (final t in deck) t.text}, hasLength(deck.length));
    expect(deck.length, 220);
    expect(catalog.where((i) => i.sku.contains('deck')), isEmpty);
  });
}
