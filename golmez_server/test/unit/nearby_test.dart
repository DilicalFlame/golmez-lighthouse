import 'package:golmez_server/src/table/nearby.dart';
import 'package:test/test.dart';

void main() {
  test('one Wi-Fi is one address', () {
    String? at(String a, [bool local = false]) => networkOf(a, local: local);
    expect(at('49.36.1.7'), '49.36.1.7');
    expect(at('::ffff:49.36.1.7'), '49.36.1.7');
    expect(at('49.36.1.8'), isNot(at('49.36.1.7')));
    // On IPv6 every phone has its own end, and the Wi-Fi is the first half.
    expect(at('2405:201:1:2:aaaa::1'), at('2405:201:1:2:bbbb::9'));
    expect(at('2405:201:1:3::1'), isNot(at('2405:201:1:2::1')));
    for (final a in ['127.0.0.1', '192.168.1.40', '::1', 'fe80::1%3']) {
      expect(at(a, true), 'here', reason: a);
      expect(at(a), isNull, reason: 'online, $a is a machine between us');
    }
    expect(at('unknown'), isNull);
  });
}
