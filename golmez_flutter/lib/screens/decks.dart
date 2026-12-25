import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:golmez_client/golmez_client.dart';

import '../client.dart';
import '../kit/kit.dart';
import 'arrive.dart';
import 'new_table.dart';
import 'shop.dart';
import 'topics.dart';

final _deckProvider = FutureProvider.family<List<TopicCard>, TopicSize>(
  (ref, size) => client.topic.cards(size),
);

/// Four free decks, two that can be bought, and what else a host can own.
class DecksTab extends ConsumerWidget {
  const DecksTab(this.nav, {super.key});
  final Widget nav;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final shop = ref.watch(shopProvider).value ?? const <ShopItem>[];
    final pass = shop.where((i) => i.sku == 'pass').firstOrNull;
    final cards = [
      for (final s in TopicSize.values)
        (sizeArt[s]!.$1, sizeNames[s]!, 'Free', true, DeckPage(s) as Widget),
      for (final i in shop)
        if (i.sku.startsWith('deck:'))
          (
            deckArt[i.sku] ?? FontAwesomeIcons.layerGroup,
            i.name,
            i.owned ? 'Yours' : rupees(i.price),
            i.owned,
            PaidDeckPage(i.sku) as Widget,
          ),
    ];
    return Page56(
      sky: Sky.sunset,
      head: Bar(
        'DECKS',
        left: const SizedBox(),
        right: Builder(
          builder: (context) => RoundBtn(
            FontAwesomeIcons.gift,
            'I have a code',
            () => go(context, const RedeemPage()),
          ),
        ),
      ),
      nav: nav,
      children: [
        for (var i = 0; i < cards.length; i += 2)
          Builder(
            builder: (context) => Padding(
              padding: EdgeInsets.only(bottom: 1.6 * context.u),
              child: Row(
                spacing: 2 * context.u,
                children: [
                  for (final (icon, name, price, on, page)
                      in cards
                          .skip(
                            i,
                          )
                          .take(2))
                    Expanded(
                      child: Pan(
                        color: on ? h400 : c050,
                        label: '$name, $price',
                        onTap: () => go(context, page),
                        pad: const EdgeInsets.symmetric(
                          vertical: 2.6,
                          horizontal: 1,
                        ),
                        child: Builder(
                          builder: (context) => Column(
                            spacing: 0.9 * context.u,
                            children: [
                              Pic(icon, 10, color: context.c.j600),
                              FittedBox(child: Tx.al(name, F.sm)),
                              Tx(price, F.cap, color: h800),
                            ],
                          ),
                        ),
                      ),
                    ),
                  if (i + 1 == cards.length) const Expanded(child: SizedBox()),
                ],
              ),
            ),
          ),
        Tiles([
          (
            icon: FontAwesomeIcons.circleDot,
            name: 'Tables',
            sub: 'Wood, marble, brass',
            on: false,
            onTap: () => go(context, const LooksPage()),
          ),
          (
            icon: FontAwesomeIcons.crown,
            name: 'Host pass',
            sub: pass?.owned ?? false
                ? '${pass!.left ?? 0} sittings left'
                : 'Only hosts pay',
            on: false,
            onTap: () => go(context, const PassPage()),
          ),
        ]),
        const Gap(1),
        const Note('Nothing you can buy will ever change a score.'),
      ],
    );
  }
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
