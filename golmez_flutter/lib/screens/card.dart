import 'dart:convert';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:golmez_client/golmez_client.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:share_plus/share_plus.dart';

import '../client.dart';
import '../kit/kit.dart';
import '../table/link.dart';
import 'arrive.dart';
import 'judge.dart';
import 'make.dart';
import 'new_table.dart';
import 'plans.dart';
import 'table_page.dart';

/// Hands what is drawn under [paper] to the share window, or saves it where
/// there is none.
Future<void> sendPaper(
  BuildContext context,
  GlobalKey paper, {
  required String title,
  bool pdf = false,
}) async {
  // An iPad needs to know where the share window should point.
  final button = context.findRenderObject() as RenderBox?;
  final from = button == null
      ? null
      : button.localToGlobal(Offset.zero) & button.size;
  final box =
      paper.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  final image = await box.toImage(pixelRatio: 1080 / box.size.width);
  final png = await image.toByteData(format: ui.ImageByteFormat.png);
  image.dispose();
  var bytes = png!.buffer.asUint8List();
  if (pdf) {
    // ponytail: the PDF holds the picture, so its words cannot be selected.
    // Real text needs our fonts and drawing done again in it.
    final picture = pw.MemoryImage(bytes);
    final doc = pw.Document(title: title)
      ..addPage(pw.Page(build: (_) => pw.Center(child: pw.Image(picture))));
    bytes = await doc.save();
  }
  var name = title
      .toLowerCase()
      .replaceAll(RegExp('[^a-z0-9]+'), '-')
      .replaceAll(RegExp(r'^-|-$'), '');
  if (name.isEmpty) name = 'our-plan';
  if (name.length > 60) name = name.substring(0, 60);
  final r = await SharePlus.instance.share(
    ShareParams(
      files: [
        XFile.fromData(bytes, mimeType: pdf ? 'application/pdf' : 'image/png'),
      ],
      fileNameOverrides: ['$name.${pdf ? 'pdf' : 'png'}'],
      subject: title,
      sharePositionOrigin: from,
    ),
  );
  if (context.mounted && r.status == ShareResultStatus.unavailable) {
    toast(context, 'Saved. Look in your downloads.');
  }
}

/// The plan on one sheet of paper, to send as a picture or a PDF.
class CardPage extends StatefulWidget {
  const CardPage(
    this.title,
    this.topic,
    this.shape,
    this.pieces,
    this.stars,
    this.score, {
    super.key,
  });
  final String title, topic;
  final PlanShape shape;
  final List<PlanPiece> pieces;
  final int stars;
  final int? score;
  @override
  State<CardPage> createState() => _CardPageState();
}

class _CardPageState extends State<CardPage> {
  final _paper = GlobalKey();

  String get _words => [
    widget.title,
    widget.topic,
    '',
    for (final (i, p) in numbered(widget.pieces).indexed) '${i + 1}. ${p.text}',
    if (widget.score != null) '\nThe owl gave it ${widget.score}.',
    'Made at a Golmez table.',
  ].join('\n');

  @override
  Widget build(BuildContext context) => Page56(
    sky: Sky.starry,
    scroll: false,
    head: Bar(
      'OUR PLAN',
      right: Builder(
        builder: (context) => RoundBtn(
          FontAwesomeIcons.copy,
          'Copy the words',
          () async {
            await Clipboard.setData(ClipboardData(text: _words));
            if (context.mounted) toast(context, 'Copied. Paste it anywhere.');
          },
        ),
      ),
    ),
    children: [
      Expanded(
        child: RepaintBoundary(
          key: _paper,
          child: Pan(
            pad: const EdgeInsets.all(3),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Mid(widget.topic, F.cap, w: 700),
                const Gap(1),
                Expanded(
                  child: PlanSheet(
                    title: widget.title,
                    shape: widget.shape,
                    pieces: widget.pieces,
                    stars: widget.stars,
                    whole: true,
                  ),
                ),
                const Gap(1),
                Mid(
                  widget.score == null
                      ? 'golmez.app'
                      : 'The owl gave it ${widget.score}. golmez.app',
                  F.tiny,
                  w: 700,
                ),
              ],
            ),
          ),
        ),
      ),
    ],
    foot: [
      Builder(
        builder: (context) => Btn(
          'SEND IT',
          () => sendPaper(context, _paper, title: widget.title),
        ),
      ),
      Builder(
        builder: (context) => Btn.bone(
          'SAVE AS PDF',
          () => sendPaper(context, _paper, title: widget.title, pdf: true),
        ),
      ),
    ],
  );
}

/// A text file for the share window, or saved where there is none.
Future<void> sendText(BuildContext context, String text, String name) async {
  final button = context.findRenderObject() as RenderBox?;
  await SharePlus.instance.share(
    ShareParams(
      files: [
        XFile.fromData(utf8.encode(text), mimeType: 'application/json'),
      ],
      fileNameOverrides: [name],
      sharePositionOrigin: button == null
          ? null
          : button.localToGlobal(Offset.zero) & button.size,
    ),
  );
}

String planLink(int id) => joinLink('').replaceAll('/t/', '/p/$id');

/// Public only while every author says yes.
class WhoPage extends ConsumerStatefulWidget {
  const WhoPage(this.p, {super.key});
  final Plan p;
  @override
  ConsumerState<WhoPage> createState() => _WhoPageState();
}

class _WhoPageState extends ConsumerState<WhoPage> {
  late Plan _p = widget.p;
  late bool _yes = _p.consents?.contains(_me) ?? false;
  late bool _hide = _p.hideNames;
  int? get _me => ref.read(playerProvider).value?.id;

  @override
  Widget build(BuildContext context) {
    final n = _p.people.length;
    final said = _p.people
        .where((s) => _p.consents?.contains(s.playerId) ?? false)
        .length;
    return Page56(
      sky: Sky.starry,
      head: const Bar('WHO CAN SEE IT?'),
      children: [
        R(
          'Only our table',
          icon: FontAwesomeIcons.lock,
          on: !_yes,
          onTap: () => setState(() => _yes = false),
        ),
        R(
          'Everyone',
          icon: FontAwesomeIcons.earthAsia,
          sub: 'All $n must agree',
          on: _yes,
          onTap: () => setState(() => _yes = true),
        ),
        if (_yes) ...[
          const Sc('If everyone'),
          Toggle(
            'Hide our names',
            'One person who asks is enough',
            FontAwesomeIcons.userSecret,
            _hide,
            () => setState(() => _hide = !_hide),
          ),
        ],
        const Gap(1),
        Note(
          _p.shown
              ? 'It is public now. Taking back one yes closes it again.'
              : '$said of $n have agreed to go public. What you said at the '
                    'table is never shown.',
        ),
        if (_p.shown)
          Builder(
            builder: (context) => R(
              'Copy the link',
              icon: FontAwesomeIcons.link,
              sub: planLink(_p.id!),
              onTap: () async {
                await Clipboard.setData(ClipboardData(text: planLink(_p.id!)));
                if (context.mounted) toast(context, 'Copied.');
              },
            ),
          ),
      ],
      foot: [
        Builder(
          builder: (context) => Btn('SAVE', () async {
            final p = await client.plan.show(_p.id!, _yes, _hide);
            ref.invalidate(plansProvider);
            if (!mounted) return;
            setState(() => _p = p);
            if (context.mounted) {
              toast(
                context,
                p.shown
                    ? 'Everyone can see it now.'
                    : p.waiting
                    ? 'All agreed. World plans are read by a person first.'
                    : _yes
                    ? 'Your yes is saved. Waiting for the others.'
                    : 'Only your table can see it.',
              );
            }
          }),
        ),
      ],
    );
  }
}

/// A new table around an old plan.
class RemakePage extends StatelessWidget {
  const RemakePage(this.p, {super.key});
  final Plan p;
  @override
  Widget build(BuildContext context) => Page56(
    sky: Sky.dawn,
    floor: 30,
    head: const Bar('REMAKE'),
    children: [
      const Gap(8),
      Center(
        child: Chit(
          '${p.title}\nscored ${p.score}',
          w: 40,
          h: 18,
          color: h200,
          turn: -3,
        ),
      ),
      Center(
        child: Art(46, 40, (d) {
          d
            ..box(22.4, 3, 1.2, 6, h400)
            ..poly(const [
              Offset(20.4, 8.4),
              Offset(25.6, 8.4),
              Offset(23, 12),
            ], h400)
            ..table(23, 27, 10);
        }),
      ),
      const Mid('Your table starts from these steps.', F.sm, w: 700),
    ],
    foot: [
      Btn(
        'START A FIXER TABLE',
        () => go(context, PacePage(kind: TableKind.fixer, planId: p.id)),
      ),
    ],
  );
}

final _publicProvider = FutureProvider.autoDispose.family<Plan, int>((
  ref,
  id,
) async {
  await clientReady;
  return client.public.plan(id);
});

/// `/p/12`: what anybody may see.
class PublicPlanPage extends ConsumerWidget {
  const PublicPlanPage(this.id, {super.key});
  final int id;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final plan = ref.watch(_publicProvider(id));
    void home() => Navigator.of(context).pushReplacementNamed('/');
    if (plan.hasError) {
      return Page56(
        sky: Sky.gloomy,
        floor: 40,
        children: [
          const Gap(38),
          const Mid('No plan here', F.ti, slab: true),
          const Gap(2),
          Mid(wordsFor(plan.error!), F.bd, w: 700),
        ],
        foot: [Btn('GO TO THE TERRACE', home)],
      );
    }
    final p = plan.value;
    return p == null ? const Splash() : PublicPlan(p, home);
  }
}

class PublicPlan extends ConsumerWidget {
  const PublicPlan(this.p, this.home, {super.key});
  final Plan p;
  final VoidCallback home;
  @override
  Widget build(BuildContext context, WidgetRef ref) => Page56(
    sky: Sky.starry,
    head: const Bar('A PLAN'),
    children: [
      TopicPan(p.topic.text),
      const Gap(3),
      SizedBox(
        height: 70 * unitOf(context),
        child: PlanSheet(
          title: p.title,
          shape: p.shape,
          pieces: p.pieces,
          stars: p.stars,
        ),
      ),
      const Gap(2),
      if (p.people.isEmpty)
        const Mid('By a table that kept its names to itself', F.sm, w: 700)
      else
        Builder(
          builder: (context) => Wrap(
            alignment: WrapAlignment.center,
            spacing: context.u,
            children: [
              for (final s in p.people) Face(s.person, 3.4, label: s.nickname),
            ],
          ),
        ),
      if (p.verdict case final x?) ...[
        const Gap(3),
        Mid('The owl gave it ${x.score}', F.md, slab: true),
        const Gap(2),
        Marks(x),
        const Gap(3),
        BestWeakest(x, p.pieces),
      ],
    ],
    foot: [
      Btn('WE CAN DO BETTER', () async {
        final me = await ref.read(playerProvider.future);
        if (!context.mounted) return;
        Widget pace(BuildContext _) =>
            PacePage(kind: TableKind.fixer, planId: p.id);
        await go<void>(
          context,
          me == null ? SeatPage(next: pace) : Builder(builder: pace),
        );
      }),
      Btn.bone('What is Golmez?', home),
    ],
  );
}
