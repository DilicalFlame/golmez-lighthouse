import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:golmez_client/golmez_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../client.dart';
import '../kit/kit.dart' show Ease;

/// Who is holding this phone. Null until they have picked a seat.
final playerProvider = AsyncNotifierProvider<PlayerNotifier, Player?>(
  PlayerNotifier.new,
);

class PlayerNotifier extends AsyncNotifier<Player?> {
  @override
  Future<Player?> build() async {
    await clientReady;
    final p = client.auth.isAuthenticated ? await client.account.me() : null;
    Ease.follow(p);
    return p;
  }

  /// Sits down as a guest: no password, no email.
  Future<void> sitDown(String name, int person) async {
    if (!client.auth.isAuthenticated) {
      await client.auth.updateSignedInUser(await client.anonymousIdp.login());
    }
    state = AsyncData(await client.account.guest(name, person, true));
  }

  Future<void> refresh() => change(client.account.me());

  /// Shows what a call answered with. [Ease] first, so the pages that build
  /// again already have the right size.
  Future<void> change(Future<Player?> call) async {
    final p = await call;
    Ease.follow(p);
    state = AsyncData(p);
  }
}

/// How far the server's clock is ahead of this phone's, in milliseconds.
int _offset = 0;
bool _measured = false;
int serverNow() => DateTime.now().millisecondsSinceEpoch + _offset;

Future<void> _measure() async {
  if (_measured) return;
  final tries = <int>[];
  for (var i = 0; i < 5; i++) {
    final a = DateTime.now().millisecondsSinceEpoch;
    final there = await client.sitting.time();
    final b = DateTime.now().millisecondsSinceEpoch;
    tries.add(there - (a + b) ~/ 2);
  }
  tries.sort();
  _offset = tries[2];
  _measured = true;
}

/// Who has the app open on the same Wi-Fi, and their tables. The terrace keeps
/// listening while other pages lie on top of it.
final nearProvider = StreamProvider.autoDispose<Near>((ref) async* {
  // A new name, face or choice to hide: come in again.
  ref.watch(
    playerProvider.select((p) {
      final me = p.value;
      return (me?.id, me?.nickname, me?.person, me?.nearby);
    }),
  );
  var on = true;
  ref.onDispose(() => on = false);
  while (on) {
    try {
      await for (final n in client.nearby.watch()) {
        door = n.door;
        yield n;
      }
    } catch (_) {
      // The line fell. Try again below.
    }
    await Future<void>.delayed(const Duration(seconds: 3));
  }
});

@immutable
class Link {
  const Link({
    this.view,
    this.hall,
    this.caption,
    this.lost = false,
    this.gone,
    this.hands = const {},
  });
  final TableView? view;

  /// What a big screen shows when it belongs to a hall.
  final HallView? hall;

  /// The speaker's words so far.
  final String? caption;

  /// The line is down and we are trying again.
  final bool lost;

  /// The table cannot be reached any more, and why.
  final String? gone;

  /// Where other hands are on the page.
  final Map<int, Hand> hands;

  Link copy({
    TableView? view,
    HallView? hall,
    String? Function()? caption,
    bool? lost,
    String? gone,
    Map<int, Hand>? hands,
  }) => Link(
    view: view ?? this.view,
    hall: hall ?? this.hall,
    caption: caption == null ? this.caption : caption(),
    lost: lost ?? this.lost,
    gone: gone ?? this.gone,
    hands: hands ?? this.hands,
  );
}

/// A table this phone sits at.
final tableProvider = NotifierProvider.autoDispose.family<TableLink, Link, int>(
  TableLink.new,
);

/// A big screen that has shown a pairing code. The key is its secret.
final screenProvider = NotifierProvider.autoDispose
    .family<ScreenLink, Link, String>(ScreenLink.new);

class TableLink extends _Watcher {
  TableLink(this.sittingId);
  final int sittingId;
  @override
  Stream<TableEvent> open() => client.sitting.watch(sittingId);
}

class ScreenLink extends _Watcher {
  ScreenLink(this.token);
  final String token;
  @override
  Stream<TableEvent> open() => client.screen.watch(token);
}

abstract class _Watcher extends Notifier<Link> {
  Stream<TableEvent> open();
  StreamSubscription<TableEvent>? _sub;
  Timer? _again;
  var _tries = 0;
  var _closed = false;

  @override
  Link build() {
    _closed = false;
    ref.onDispose(() {
      _closed = true;
      _again?.cancel();
      _sub?.cancel();
    });
    Future.microtask(_connect);
    return const Link();
  }

  Future<void> _connect() async {
    if (_closed) return;
    await _sub?.cancel();
    try {
      await _measure();
    } catch (_) {
      // The big screen has no sign-in and uses its own clock; a phone tries
      // again with the connection below.
    }
    if (_closed) return;
    _sub = open().listen(_got, onError: _failed, onDone: () => _failed(null));
  }

  void _got(TableEvent e) {
    if (_closed) return;
    _tries = 0;
    // Screens cannot ask for the time, so they learn it from events.
    if (!_measured) {
      _offset = e.serverMs - DateTime.now().millisecondsSinceEpoch;
    }
    if (e.hall case final h?) {
      state = state.copy(hall: h, lost: false);
    } else if (e.hand case final h?) {
      state = state.copy(hands: {...state.hands, h.playerId: h});
    } else if (e.caption case final words?) {
      state = state.copy(caption: () => words);
    } else if (e.view case final v?) {
      final newTurn = v.turn?.id != state.view?.turn?.id;
      state = state.copy(
        view: v,
        lost: false,
        caption: newTurn ? () => v.turn?.words : null,
        hands: v.phase == Phase.make ? null : const {},
      );
    }
  }

  void _failed(Object? e) {
    if (_closed) return;
    if (e is TableException) {
      state = state.copy(gone: e.message);
      return;
    }
    if (state.view?.phase == Phase.closed) {
      state = state.copy(gone: 'The table has closed.');
      return;
    }
    state = state.copy(lost: true);
    const waits = [500, 1000, 2000, 4000, 5000];
    _again?.cancel();
    _again = Timer(
      Duration(milliseconds: waits[_tries < 4 ? _tries : 4]),
      _connect,
    );
    _tries++;
  }
}

extension Reading on TableView {
  SeatView? seat(int? id) => seats.where((s) => s.playerId == id).firstOrNull;
  SeatView? get me => seat(meId);
  bool get iHost => meId == hostId;
  String nameOf(int? id) =>
      id == meId ? 'You' : seat(id)?.nickname ?? 'A friend';
  ChitView? chit(int? id) => chits.where((c) => c.id == id).firstOrNull;
  String by(ChitView c) => c.byTota ? 'Tota, AI seat' : nameOf(c.authorId);

  double secondsLeft(int? end) =>
      end == null ? 0 : (end - serverNow()).clamp(0, 1 << 40) / 1000;
}
