import 'dart:async';
import 'dart:convert';
import 'dart:io';

import '../generated/protocol.dart';
import 'table_engine.dart';
import 'tables.dart';

/// Which Wi-Fi somebody is on, from the address their calls come from. A home,
/// a hostel or a café shares one address. Null when we cannot tell.
///
/// With [local], a server on somebody's own computer, every phone on that
/// Wi-Fi has a private address and is with us.
// ponytail: the first forwarded address can be made up by a caller, who then
// sees the nicknames at an address they know. And one phone on IPv6 beside one
// on IPv4 miss each other. Both still have the table code.
String? networkOf(String address, {required bool local}) {
  final a = InternetAddress.tryParse(address.split('%').first);
  if (a == null) return null;
  var b = a.rawAddress;
  // ::ffff:192.168.1.4 is only another way to write 192.168.1.4.
  if (b.length == 16 &&
      b.take(10).every((x) => x == 0) &&
      b[10] == 255 &&
      b[11] == 255) {
    b = b.sublist(12);
  }
  final private = b.length == 4
      ? b[0] == 10 ||
            b[0] == 127 ||
            (b[0] == 172 && b[1] >= 16 && b[1] < 32) ||
            (b[0] == 192 && b[1] == 168) ||
            (b[0] == 169 && b[1] == 254) ||
            (b[0] == 100 && b[1] >= 64 && b[1] < 128)
      : a.isLoopback || a.isLinkLocal || (b[0] & 0xfe) == 0xfc;
  // Online this is a machine between us, and says nothing about the person.
  if (private) return local ? 'here' : null;
  return b.length == 4 ? b.join('.') : b.take(8).join(':');
}

class _Here {
  _Here(this.me, this.net, this.apart, this.out);
  final Player me;
  final String? net;
  final Set<int> apart;
  final StreamController<Near> out;
  String? door;
  NearCall? call;
  int calledMs = 0;
  String sent = '';
}

/// Everyone who has the app open, by Wi-Fi. Kept in memory and forgotten when
/// the app closes.
class Nearby {
  static final _all = <_Here>{};
  static final _calls = Limiter(12, const Duration(minutes: 1));
  static var _nextCall = 1;

  /// More than this is a whole campus or a phone company, not a room.
  static const most = 40;

  static Stream<Near> watch(
    Player me,
    String? net,
    Set<int> apart, {
    bool local = false,
  }) {
    final out = StreamController<Near>();
    final h = _Here(me, net, apart, out);
    Timer? look;
    out.onListen = () async {
      _all.add(h);
      _ring(net);
      // Tables open and begin without telling us, so we look again.
      // ponytail: every phone looks every two seconds. Listen to the tables
      // when thousands are open at once.
      look = Timer.periodic(const Duration(seconds: 2), (_) => _show(h));
      if (local) {
        h.door = await _myAddress();
        _show(h);
      }
    };
    out.onCancel = () {
      look?.cancel();
      _all.remove(h);
      _ring(net);
    };
    return out.stream;
  }

  static Iterable<Player> _near(_Here h) {
    if (h.net == null || !h.me.nearby) return const [];
    final all = {
      for (final o in _all)
        if (o.net == h.net && o.me.nearby && o.me.id != h.me.id) o.me.id!: o.me,
    };
    if (all.length >= most) return const [];
    return all.values.where((p) => !h.apart.contains(p.id));
  }

  /// The table where somebody sits now.
  static LiveTable? _tableOf(int? id) => Tables.all
      .where(
        (t) =>
            t.s.phase != Phase.closed && (t.engine.seatOf(id)?.online ?? false),
      )
      .firstOrNull;

  static bool _waits(LiveTable t) =>
      t.s.phase == Phase.lobby && t.s.hallId == null;

  static Near _view(_Here h) {
    final people = <NearPerson>[], tables = <int, LiveTable>{};
    for (final p in _near(h)) {
      final t = _tableOf(p.id);
      if (t == null) {
        people.add(_person(p));
      } else if (_waits(t) &&
          t.engine.seatViews().length < maxSeats &&
          !t.s.blocked.contains(h.me.id) &&
          !t.engine.people.any(h.apart.contains) &&
          !t.engine.isHere(h.me.id)) {
        tables[t.s.sittingId] = t;
      }
    }
    if (h.call case final c?) {
      final gone =
          c.code != null && !tables.values.any((t) => t.s.code == c.code);
      if (gone || nowMs() - h.calledMs > 60000) h.call = null;
    }
    return Near(
      people: people..sort((a, b) => a.playerId - b.playerId),
      tables: [
        for (final t in tables.values)
          SittingPeek(
            sittingId: t.s.sittingId,
            code: t.s.code,
            people: t.engine.seatViews(),
            topic: (t.s.topic ?? t.s.proposals.firstOrNull)?.text,
            full: false,
            phase: t.s.phase,
          ),
      ]..sort((a, b) => a.sittingId - b.sittingId),
      call: h.call,
      door: h.door,
    );
  }

  static NearPerson _person(Player p) =>
      NearPerson(playerId: p.id!, nickname: p.nickname, person: p.person);

  static void _show(_Here h) {
    if (h.out.isClosed) return;
    final v = _view(h), now = jsonEncode(v.toJson());
    if (now == h.sent) return;
    h
      ..sent = now
      ..out.add(v);
  }

  static void _ring(String? net) {
    for (final h in _all.where((h) => h.net == net).toList()) {
      _show(h);
    }
  }

  /// A wave, or "come and sit" when I am at a table that has not begun.
  static void call(Player me, int other) {
    _calls.use(me.id!);
    final t = _tableOf(me.id);
    for (final h in _all.where((h) => h.me.id == other).toList()) {
      if (!_near(h).any((p) => p.id == me.id)) continue;
      h
        ..calledMs = nowMs()
        ..call = NearCall(
          id: _nextCall++,
          from: _person(me),
          code: t != null && _waits(t) ? t.s.code : null,
        );
      _show(h);
    }
  }

  /// They never want to meet again, from this moment.
  static void part(int a, int b) {
    for (final h in _all) {
      if (h.me.id == a) h.apart.add(b);
      if (h.me.id == b) h.apart.add(a);
    }
  }

  /// What phones on the same Wi-Fi call this computer.
  static Future<String?> _myAddress() async {
    final made = RegExp(
      'vmware|virtual|vethernet|wsl|docker|bluetooth|tun|tap|vpn',
      caseSensitive: false,
    );
    final all = [
      for (final n in await NetworkInterface.list(
        type: InternetAddressType.IPv4,
      ))
        if (!made.hasMatch(n.name)) n,
    ];
    final air = RegExp('wi-?fi|wlan|wlp|en0', caseSensitive: false);
    all.sort(
      (a, b) => (air.hasMatch(b.name) ? 1 : 0) - (air.hasMatch(a.name) ? 1 : 0),
    );
    return all.firstOrNull?.addresses.firstOrNull?.address;
  }
}
