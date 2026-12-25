import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// What anybody may see without signing in.
class PublicEndpoint extends Endpoint {
  /// A plan every author agreed to show. No talk, no points and, unless they
  /// all wanted it, no names.
  Future<Plan> plan(Session session, int planId) async {
    final p = await Plan.db.findById(session, planId);
    if (p == null || !p.shown) {
      throw TableException(
        code: 'plan_not_found',
        message: 'That plan is not public.',
      );
    }
    return forEveryone(p, names: !p.hideNames);
  }
}

/// The plan without the talk, the points and, unless asked, the names.
Plan forEveryone(Plan p, {required bool names}) => p.copyWith(
  chits: [],
  points: [],
  asText: '',
  consents: null,
  people: [
    if (names)
      for (final s in p.people)
        SeatView(
          playerId: 0,
          nickname: s.nickname,
          person: s.person,
          host: false,
          online: false,
          turns: 0,
          notes: 0,
          ready: false,
          sealed: false,
        ),
  ],
);
