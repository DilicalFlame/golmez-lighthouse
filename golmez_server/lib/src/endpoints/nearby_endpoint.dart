import 'package:serverpod/serverpod.dart';

import '../care/care.dart';
import '../generated/protocol.dart';
import '../table/nearby.dart';

/// Finds the people and the tables on the same Wi-Fi, without a code.
class NearbyEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Stream<Near> watch(Session session) async* {
    final me = await Care.sitter(session);
    final local = session.serverpod.runMode != ServerpodRunMode.production;
    yield* Nearby.watch(
      me,
      networkOf(session.request?.remoteInfo ?? '127.0.0.1', local: local),
      await Care.apart(session, me.id!),
      local: local,
    );
  }

  Future<void> call(Session session, int playerId) async =>
      Nearby.call(await Care.sitter(session), playerId);
}
