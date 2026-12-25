import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:golmez_client/golmez_client.dart';

import '../client.dart';
import '../kit/kit.dart';
import '../table/link.dart';
import 'arrive.dart';
import 'new_table.dart';

final shopProvider = FutureProvider<List<ShopItem>>(
  (ref) => client.shop.list(),
);
final paidDeckProvider = FutureProvider.autoDispose.family<DeckView, String>(
  (ref, sku) => client.shop.deck(sku),
);

String rupees(int n) {
  final s = '$n';
  return '₹${s.length < 4 ? s : '${s.substring(0, s.length - 3)},${s.substring(s.length - 3)}'}';
}

/// No shop is connected yet, and nothing here pretends to be one.
Future<void> buySheet(BuildContext context, ShopItem i) => sheet(
  context,
  (context) => [
    Mid(i.name, F.ti, slab: true),
    const Gap(2),
    const Mid(
      'Buying opens when Golmez is in Google Play. Nothing has been charged.',
      F.bd,
      w: 700,
    ),
    const Gap(3),
    Btn('I HAVE A CODE', () {
      shut(context);
      go(context, const RedeemPage());
    }),
    Btn.bone('Not now', () => shut(context)),
  ],
);

/// Gift and campus codes.
class RedeemPage extends ConsumerStatefulWidget {
  const RedeemPage({super.key});
  @override
  ConsumerState<RedeemPage> createState() => _RedeemPageState();
}

class _RedeemPageState extends ConsumerState<RedeemPage> {
  final _code = TextEditingController();
  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Page56(
    sky: Sky.sunset,
    head: const Bar('A GIFT'),
    children: [
      const Gap(8),
      const Mid('Type the code you were given', F.md, slab: true),
      const Gap(4),
      Field(
        _code,
        max: 10,
        hint: 'K7PMQ2RX4A',
        caps: TextCapitalization.characters,
        label: 'Gift code',
      ),
      const Gap(3),
      const Note('It opens a deck, a table, a pass or a campus kit.'),
    ],
    foot: [
      Builder(
        builder: (context) => Btn('OPEN IT', () async {
          final old = {
            for (final i in ref.read(shopProvider).value ?? const <ShopItem>[])
              i.sku: i.left ?? (i.owned ? 1 : 0),
          };
          final now = await client.shop.redeem(_code.text);
          ref
            ..invalidate(shopProvider)
            ..invalidate(paidDeckProvider);
          if (!context.mounted) return;
          final got = now
              .where((i) => (i.left ?? (i.owned ? 1 : 0)) > (old[i.sku] ?? 0))
              .toList();
          // A pass opens the decks too; the pass is the news.
          final it =
              got.where((i) => i.sku == 'pass').firstOrNull ?? got.firstOrNull;
          Navigator.of(context).pop();
          if (it?.sku == 'pass') {
            go(context, PassDonePage(it!));
          } else {
            toast(context, '${it?.name ?? 'It'} is yours.');
          }
        }),
      ),
    ],
  );
}

class PaidDeckPage extends ConsumerWidget {
  const PaidDeckPage(this.sku, {super.key});
  final String sku;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final d = ref.watch(paidDeckProvider(sku));
    final v = d.value;
    return Page56(
      sky: Sky.sunset,
      head: Bar(v?.item.name.toUpperCase() ?? ''),
      children: [
        if (d.hasError)
          R(
            'The deck did not open',
            icon: FontAwesomeIcons.arrowsRotate,
            sub: 'Tap to try again',
            onTap: () => ref.invalidate(paidDeckProvider(sku)),
          ),
        if (v != null) ...[
          Center(child: Plate('${v.total} TOPICS', gold: true)),
          const Gap(3),
          for (final t in v.cards)
            R(
              t.text,
              icon: deckArt[sku] ?? FontAwesomeIcons.layerGroup,
              onTap: () => go(context, KindPage(topic: t)),
            ),
          if (!v.item.owned) ...[
            const Gap(2),
            Mid('And ${v.total - v.cards.length} more', F.sm, w: 700),
          ],
        ],
      ],
      foot: [
        if (v != null && !v.item.owned)
          Builder(
            builder: (context) => Btn(
              'BUY FOR ${rupees(v.item.price)}',
              () => buySheet(context, v.item),
            ),
          ),
      ],
    );
  }
}

const deckArt = {
  'deck:love': FontAwesomeIcons.solidHeart,
  'deck:work': FontAwesomeIcons.briefcase,
};

/// Four table tops. They change nothing but the wood.
class LooksPage extends ConsumerStatefulWidget {
  const LooksPage({super.key});
  @override
  ConsumerState<LooksPage> createState() => _LooksPageState();
}

class _LooksPageState extends ConsumerState<LooksPage> {
  late String _at = ref.read(playerProvider).value?.look ?? 'mango';
  @override
  Widget build(BuildContext context) {
    final shop = {
      for (final i in ref.watch(shopProvider).value ?? const <ShopItem>[])
        i.sku: i,
    };
    final item = shop['look:$_at'];
    return Page56(
      sky: Sky.sunset,
      head: const Bar('TABLES'),
      children: [
        for (final row in const [
          ['mango', 'night'],
          ['marble', 'brass'],
        ])
          Builder(
            builder: (context) => Padding(
              padding: EdgeInsets.only(bottom: 2 * context.u),
              child: Row(
                spacing: 2 * context.u,
                children: [
                  for (final k in row)
                    Expanded(
                      child: Pan(
                        color: _at == k ? h400 : c050,
                        selected: _at == k,
                        label: shop['look:$k']?.name ?? 'Mango wood',
                        onTap: () => setState(() => _at = k),
                        pad: const EdgeInsets.symmetric(vertical: 2),
                        child: Builder(
                          builder: (context) => Column(
                            children: [
                              Art(19, 20, (p) => p.table(9.5, 9.5, 8, look: k)),
                              FittedBox(
                                child: Tx.al(
                                  shop['look:$k']?.name ?? 'Mango wood',
                                  F.sm,
                                ),
                              ),
                              Tx(
                                k == 'mango' ||
                                        (shop['look:$k']?.owned ?? false)
                                    ? 'Yours'
                                    : rupees(shop['look:$k']?.price ?? 79),
                                F.cap,
                                color: h800,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        const Mid('Everyone at your table sees it.', F.sm, w: 700),
      ],
      foot: [
        Builder(
          builder: (context) => item == null || item.owned
              ? Btn(
                  'USE ${(item?.name ?? 'Mango wood').toUpperCase()}',
                  () async {
                    await client.shop.use(_at);
                    await ref.read(playerProvider.notifier).refresh();
                    if (context.mounted) shut(context);
                  },
                )
              : Btn(
                  'BUY FOR ${rupees(item.price)}',
                  () => buySheet(context, item),
                ),
        ),
      ],
    );
  }
}

class PassPage extends ConsumerWidget {
  const PassPage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pass = ref
        .watch(shopProvider)
        .value
        ?.where((i) => i.sku == 'pass')
        .firstOrNull;
    return Page56(
      sky: Sky.sunset,
      head: const Bar('HOST PASS'),
      children: [
        Center(
          child: Art(30, 28, (p) {
            p.table(15, 14, 11);
            _crown(p, 15, 16, 5.4);
          }),
        ),
        const Gap(2),
        const Line(
          FontAwesomeIcons.microphone,
          'Clear Hinglish captions, 12 sittings',
        ),
        const Line(FontAwesomeIcons.clock, 'Deep tables, up to 47 minutes'),
        const Line(FontAwesomeIcons.layerGroup, 'Every topic deck'),
        const Line(
          FontAwesomeIcons.tableCellsLarge,
          'Halls of up to four tables',
        ),
        const Gap(2),
        const Mid('Your friends never pay to sit.', F.sm),
        if (pass != null && pass.owned) ...[
          const Gap(2),
          Note(
            '${pass.left ?? 0} clear sittings left. Yours until '
            '${_day(pass.endsAt)}.',
            icon: FontAwesomeIcons.crown,
          ),
        ],
      ],
      foot: [
        if (pass != null && !pass.owned)
          Builder(
            builder: (context) => Btn(
              '${rupees(pass.price)} A MONTH',
              () => buySheet(context, pass),
            ),
          ),
      ],
    );
  }
}

String _day(DateTime? t) {
  if (t == null) return 'you stop it';
  final d = t.toLocal();
  return '${d.day}.${d.month}.${d.year}';
}

void _crown(Pen p, double x, double y, double r) => p.canvas.drawPath(
  Path()
    ..moveTo(x - r, y - r * 0.7)
    ..lineTo(x - r * 0.45, y - r * 0.05)
    ..lineTo(x, y - r)
    ..lineTo(x + r * 0.45, y - r * 0.05)
    ..lineTo(x + r, y - r * 0.7)
    ..lineTo(x + r * 0.8, y + r * 0.6)
    ..lineTo(x - r * 0.8, y + r * 0.6)
    ..close(),
  Paint()..color = h100,
);

class PassDonePage extends StatelessWidget {
  const PassDonePage(this.pass, {super.key});
  final ShopItem pass;
  @override
  Widget build(BuildContext context) => Page56(
    sky: Sky.starry,
    floor: 34,
    back: (p) => p.rays(28, 50, 70),
    children: [
      const Gap(14),
      const Shout('YOU ARE THE HOST', 14),
      const Gap(4),
      Center(
        child: Art(34, 34, (p) {
          p.table(17, 17, 14);
          _crown(p, 17, 19, 7);
        }),
      ),
      const Gap(3),
      Mid('${pass.left ?? 0} clear sittings this month', F.md, slab: true),
      const Gap(1.5),
      Mid('Yours until ${_day(pass.endsAt)}.', F.sm, w: 700),
    ],
    foot: [Btn('START A TABLE', () => go(context, const KindPage()))],
  );
}
