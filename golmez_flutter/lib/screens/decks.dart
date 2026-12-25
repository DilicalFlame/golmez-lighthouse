import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:golmez_client/golmez_client.dart';

import '../client.dart';
import '../kit/kit.dart';
import 'arrive.dart';
import 'new_table.dart';
import 'topics.dart';

final _deckProvider = FutureProvider.family<List<TopicCard>, TopicSize>(
  (ref, size) => client.topic.cards(size),
);

/// The four free decks: a hundred topics.
class DecksTab extends StatelessWidget {
  const DecksTab(this.nav, {super.key});
  final Widget nav;
  @override
  Widget build(BuildContext context) => Page56(
    sky: Sky.sunset,
    head: const Bar('DECKS', left: SizedBox()),
    nav: nav,
    children: [
      for (final s in TopicSize.values)
        R(
          sizeNames[s]!,
          icon: sizeArt[s]!.$1,
          sub: sizeArt[s]!.$2,
          right: 'Free',
          onTap: () => go(context, DeckPage(s)),
        ),
      const Gap(2),
      const Note(
        'Every deck here is free. Nothing you can buy will ever change a score.',
      ),
    ],
  );
}

class DeckPage extends ConsumerWidget {
  const DeckPage(this.size, {super.key});
  final TopicSize size;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cards = ref.watch(_deckProvider(size));
    return Page56(
      sky: Sky.sunset,
      head: Bar(sizeNames[size]!.toUpperCase()),
      children: [
        if (cards.hasError)
          R(
            'The deck did not open',
            icon: FontAwesomeIcons.arrowsRotate,
            sub: 'Tap to try again',
            onTap: () => ref.invalidate(_deckProvider(size)),
          ),
        for (final t in cards.value ?? const <TopicCard>[])
          R(
            t.text,
            icon: sizeArt[size]!.$1,
            sub: t.serious ? 'A serious one' : null,
            onTap: () => go(context, KindPage(topic: t)),
          ),
      ],
    );
  }
}
