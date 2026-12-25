import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:golmez_client/golmez_client.dart';

import '../client.dart';
import '../kit/kit.dart';
import '../table/link.dart';
import '../table/mic.dart';
import 'account.dart';
import 'arrive.dart';
import 'card.dart';
import 'circle.dart';
import 'keepers.dart';
import 'learn.dart';
import 'plans.dart';
import 'settings.dart';
import 'stars.dart';

class YouTab extends ConsumerWidget {
  const YouTab(this.nav, {super.key});
  final NavBar nav;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(playerProvider).value!;
    final plans = ref.watch(plansProvider).value ?? const <Plan>[];
    final title = plans.isEmpty
        ? null
        : plans.first.points
              .where((p) => p.playerId == me.id)
              .firstOrNull
              ?.title;
    return Page56(
      sky: Sky.sunny,
      floor: 40,
      nav: nav,
      back: (p) => p.light(28, 10, 4),
      children: [
        const Gap(8),
        Center(
          child: Poke(
            Art(
              26,
              24,
              (p) => p.guy(me.person, 13, 23, 7.2, pose: Pose.cheer),
            ),
            label: me.nickname,
            says: const ['Hello!', 'That is me.', 'Again!'],
          ),
        ),
        Center(
          child: Builder(
            builder: (context) => Tap(
              onTap: () => go(context, const SeatPage()),
              label: 'Change your name and face',
              builder: (_, _) => Plate(
                '${me.nickname}${title == null ? '' : ', the $title'}'
                    .toUpperCase(),
                gold: true,
              ),
            ),
          ),
        ),
        const Gap(2),
        Builder(
          builder: (context) => Row(
            spacing: context.u,
            children: [
              for (final (n, what, open) in [
                (me.stars, 'STARS', () => go(context, const StarsPage())),
                (plans.length, 'PLANS', () => nav.go(1)),
                (
                  plans.where((p) => p.worked == 'worked').length,
                  'WORKED',
                  () => nav.go(1),
                ),
              ])
                Expanded(
                  child: Pan(
                    label: '$n ${what.toLowerCase()}',
                    onTap: open,
                    pad: const EdgeInsets.symmetric(vertical: 1.6),
                    child: Column(
                      children: [
                        Tx.al('$n', F.hd),
                        Builder(
                          builder: (context) =>
                              Tx(what, F.cap, color: context.slate),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
        const Gap(2),
        if (ref.watch(signedInProvider).value == false)
          R(
            'Keep your plans',
            icon: FontAwesomeIcons.envelope,
            sub: 'Sign in with your email',
            rightWidget: const SizedBox(),
            on: true,
            onTap: () => go(context, const SignInPage()),
          ),
        Tiles([
          (
            icon: FontAwesomeIcons.chartPie,
            name: 'How you think',
            sub: null,
            on: false,
            onTap: () => go(context, const ThinkStylePage()),
          ),
          (
            icon: FontAwesomeIcons.users,
            name: 'Circles',
            sub: switch (ref.watch(circlesProvider).value) {
              [final c] => c.name,
              [_, _, ...] && final all => '${all.length} circles',
              _ => 'Your friends',
            },
            on: false,
            onTap: () => go(context, const CirclesPage()),
          ),
          (
            icon: FontAwesomeIcons.graduationCap,
            name: 'Learn',
            sub: null,
            on: false,
            onTap: () => go(context, const LearnPage()),
          ),
          (
            icon: FontAwesomeIcons.gear,
            name: 'Settings',
            sub: null,
            on: false,
            onTap: () => go(context, const SettingsPage()),
          ),
        ]),
        if (ref.watch(keeperProvider).value ?? false)
          R(
            "Keepers' console",
            icon: FontAwesomeIcons.key,
            sub: 'Reports, topics, costs',
            onTap: () => go(context, const KeepersPage()),
          ),
      ],
    );
  }
}

class ThinkStylePage extends ConsumerWidget {
  const ThinkStylePage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(playerProvider).value!;
    final chits = [
      for (final p in ref.watch(plansProvider).value ?? const <Plan>[])
        ...p.chits.where((c) => c.authorId == me.id),
    ].take(30).toList();
    final builds = chits.where((c) => c.buildOnId != null).length;
    return Page56(
      sky: Sky.sunny,
      head: const Bar('HOW YOU THINK'),
      children: chits.isEmpty
          ? const [
              Gap(20),
              Mid('Say something at a table first.', F.md, slab: true),
            ]
          : [
              Sc('Your last ${chits.length} chits'),
              Pan(
                pad: const EdgeInsets.all(3),
                child: Builder(
                  builder: (context) => Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: 2 * context.u,
                    children: [
                      for (final k in ChitKind.values) ...[
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Tx('${kindNames[k]}s', F.sm, w: 700),
                            Tx(
                              '${chits.where((c) => c.kind == k).length}',
                              F.sm,
                            ),
                          ],
                        ),
                        Meter(
                          chits.where((c) => c.kind == k).length / chits.length,
                          h: 1.6,
                          color: k.index < 2 ? h400 : context.c.j400,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const Gap(2),
              Note(
                builds * 3 >= chits.length
                    ? "You often build on somebody else's chit. Tables need that."
                    : 'Try building on one chit from somebody else at each table.',
              ),
            ],
    );
  }
}

/// Say a few words and see what was heard.
class VoicePage extends StatefulWidget {
  const VoicePage({super.key});
  @override
  State<VoicePage> createState() => _VoicePageState();
}

class _VoicePageState extends State<VoicePage> {
  final _mic = Mic();
  String? _heard;
  bool _on = false, _blocked = false;

  @override
  void dispose() {
    _mic.stop().whenComplete(_mic.dispose);
    super.dispose();
  }

  Future<void> _test() async {
    final sound = await _mic.open();
    if (sound == null) {
      if (mounted) setState(() => _blocked = true);
      return;
    }
    if (!mounted) return;
    setState(() {
      _on = true;
      _blocked = false;
      _heard = null;
    });
    final heard = client.voice.check(sound);
    await Future<void>.delayed(const Duration(seconds: 5));
    if (!mounted) return;
    await _mic.stop();
    try {
      final h = await heard;
      if (mounted) setState(() => _heard = h);
    } finally {
      if (mounted) setState(() => _on = false);
    }
  }

  @override
  Widget build(BuildContext context) => Page56(
    sky: _blocked ? Sky.gloomy : Sky.night,
    head: const Bar('VOICE'),
    children: [
      const Gap(4),
      Center(
        child: Art(34, 38, (p) {
          p.mic(17, 24, 10);
          if (_blocked) {
            p.canvas.drawLine(
              const Offset(3, 2),
              const Offset(31, 36),
              p.line(h400, 1.4),
            );
          }
        }),
      ),
      ValueListenableBuilder(
        valueListenable: _mic.level,
        builder: (context, l, _) => Meter(l, h: 2.6),
      ),
      const Gap(4),
      if (_blocked) ...[
        const Mid('I cannot hear you', F.ti, slab: true),
        const Gap(2),
        const Mid(
          'Allow the microphone for Golmez in your phone or browser settings. Typing works just as well.',
          F.bd,
          w: 700,
        ),
      ] else if (_heard != null)
        Note(
          _heard!.isEmpty
              ? 'I heard nothing. A little closer?'
              : 'I heard: “$_heard”',
        )
      else
        Mid(
          _on
              ? 'Say anything, in Hindi, English or both'
              : 'Five seconds, any language',
          F.bd,
        ),
    ],
    foot: [Btn(_on ? 'LISTENING' : 'TEST', _on ? null : _test)],
  );
}

class PrivacyPage extends ConsumerWidget {
  const PrivacyPage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) => Page56(
    sky: Sky.night,
    head: const Bar('PRIVACY'),
    foot: [
      Builder(
        builder: (context) => Quiet(
          'People I never sit with',
          () => go(context, const BlockedPage()),
        ),
      ),
      Quiet(
        'Delete everything of mine',
        () => go(context, const LeavingPage()),
      ),
    ],
    children: [
      Toggle(
        'Keep my words',
        'For thirty days. Your chits stay with the plan',
        FontAwesomeIcons.scroll,
        ref.watch(playerProvider).value?.keepWords ?? true,
        () => ref
            .read(playerProvider.notifier)
            .change(
              client.account.settings(
                keepWords: !(ref.read(playerProvider).value?.keepWords ?? true),
              ),
            ),
      ),
      Toggle(
        'Seen on this Wi-Fi',
        'Your name and face. Off: you see nobody too',
        FontAwesomeIcons.wifi,
        ref.watch(playerProvider).value?.nearby ?? true,
        () => ref
            .read(playerProvider.notifier)
            .change(
              client.account.settings(
                nearby: !(ref.read(playerProvider).value?.nearby ?? true),
              ),
            ),
      ),
      Builder(
        builder: (context) => R(
          'Download my data',
          icon: FontAwesomeIcons.download,
          sub: 'Your plans, chits and settings',
          onTap: () async {
            final text = await client.account.export();
            if (context.mounted) {
              await sendText(context, text, 'golmez-my-data.json');
            }
          },
        ),
      ),
      const Gap(2),
      const Line(
        FontAwesomeIcons.microphoneSlash,
        'Your voice becomes words and is then gone. Sound is never kept.',
      ),
      const Line(
        FontAwesomeIcons.mugHot,
        'Who poured what is forgotten the moment the glass fills.',
      ),
      const Line(
        FontAwesomeIcons.gavel,
        'The owl sees the plan and the topic. Never a name.',
      ),
      const Line(
        FontAwesomeIcons.user,
        'We know your nickname and your face at the table, and your email if you sign in.',
      ),
      const Line(
        FontAwesomeIcons.lock,
        'Plans are seen only by the people who made them, until all of them agree to show one.',
      ),
    ],
  );
}

final blockedProvider = FutureProvider.autoDispose<Map<int, String>>(
  (ref) => client.safety.blocked(),
);

class BlockedPage extends ConsumerWidget {
  const BlockedPage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final all = ref.watch(blockedProvider);
    return Page56(
      sky: Sky.night,
      head: const Bar('NEVER TOGETHER'),
      children: [
        if (all.value?.isEmpty ?? false) ...[
          const Gap(20),
          const Mid('Nobody. Good.', F.ti, slab: true),
        ],
        for (final e in (all.value ?? const <int, String>{}).entries)
          R(
            e.value,
            icon: FontAwesomeIcons.userSlash,
            sub: 'Tap to allow it again',
            onTap: () async {
              await client.safety.unblock(e.key);
              ref.invalidate(blockedProvider);
            },
          ),
      ],
    );
  }
}
