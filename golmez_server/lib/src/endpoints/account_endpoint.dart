import 'dart:convert';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';
import '../owl/owl_service.dart' show owlLanguages;
import '../safety/stop_list.dart';
import '../table/tables.dart';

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

  /// How the app looks and listens for this person.
  Future<Player> settings(
    Session session, {
    int? textSize,
    bool? calm,
    bool? captions,
    bool? alwaysType,
    bool? keepWords,
    bool? nearby,
    bool? hideShop,

    String? owlLanguage,
  }) async {
    if (owlLanguage != null && !owlLanguages.containsKey(owlLanguage)) {
      throw TableException(code: 'empty', message: 'The owl cannot do that.');
    }
    final p = await Tables.player(session);
    return Player.db.updateRow(
      session,
      p.copyWith(
        textSize: textSize?.clamp(0, 2),
        calm: calm,
        captions: captions,
        alwaysType: alwaysType,
        keepWords: keepWords,
        nearby: nearby,
        hideShop: hideShop,

        owlLanguage: owlLanguage,
      ),
    );
  }

  /// Everything we keep about the caller, as text they can save. Other
  /// people's words are theirs and stay out.
  Future<String> export(Session session) async {
    final me = await Tables.player(session);
    Tables.aiCalls.use(me.id!);
    final links = await PlanMember.db.find(
      session,
      where: (t) => t.playerId.equals(me.id!),
    );
    final plans = await Plan.db.find(
      session,
      where: (t) => t.id.inSet({for (final l in links) l.planId}),
      orderBy: (t) => t.id,
    );
    final things = await Entitlement.db.find(
      session,
      where: (t) => t.playerId.equals(me.id!),
    );
    return const JsonEncoder.withIndent('  ').convert({
      'nickname': me.nickname,
      'stars': me.stars,
      'since': me.createdAt.toIso8601String(),
      'settings': {
        'textSize': me.textSize,
        'calm': me.calm,
        'captions': me.captions,
        'alwaysType': me.alwaysType,
        'keepWords': me.keepWords,
        'nearby': me.nearby,
        'owlLanguage': me.owlLanguage,
        'place': me.look,
        'chair': me.chair,
        'cup': me.cup,
      },
      'owned': [
        for (final e in things)
          {'what': e.sku, 'until': e.endsAt?.toIso8601String()},
      ],
      'plans': [
        for (final p in plans)
          {
            'title': p.title,
            'topic': p.topic.text,
            'made': p.createdAt.toIso8601String(),
            'score': p.score,
            'worked': p.worked,
            'public': p.shown,
            'plan': p.asText,
            'myChits': [
              for (final c in p.chits)
                if (c.authorId == me.id)
                  {'kind': c.kind.name, 'text': c.text, 'said': c.words},
            ],
          },
      ],
    });
  }

  /// The keepers' warning has been read.
  Future<Player> heardWarning(Session session) async => Player.db.updateRow(
    session,
    (await Tables.player(session)).copyWith(warning: null),
  );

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

  /// Guests who are about to sign in, by a secret only their phone knows.
  static final _carried = <String, ({int playerId, DateTime until})>{};

  /// Before signing in: a secret that lets the account take this guest over.
  Future<String> carry(Session session) async {
    final me = await Tables.player(session);
    Tables.aiCalls.use(me.id!);
    _carried.removeWhere(
      (_, c) => c.playerId == me.id || c.until.isBefore(DateTime.now()),
    );
    final secret = const Uuid().v4();
    _carried[secret] = (
      playerId: me.id!,
      until: DateTime.now().add(const Duration(minutes: 20)),
    );
    return secret;
  }

  /// After signing in: the guest becomes this account, plans and stars too.
  Future<Player> bring(Session session, String secret) async {
    final c = _carried.remove(secret);
    if (c == null || c.until.isBefore(DateTime.now())) {
      throw TableException(
        code: 'nothing',
        message: 'That took too long. Your guest plans stay on this phone.',
      );
    }
    final auth = session.authenticated!.authUserId;
    return session.db.transaction((tx) async {
      final guest = (await Player.db.findById(
        session,
        c.playerId,
        transaction: tx,
      ))!;
      final mine = await Player.db.findFirstRow(
        session,
        where: (t) => t.authUserId.equals(auth),
        transaction: tx,
      );
      if (mine == null) {
        return Player.db.updateRow(
          session,
          guest.copyWith(authUserId: auth),
          transaction: tx,
        );
      }
      if (mine.id == guest.id) return mine;
      await _rename(session, tx, guest.id!, to: mine.id!);
      final had = await CircleMember.db.deleteWhere(
        session,
        where: (t) => t.playerId.equals(guest.id!),
        transaction: tx,
      );
      await CircleMember.db.insert(
        session,
        [
          for (final m in had)
            CircleMember(circleId: m.circleId, playerId: mine.id!),
        ],
        transaction: tx,
        ignoreConflicts: true,
      );
      await Player.db.updateRow(
        session,
        guest.copyWith(stars: 0),
        transaction: tx,
      );
      return Player.db.updateRow(
        session,
        mine.copyWith(stars: mine.stars + guest.stars),
        transaction: tx,
      );
    });
  }

  /// Takes this person out of everything. Plans stay with the others at the
  /// table, where the name becomes a former guest.
  Future<void> delete(Session session) async {
    final auth = session.authenticated!.authUserId;
    final me = await Player.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(auth),
    );
    await session.db.transaction((tx) async {
      if (me != null) {
        await _rename(session, tx, me.id!);
        await CircleMember.db.deleteWhere(
          session,
          where: (t) => t.playerId.equals(me.id!),
          transaction: tx,
        );
        await Player.db.updateRow(
          session,
          me.copyWith(
            nickname: 'Former guest',
            authUserId: const Uuid().v4obj(),
            stars: 0,
          ),
          transaction: tx,
        );
      }
      try {
        await AuthServices.instance.authUsers.delete(
          session,
          authUserId: auth,
          transaction: tx,
        );
      } on AuthUserNotFoundException {
        // Gone already, which is what was asked for.
      }
    });
  }

  /// Moves every plan of player [from] to player [to], or takes the name out.
  Future<void> _rename(
    Session session,
    Transaction tx,
    int from, {
    int? to,
  }) async {
    final links = await PlanMember.db.find(
      session,
      where: (t) => t.playerId.equals(from),
      transaction: tx,
    );
    final plans = await Plan.db.find(
      session,
      where: (t) => t.id.inSet({for (final l in links) l.planId}),
      transaction: tx,
    );
    for (final p in plans) {
      final link = links.firstWhere((l) => l.planId == p.id);
      final others = p.people.where((s) => s.playerId != from).toList();
      final both = others.any((s) => s.playerId == to);
      if (to == null) {
        final left = await PlanMember.db.count(
          session,
          where: (t) => t.planId.equals(p.id!) & t.playerId.notEquals(from),
          transaction: tx,
        );
        if (left == 0) {
          await Plan.db.deleteRow(session, p, transaction: tx);
          continue;
        }
      }
      if (to == null || both) {
        await PlanMember.db.deleteRow(session, link, transaction: tx);
      } else {
        await PlanMember.db.updateRow(
          session,
          link.copyWith(playerId: to),
          transaction: tx,
        );
      }
      for (final e in await ProblemEntry.db.find(
        session,
        where: (t) => t.planId.equals(p.id!),
        transaction: tx,
      )) {
        await ProblemEntry.db.updateRow(
          session,
          e.copyWith(
            agreed: {
              for (final i in e.agreed)
                if (i != from) i else ?to,
            }.toList(),
          ),
          transaction: tx,
        );
      }
      if (both) continue; // the same person sat there twice
      await Plan.db.updateRow(
        session,
        p.copyWith(
          people: [
            for (final s in p.people)
              if (s.playerId != from)
                s
              else if (to != null)
                s.copyWith(playerId: to)
              else
                s.copyWith(nickname: 'A former guest'),
          ],
          chits: [
            for (final c in p.chits)
              c.authorId != from
                  ? c
                  : to == null
                  ? c.copyWith(words: null)
                  : c.copyWith(authorId: to),
          ],
          points: [
            for (final x in p.points)
              x.playerId == from && to != null ? x.copyWith(playerId: to) : x,
          ],
          consents: [
            for (final i in p.consents ?? const <int>[])
              i == from && to != null ? to : i,
          ],
        ),
        transaction: tx,
      );
    }
  }
}
