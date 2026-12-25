import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:golmez_client/golmez_client.dart';
import 'package:share_plus/share_plus.dart';

import '../client.dart';
import '../kit/kit.dart';
import '../table/link.dart';
import 'arrive.dart';
import 'circle.dart';
import 'hall.dart';
import 'new_table.dart';

final shopProvider = FutureProvider<List<ShopItem>>(
  (ref) => client.shop.list(),
);

/// Whether buying is only practice here and moves no money.
final practiceProvider = FutureProvider<bool>((ref) => client.shop.practice());
final receiptsProvider = FutureProvider.autoDispose<List<Receipt>>(
  (ref) => client.shop.receipts(),
);

String rupees(int n) {
  final s = '$n';
  return '₹${s.length < 4 ? s : '${s.substring(0, s.length - 3)},${s.substring(s.length - 3)}'}';
}

String _id(String sku) => sku.split(':').last;
String nameOf(String sku) => switch (sku.split(':').first) {
  'place' => placeOf(_id(sku)).name,
  'chair' => chairs[_id(sku)]?.$1 ?? '',
  'cup' => cups[_id(sku)]?.$1 ?? '',
  'house' => 'Open house',
  'class' => 'A class or club',
  _ => 'A fest',
};
String _saysOf(String sku) => switch (sku.split(':').first) {
  'place' => placeOf(_id(sku)).says,
  'chair' => chairs[_id(sku)]!.$2,
  _ => cups[_id(sku)]!.$2,
};

/// The thing itself, [size] millimetres high and wide, standing on its edge.
class Thing extends StatelessWidget {
  const Thing(this.sku, this.size, {super.key});
  final String sku;
  final double size;
  @override
  Widget build(BuildContext context) => Art(size, size, (p) {
    p.canvas.scale(size / 10);
    final id = _id(sku);
    switch (sku.split(':').first) {
      case 'place':
        p.postcard(id, 0.7, 1.2, 8.6, 8.3);
      case 'chair':
        p.seat(id, 5, 9.6, 2.5);
      case 'cup':
        p.cup(id, 5, 9.3, 3.1, 4);
      default:
        pics[FontAwesomeIcons.doorOpen]!(p);
    }
  });
}

/// A price on a string.
class PriceTag extends StatelessWidget {
  const PriceTag(this.text, {super.key, this.gold = false, this.size = F.cap});
  final String text;
  final bool gold;
  final double size;
  @override
  Widget build(BuildContext context) {
    final u = context.u, c = context.c;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(width: 0.4 * u, height: 1.4 * u, color: c.n900),
        Transform.rotate(
          angle: gold ? 0 : -0.06,
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: 1.1 * u,
              vertical: 0.5 * u,
            ),
            decoration: BoxDecoration(
              color: gold ? h400 : c050,
              borderRadius: BorderRadius.circular(0.8 * u),
              border: Border.all(color: c.n900, width: 0.35 * u),
            ),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Tx.al(text, size, color: c.n800),
            ),
          ),
        ),
      ],
    );
  }
}

/// The third tab: my own place. Whatever stands on the shelf is tried by
/// touching it, on the real table, with friends saying what they think.
class PlaceTab extends ConsumerStatefulWidget {
  const PlaceTab(this.nav, {super.key, this.shelf = 'place', this.tried});
  final Widget nav;

  /// Where it opens, for the tests.
  final String shelf;
  final String? tried;
  @override
  ConsumerState<PlaceTab> createState() => _PlaceTabState();
}

class _PlaceTabState extends ConsumerState<PlaceTab> {
  late String _kind = widget.shelf;
  late final Map<String, String> _tries = {_kind: ?widget.tried};

  static const _all = {'place': places, 'chair': chairs, 'cup': cups};

  @override
  Widget build(BuildContext context) {
    final me = ref.watch(playerProvider).value!;
    final shop = ref.watch(shopProvider);
    final items = {
      for (final i in shop.value ?? const <ShopItem>[]) i.sku: i,
    };
    final used = {'place': me.look, 'chair': me.chair, 'cup': me.cup};
    String at(String kind) => _tries[kind] ?? used[kind]!;
    bool owned(String sku) {
      final id = _id(sku);
      return id == _all[sku.split(':').first]!.keys.first ||
          (items[sku]?.owned ?? false);
    }

    final sku = '$_kind:${at(_kind)}';
    final mine = owned(sku), item = items[sku];
    tableLook = at('place');
    tableCup = at('cup');
    final friends = [
      for (final p
          in ref.watch(circlesProvider).value?.firstOrNull?.people ??
              const <CircleSeat>[])
        if (p.nickname != me.nickname) (nickname: p.nickname, person: p.person),
      for (final (i, n) in const [(3, 'Kabir'), (5, 'Zoya'), (4, 'Gurpreet')])
        (nickname: n, person: i),
    ].take(3).toList();
    final shelf = [
      for (final id in _all[_kind]!.keys)
        if (!me.hideShop || owned('$_kind:$id')) id,
    ];
    void pick(String id) => setState(() => _tries[_kind] = id);
    return Page56(
      sky: skyNow(),
      floor: 25,
      scroll: false,
      nav: widget.nav,
      world: Terrace(
        cy: 41,
        // Mine is half hidden behind me, so it stands here too.
        free: at('chair'),
        seats: [
          Sitter(me.person, me.nickname, chair: at('chair')),
          for (final (i, p) in friends.indexed) ...[
            Sitter(
              p.person,
              p.nickname,
              // One at a time, and always about the thing just touched.
              invite: i == 0 ? _saysOf(sku) : null,
              says: [_saysOf(sku)],
            ),
            if (i == 0) null,
          ],
        ],
      ),
      head: Bar(
        nameOf(sku),
        left: Builder(
          builder: (context) => RoundBtn(
            FontAwesomeIcons.scroll,
            'Your bill',
            () => go(context, const BillPage()),
          ),
        ),
        right: Builder(
          builder: (context) => RoundBtn(
            FontAwesomeIcons.gift,
            'I have a present',
            () => go(context, const RedeemPage()),
          ),
        ),
      ),
      foot: [
        Seg(
          const {'place': 'Place', 'chair': 'Chair', 'cup': 'Cup'},
          _kind,
          (k) => setState(() => _kind = k),
        ),
        Builder(
          builder: (context) => _Shelf([
            for (final id in shelf)
              (
                sku: '$_kind:$id',
                tag: used[_kind] == id
                    ? 'In use'
                    : owned('$_kind:$id')
                    ? 'Yours'
                    : items['$_kind:$id'] == null
                    ? ' '
                    : rupees(items['$_kind:$id']!.price),
                on: at(_kind) == id,
                onTap: () => pick(id),
              ),
          ]),
        ),
        Builder(
          builder: (context) => Row(
            spacing: 2 * context.u,
            children: [
              Expanded(
                child: shop.hasError && !mine
                    ? Btn(
                        'TRY AGAIN',
                        () => ref.invalidate(shopProvider),
                        h: 10,
                      )
                    : used[_kind] == at(_kind)
                    ? Btn(
                        'START A TABLE HERE',
                        () => go(context, const KindPage()),
                        h: 10,
                      )
                    : mine
                    ? Btn('USE IT', () => _use(ref, sku), h: 10)
                    : Btn(
                        '${const {'place': 'PUT IT UP', 'chair': 'SIT IN IT', 'cup': 'POUR IN IT'}[_kind]}'
                        '${item == null ? '' : '  ${rupees(item.price)}'}',
                        item == null
                            ? null
                            : () async {
                                if (await buySheet(context, ref, item)) {
                                  await _use(ref, sku);
                                }
                              },
                        h: 10,
                      ),
              ),
              if (item != null && !me.hideShop)
                SizedBox(
                  width: 11 * context.u,
                  child: Btn.bone(
                    '',
                    () => go(context, GiftPage(item)),
                    h: 10,
                    icon: FontAwesomeIcons.gift,
                    label: 'Give the ${nameOf(sku)} to a friend',
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

Future<void> _use(WidgetRef ref, String sku) =>
    ref.read(playerProvider.notifier).change(client.shop.use(sku));

typedef _OnShelf = ({
  String sku,
  String tag,
  bool on,
  VoidCallback onTap,
});

/// A wooden shelf with the things standing on it and their prices under it.
class _Shelf extends StatelessWidget {
  const _Shelf(this.items);
  final List<_OnShelf> items;
  @override
  Widget build(BuildContext context) {
    final u = context.u, c = context.c;
    const high = 9.6;
    return Stack(
      children: [
        Positioned(
          left: 0,
          right: 0,
          top: high * u,
          child: Container(
            height: 1.7 * u,
            decoration: BoxDecoration(
              color: h600,
              borderRadius: BorderRadius.circular(0.5 * u),
              border: Border.all(color: c.n900, width: 0.4 * u),
            ),
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final i in items)
              Expanded(
                child: Tap(
                  onTap: i.onTap,
                  selected: i.on,
                  label: '${nameOf(i.sku)}, ${i.tag}',
                  builder: (context, down) => Column(
                    children: [
                      SizedBox(
                        height: (high + 0.2) * u,
                        child: Stack(
                          alignment: Alignment.bottomCenter,
                          clipBehavior: Clip.none,
                          children: [
                            if (i.on)
                              Positioned(
                                bottom: -0.4 * u,
                                child: Art(
                                  8,
                                  10,
                                  (p) => p
                                    ..circle(4, 5.4, 4.6, h400, 0.35)
                                    ..circle(4, 5.4, 3.4, h100, 0.45),
                                ),
                              ),
                            AnimatedSlide(
                              duration: Duration(
                                milliseconds: context.calm ? 0 : 160,
                              ),
                              offset: Offset(0, down ? -0.14 : 0),
                              child: Thing(i.sku, i.on ? 8.8 : 7.6),
                            ),
                          ],
                        ),
                      ),
                      Gap(1.2),
                      PriceTag(i.tag, gold: i.on),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

/// True when it was bought. A real shop is not connected yet, and nothing
/// here pretends that it is.
Future<bool> buySheet(
  BuildContext context,
  WidgetRef ref,
  ShopItem i, {
  Future<void> Function()? instead,
}) async {
  final practice = await ref.read(practiceProvider.future);
  if (!context.mounted) return false;
  return await sheet<bool>(
        context,
        (context) => [
          Center(child: Thing(i.sku, 20)),
          Center(child: PriceTag(rupees(i.price), gold: true, size: F.ti)),
          const Gap(2),
          Mid(i.name, F.ti, slab: true),
          const Gap(1),
          Mid(
            practice
                ? 'This is a practice shop. No money moves.'
                : 'Buying opens when Golmez is in Google Play. Nothing has '
                      'been charged.',
            F.bd,
            w: 700,
          ),
          const Gap(3),
          if (practice)
            Btn('TAKE IT', () async {
              final nav = Navigator.of(context);
              await (instead?.call() ?? client.shop.buy(i.sku));
              ref
                ..invalidate(shopProvider)
                ..invalidate(receiptsProvider);
              nav.pop(true);
            })
          else
            Btn('I HAVE A CODE', () {
              shut(context);
              go(context, const RedeemPage());
            }),
          Btn.bone('Not now', () => shut(context)),
        ],
      ) ??
      false;
}

// --------------------------------------------------------------- presents

/// The box a present comes in. The thing looks out when it is [open].
class _Box extends StatelessWidget {
  const _Box({this.sku, this.open = false});
  final String? sku;
  final bool open;
  @override
  Widget build(BuildContext context) => SizedBox(
    height: 35 * context.u,
    child: Stack(
      alignment: Alignment.topCenter,
      children: [
        Art(47, 35, (p) {
          p
            ..rays(23.5, 17, 24, h200)
            ..oval(23.5, 33.6, 15, 1.2, p.c.n900, 0.3);
          if (open) {
            // The lid leans against the box.
            p.canvas
              ..save()
              ..translate(36.5, 33)
              ..rotate(-1.25);
            p
              ..box(0, -2, 17, 4.4, p.c.n900, r: 1)
              ..box(0.6, -1.4, 15.8, 3.2, h400, r: 0.6)
              ..canvas.restore();
          }
        }),
        if (sku case final s?)
          Positioned(
            top: open ? 0 : 1 * context.u,
            child: PopIn(child: Thing(s, 21)),
          ),
        Art(47, 35, (p) {
          p
            ..box(11, 19.4, 25, 14.4, p.c.n900, r: 1.4)
            ..box(11.7, 20, 23.6, 13.1, p.c.j400, r: 1)
            ..box(21.6, 20, 3.8, 13.1, h400);
          if (!open) {
            p
              ..box(9.6, 17, 27.8, 5, p.c.n900, r: 1.2)
              ..box(10.3, 17.7, 26.4, 3.6, p.c.j200, r: 0.7)
              ..box(21.6, 17.7, 3.8, 3.6, h400);
          }
          for (final side in [-1.0, 1.0]) {
            final x = 23.5, y = open ? 26.0 : 17.4;
            p
              ..oval(x + side * 3, y - 1.3, 3.1, 2, p.c.n900)
              ..oval(x + side * 3, y - 1.3, 2.4, 1.3, h400)
              ..oval(x + side * 3, y - 1.3, 1.1, 0.6, h600);
          }
          p
            ..circle(23.5, open ? 25.2 : 16.6, 1.6, p.c.n900)
            ..circle(23.5, open ? 25.2 : 16.6, 1, h200);
        }),
      ],
    ),
  );
}

/// One thing, wrapped for somebody, with a line on it.
class GiftPage extends ConsumerStatefulWidget {
  const GiftPage(this.item, {super.key, this.wrapped});
  final ShopItem item;
  final GiftCode? wrapped;
  @override
  ConsumerState<GiftPage> createState() => _GiftPageState();
}

class _GiftPageState extends ConsumerState<GiftPage> {
  final _note = TextEditingController();
  late GiftCode? _done = widget.wrapped;
  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  String get _words =>
      'A present for you in Golmez: ${nameOf(widget.item.sku)}. '
      'Open it with ${_done!.code} at ${joinLink('').replaceAll('/t/', '')}';

  @override
  Widget build(BuildContext context) => Page56(
    sky: Sky.sunset,
    head: const Bar('A PRESENT'),
    children: [
      _Box(sku: _done == null ? widget.item.sku : null),
      const Gap(2),
      if (_done case final g?) ...[
        const Mid('Wrapped and ready', F.ti, slab: true),
        const Gap(3),
        Builder(
          builder: (context) => Center(
            child: Tap(
              label: 'Copy the code ${g.code}',
              onTap: () async {
                await Clipboard.setData(ClipboardData(text: _words));
                if (context.mounted) toast(context, 'Copied.');
              },
              builder: (_, _) => PriceTag(g.code, gold: true, size: F.hd),
            ),
          ),
        ),
        const Gap(2),
        const Mid('The first to type this opens it.', F.sm, w: 700),
      ] else ...[
        Mid(nameOf(widget.item.sku), F.ti, slab: true),
        const Gap(3),
        Field(
          _note,
          max: 80,
          lines: 2,
          hint: 'For the longest talker I know',
          label: 'A line on the ribbon',
          counter: true,
        ),
      ],
    ],
    foot: [
      Builder(
        builder: (context) => _done == null
            ? Btn('WRAP IT  ${rupees(widget.item.price)}', () async {
                GiftCode? g;
                await buySheet(
                  context,
                  ref,
                  widget.item,
                  instead: () async =>
                      g = await client.shop.wrap(widget.item.sku, _note.text),
                );
                if (mounted && g != null) setState(() => _done = g);
              })
            : Btn('SEND IT', () async {
                final box = context.findRenderObject()! as RenderBox;
                await SharePlus.instance.share(
                  ShareParams(
                    text: _words,
                    sharePositionOrigin:
                        box.localToGlobal(Offset.zero) & box.size,
                  ),
                );
              }),
      ),
    ],
  );
}

/// The code on a present.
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
    head: const Bar('A PRESENT'),
    children: [
      const _Box(),
      const Gap(2),
      const Mid('What does the tag say?', F.ti, slab: true),
      const Gap(3),
      Field(
        _code,
        max: 10,
        hint: 'K7PMQ2RX4A',
        caps: TextCapitalization.characters,
        label: 'The code on the tag',
      ),
    ],
    foot: [
      ListenableBuilder(
        listenable: _code,
        builder: (context, _) => Btn(
          'OPEN IT',
          _code.text.trim().length < 10
              ? null
              : () async {
                  final got = await client.shop.redeem(_code.text);
                  ref
                    ..invalidate(shopProvider)
                    ..invalidate(receiptsProvider);
                  if (!context.mounted) return;
                  Navigator.of(context).pop();
                  go(context, PresentPage(got));
                },
        ),
      ),
    ],
  );
}

/// It is open.
class PresentPage extends ConsumerWidget {
  const PresentPage(this.got, {super.key});
  final Present got;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sku = got.item.sku, look = sku.contains(':');
    return Page56(
      sky: Sky.starry,
      head: const Bar(''),
      children: [
        _Box(sku: sku, open: true),
        const Gap(2),
        Shout(nameOf(sku), 20),
        const Gap(1),
        if (got.fromName case final from?)
          Mid('From $from', F.bd, w: 700)
        else
          const Mid('With love from Golmez', F.bd, w: 700),
        if (got.note case final note? when note.isNotEmpty) ...[
          const Gap(3),
          Center(child: Chit(note, w: 44, h: 16)),
        ],
      ],
      foot: [
        Builder(
          builder: (context) => look
              ? Btn('USE IT NOW', () async {
                  await _use(ref, sku);
                  if (context.mounted) Navigator.of(context).pop();
                })
              : Btn('OPEN A HALL', () => go(context, const EventsPage())),
        ),
        Quiet('Later', () => Navigator.of(context).pop()),
      ],
    );
  }
}

// ------------------------------------------------------------------- bill

class _Torn extends CustomClipper<Path> {
  const _Torn(this.u);
  final double u;
  @override
  Path getClip(Size s) {
    final n = (s.width / (2.4 * u)).round(), w = s.width / n;
    final p = Path()..lineTo(0, s.height - 1.4 * u);
    for (var i = 0; i < n; i++) {
      p
        ..lineTo((i + 0.5) * w, s.height)
        ..lineTo((i + 1) * w, s.height - 1.4 * u);
    }
    return p
      ..lineTo(s.width, 0)
      ..close();
  }

  @override
  bool shouldReclip(_Torn old) => old.u != u;
}

/// One strip from the till, and the board that hangs over it.
class BillPage extends ConsumerWidget {
  const BillPage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final all = ref.watch(receiptsProvider).value ?? const <Receipt>[];
    final hidden = ref.watch(playerProvider).value?.hideShop ?? false;
    Widget line(String a, String b, {bool big = false}) => Row(
      children: [
        Expanded(child: Tx(a, big ? F.md : F.sm, w: big ? 800 : 700)),
        Tx.al(b, big ? F.md : F.sm),
      ],
    );
    return Page56(
      sky: Sky.sunset,
      head: const Bar('YOUR BILL'),
      children: [
        const RulesBoard(),
        const Gap(4),
        Builder(
          builder: (context) => Padding(
            padding: EdgeInsets.symmetric(horizontal: 5 * context.u),
            child: ClipPath(
              clipper: _Torn(context.u),
              child: ColoredBox(
                color: c050,
                child: Mm(
                  u: context.u,
                  sky: context.sky,
                  onPaper: true,
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(
                      3 * context.u,
                      3 * context.u,
                      3 * context.u,
                      4.4 * context.u,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      spacing: 1.4 * context.u,
                      children: [
                        const Mid('GOLMEZ', F.md, slab: true),
                        line('Every topic', 'Free'),
                        line('Every table', 'Free'),
                        for (final r in all)
                          line(
                            r.name,
                            r.price == null ? 'Present' : rupees(r.price!),
                          ),
                        Container(
                          height: 0.3 * context.u,
                          color: context.c.n900,
                        ),
                        line(
                          'Total',
                          rupees(all.fold(0, (n, r) => n + (r.price ?? 0))),
                          big: true,
                        ),
                        if (ref.watch(practiceProvider).value ?? false)
                          const Mid('Practice. No money moved.', F.cap, w: 700),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
      foot: [
        Builder(
          builder: (context) => Quiet(
            hidden ? 'Show the shop again' : 'Hide everything I do not own',
            () => ref
                .read(playerProvider.notifier)
                .change(client.account.settings(hideShop: !hidden)),
          ),
        ),
      ],
    );
  }
}

/// The rules on the wall, the way old Irani cafes paint theirs.
class RulesBoard extends StatelessWidget {
  const RulesBoard({super.key});
  static const _rules = [
    'NO SELLING OF SCORES',
    'NO SELLING OF TOPICS',
    'NO EXTRA TIME FOR MONEY',
    'NO ADVERTISEMENTS',
    'NO BRIBING THE OWL',
    'GUESTS NEVER PAY',
  ];
  @override
  Widget build(BuildContext context) {
    final u = context.u;
    return Center(
      child: Transform.rotate(
        angle: -0.015,
        child: Container(
          width: 44 * u,
          padding: EdgeInsets.all(0.9 * u),
          decoration: BoxDecoration(
            color: h600,
            borderRadius: BorderRadius.circular(1.6 * u),
            border: Border.all(color: context.c.n900, width: 0.5 * u),
          ),
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 2.2 * u, horizontal: 2 * u),
            decoration: BoxDecoration(
              color: const Color(0xFF1F4A3C),
              borderRadius: BorderRadius.circular(0.8 * u),
            ),
            child: Column(
              spacing: 1.1 * u,
              children: [
                for (final (i, r) in _rules.indexed)
                  FittedBox(
                    child: Tx.al(r, F.md, color: i.isEven ? c050 : h400),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ------------------------------------------------------- a bigger evening

const _nights = {
  'house': (
    32,
    4,
    'Open house',
    'Until six in the morning.',
  ),
  'class': (40, 5, 'A class or club', 'One hall, on any day.'),
  'fest': (120, 15, 'A fest', 'One hall, on any day.'),
};

/// More than eight people want to sit. Pops true when they may.
class CrowdPage extends ConsumerStatefulWidget {
  const CrowdPage(this.people, {super.key});
  final int people;
  @override
  ConsumerState<CrowdPage> createState() => _CrowdPageState();
}

class _CrowdPageState extends ConsumerState<CrowdPage> {
  late final _fits = [
    for (final e in _nights.entries)
      if (e.value.$1 >= widget.people) e.key,
  ];
  late String _at = _fits.first;
  @override
  Widget build(BuildContext context) {
    final item = (ref.watch(shopProvider).value ?? const <ShopItem>[])
        .where((i) => i.sku == _at)
        .firstOrNull;
    final (people, tables, name, what) = _nights[_at]!;
    final cols = tables > 5 ? 5 : 2, r = tables > 5 ? 3.6 : 6.0;
    final rows = (tables / cols).ceil();
    return Page56(
      sky: Sky.starry,
      head: const Bar('A BIGGER EVENING'),
      children: [
        Mid('${widget.people} friends are here', F.ti, slab: true),
        const Gap(2),
        PopIn(
          key: ValueKey(_at),
          child: Poke(
            Art(47, 40, (p) {
              for (var n = 0; n < tables; n++) {
                final row = n ~/ cols, col = n % cols;
                final inRow = row == rows - 1 ? tables - row * cols : cols;
                final x = 23.5 + (col - (inRow - 1) / 2) * r * 2.6;
                final y = 21.5 + (row - (rows - 1) / 2) * r * 2.3;
                p.circle(x, y, r * 1.35, h200, 0.28);
                for (var i = 0; i < 8; i++) {
                  final o = Pen.chair(x, y, r * 0.9, i, 8);
                  // Lit seats are taken.
                  final here = n * 8 + i < widget.people;
                  p
                    ..circle(o.dx, o.dy, r * 0.27, p.c.n900)
                    ..circle(o.dx, o.dy, r * 0.2, here ? h400 : p.c.j600);
                }
                p.table(x, y, r * 0.62);
              }
            }),
            label: '$tables tables for $people people',
          ),
        ),
        const Gap(1),
        if (_fits.length > 1)
          Seg(
            {for (final f in _fits) f: '${_nights[f]!.$1} people'},
            _at,
            (k) => setState(() => _at = k),
          ),
        const Gap(2.5),
        Mid(name, F.hd, slab: true),
        const Gap(1),
        Mid(what, F.bd, w: 700),
      ],
      foot: [
        Builder(
          builder: (context) => Btn(
            'OPEN THE HOUSE${item == null ? '' : '  ${rupees(item.price)}'}',
            item == null
                ? null
                : () async {
                    final nav = Navigator.of(context);
                    if (await buySheet(context, ref, item)) nav.pop(true);
                  },
          ),
        ),
        const Mid('Only you pay. Eight people are always free.', F.sm, w: 700),
      ],
    );
  }
}
