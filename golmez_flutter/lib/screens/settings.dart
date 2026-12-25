import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:golmez_client/golmez_client.dart';

import '../client.dart';
import '../kit/kit.dart';
import '../table/link.dart';
import 'account.dart';
import 'arrive.dart';
import 'you.dart';

const owlTongues = {
  'hinglish': ('Hinglish', 'Like your friends do'),
  'english': ('English', null),
  'hindi': ('Hindi', null),
};
const _sizes = {0: 'Standard', 1: 'Bigger', 2: 'Biggest'};

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(playerProvider).value!;
    final signedIn = ref.watch(signedInProvider).value ?? false;
    return Page56(
      sky: Sky.night,
      head: const Bar('SETTINGS'),
      children: [
        for (final (icon, name, sub, page)
            in <(FaIconData, String, String, Widget)>[
              if (!signedIn)
                (
                  FontAwesomeIcons.solidUser,
                  'Account',
                  'Sign in with your email',
                  const SignInPage(),
                ),
              (
                FontAwesomeIcons.user,
                'Name and face',
                me.nickname,
                const SeatPage(),
              ),
              (
                FontAwesomeIcons.microphone,
                'Voice',
                me.alwaysType ? 'Always type' : 'Test it, or always type',
                const SpeakSettingsPage(),
              ),
              (
                FontAwesomeIcons.gavel,
                'The owl speaks',
                owlTongues[me.owlLanguage]?.$1 ?? 'English',
                const OwlTonguePage(),
              ),
              (
                FontAwesomeIcons.eye,
                'Easier to see',
                _sizes[me.textSize]!,
                const EasierPage(),
              ),
              (
                FontAwesomeIcons.lock,
                'Privacy and data',
                'Audio is never kept',
                const PrivacyPage(),
              ),
            ])
          R(
            name,
            icon: icon,
            sub: sub,
            rightWidget: chevron,
            onTap: () => go(context, page),
          ),
      ],
    );
  }
}

class SpeakSettingsPage extends ConsumerWidget {
  const SpeakSettingsPage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(playerProvider).value!;
    return Page56(
      sky: Sky.night,
      head: const Bar('VOICE'),
      children: [
        R(
          'Test the microphone',
          icon: FontAwesomeIcons.microphone,
          sub: 'Hindi, English or both',
          rightWidget: chevron,
          onTap: () => go(context, const VoicePage()),
        ),
        Toggle(
          'Always type',
          'For quiet places. Same time, same points',
          FontAwesomeIcons.keyboard,
          me.alwaysType,
          () => ref
              .read(playerProvider.notifier)
              .change(client.account.settings(alwaysType: !me.alwaysType)),
        ),
      ],
    );
  }
}

class OwlTonguePage extends ConsumerWidget {
  const OwlTonguePage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(playerProvider).value!;
    return Page56(
      sky: Sky.night,
      head: const Bar('LANGUAGE'),
      children: [
        const Sc('The owl speaks'),
        for (final e in owlTongues.entries)
          R(
            e.value.$1,
            icon: FontAwesomeIcons.gavel,
            sub: e.value.$2,
            on: me.owlLanguage == e.key,
            onTap: () => ref
                .read(playerProvider.notifier)
                .change(client.account.settings(owlLanguage: e.key)),
          ),
        const Gap(1),
        const Note('At tables you host from now on. People may speak any.'),
      ],
    );
  }
}

class EasierPage extends ConsumerWidget {
  const EasierPage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(playerProvider).value!;
    Future<void> set(Future<Player> p) =>
        ref.read(playerProvider.notifier).change(p);
    return Page56(
      sky: Sky.night,
      head: const Bar('EASIER TO SEE'),
      children: [
        const Sc('Size of words'),
        Seg(
          const {0: 'A', 1: 'A+', 2: 'A++'},
          me.textSize,
          (n) => set(client.account.settings(textSize: n)),
        ),
        const Gap(2),
        Toggle(
          'Calm motion',
          'No bouncing or turning',
          FontAwesomeIcons.wind,
          me.calm,
          () => set(client.account.settings(calm: !me.calm)),
        ),
        Toggle(
          'Live captions',
          'While others speak',
          FontAwesomeIcons.closedCaptioning,
          me.captions,
          () => set(client.account.settings(captions: !me.captions)),
        ),
      ],
      foot: [Btn('LOOKS GOOD', () => Navigator.of(context).pop())],
    );
  }
}
