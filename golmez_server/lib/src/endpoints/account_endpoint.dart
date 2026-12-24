import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';
import '../safety/stop_list.dart';

/// Guests and the player. Guests sign in anonymously first.
class AccountEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Creates or changes how others see you.
  Future<Player> guest(
    Session session,
    String nickname,
    int person,
    bool adult,
  ) async {
    if (!adult) {
      throw TableException(
        code: 'adults_only',
        message: 'Golmez is for people who are 18 or older.',
      );
    }
    final name = nickname.replaceAll(RegExp(r'\s+'), ' ').trim();
    if (name.isEmpty || name.length > 14) {
      throw TableException(
        code: 'limit_reached',
        message: 'A nickname has 1 to 14 letters.',
      );
    }
    if (patternCheck(name) != 0) {
      throw TableException(
        code: 'words_blocked',
        message: 'Another name, please.',
      );
    }
    final auth = session.authenticated!.authUserId;
    final old = await Player.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(auth),
    );
    if (old != null) {
      return Player.db.updateRow(
        session,
        old.copyWith(nickname: name, person: person.clamp(1, 8)),
      );
    }
    return Player.db.insertRow(
      session,
      Player(
        authUserId: auth,
        nickname: name,
        person: person.clamp(1, 8),
        adultDeclaredAt: DateTime.now(),
      ),
    );
  }

  /// Null until a seat has been picked.
  Future<Player?> me(Session session) async {
    final p = await Player.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(session.authenticated!.authUserId),
    );
    return p == null
        ? null
        : Player.db.updateRow(session, p.copyWith(lastSeenAt: DateTime.now()));
  }
}
