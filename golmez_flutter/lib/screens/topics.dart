import 'package:golmez_client/golmez_client.dart';

import '../client.dart';
import '../kit/kit.dart';
import 'arrive.dart';

const sizeNames = {
  TopicSize.silly: 'Silly',
  TopicSize.home: 'Home',
  TopicSize.campus: 'Campus',
  TopicSize.world: 'World',
};
const sizeArt = {
  TopicSize.silly: (FontAwesomeIcons.paw, 'Monkeys and pizza'),
  TopicSize.home: (FontAwesomeIcons.house, 'Phones and parents'),
  TopicSize.campus: (FontAwesomeIcons.buildingColumns, 'Marks and hostels'),
  TopicSize.world: (FontAwesomeIcons.earthAsia, 'War and water'),
};

class TopicsPage extends StatelessWidget {
  const TopicsPage(this.sittingId, {super.key});
  final int sittingId;
  @override
  Widget build(BuildContext context) => Page56(
    sky: Sky.dawn,
    head: const Bar('TOPICS'),
    children: [
      for (final row in const [
        [TopicSize.silly, TopicSize.home],
        [TopicSize.campus, TopicSize.world],
      ])
        Builder(
          builder: (context) => Padding(
            padding: EdgeInsets.only(bottom: 1.8 * context.u),
            child: Row(
              spacing: 2 * context.u,
              children: [
                for (final s in row)
                  Expanded(
                    child: Pan(
                      color: s == TopicSize.silly ? h400 : c050,
                      label: '${sizeNames[s]}: ${sizeArt[s]!.$2}',
                      onTap: () => go(context, SpinPage(sittingId, s)),
                      pad: const EdgeInsets.fromLTRB(1, 3.4, 1, 2.2),
                      child: Builder(
                        builder: (context) => Column(
                          spacing: 1.6 * context.u,
                          children: [
                            Ic(sizeArt[s]!.$1, 17, color: context.c.j600),
                            Tx.al(sizeNames[s]!, F.md),
                            Tx(
                              sizeArt[s]!.$2,
                              F.cap,
                              w: 700,
                              color: h800,
                              align: TextAlign.center,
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
      R(
        'Write our own',
        icon: FontAwesomeIcons.pen,
        sub: 'Anything on your mind',
        rightWidget: chevron,
        onTap: () => go(context, WritePage(sittingId)),
      ),
      R(
        'Ask for one',
        icon: FontAwesomeIcons.wandMagicSparkles,
        sub: 'Three topics from one word',
        rightWidget: chevron,
        onTap: () => go(context, WordPage(sittingId)),
      ),
    ],
    foot: [
      Btn(
        'SPIN FOR US',
        () => go(context, SpinPage(sittingId, TopicSize.silly)),
      ),
    ],
  );
}

class SpinPage extends StatefulWidget {
  const SpinPage(this.sittingId, this.size, {super.key});
  final int sittingId;
  final TopicSize size;
  @override
  State<SpinPage> createState() => _SpinPageState();
}

class _SpinPageState extends State<SpinPage> {
  TopicCard? _card;

  @override
  void initState() {
    super.initState();
    _spin().ignore();
  }

  Future<void> _spin() async {
    final c = await client.topic.spin(widget.size);
    if (mounted) setState(() => _card = c);
  }

  @override
  Widget build(BuildContext context) => Page56(
    sky: Sky.dawn,
    floor: 34,
    head: const Bar('SPIN'),
    children: [
      const Gap(8),
      Builder(
        builder: (context) => Padding(
          padding: EdgeInsets.symmetric(horizontal: 2.5 * context.u),
          child: PopIn(
            key: ValueKey(_card?.text),
            child: Pan(
              pad: const EdgeInsets.fromLTRB(3, 3, 3, 4),
              child: Column(
                children: [
                  widget.size == TopicSize.silly
                      ? Art(
                          36,
                          18,
                          (p) => p
                            ..monkey(9, 17, 6.6)
                            ..cat(28, 17, 6.6),
                        )
                      : Padding(
                          padding: EdgeInsets.all(3 * context.u),
                          child: Builder(
                            builder: (context) => Ic(
                              sizeArt[widget.size]!.$1,
                              26,
                              color: context.c.j600,
                            ),
                          ),
                        ),
                  const Gap(2),
                  Mid(_card?.text ?? 'Spinning', F.md, slab: true),
                ],
              ),
            ),
          ),
        ),
      ),
      const Gap(4),
      Mid('${sizeNames[widget.size]} deck', F.sm, w: 700),
    ],
    foot: [
      Builder(
        builder: (context) => Btn(
          'TAKE THIS ONE',
          _card == null ? null : () => take(context, widget.sittingId, _card!),
        ),
      ),
      Btn.bone('SPIN AGAIN', _spin),
    ],
  );
}

Future<void> take(BuildContext context, int sittingId, TopicCard t) =>
    putTopic(context, sittingId, t.text, t.soThat, t.size);

/// Proposes, then closes every page above the table.
Future<void> putTopic(
  BuildContext context,
  int sittingId,
  String text,
  String? soThat,
  TopicSize size,
) async {
  final nav = Navigator.of(context);
  try {
    await client.topic.propose(sittingId, text, soThat, size);
  } on TableException catch (e) {
    if (e.code != 'words_blocked' && e.code != 'please_call') rethrow;
    if (context.mounted) await go(context, StoppedPage(e, sittingId, size));
    return;
  }
  nav.popUntil(ModalRoute.withName(tableRoute));
}

const tableRoute = 'table';

class WritePage extends StatefulWidget {
  const WritePage(this.sittingId, {super.key});
  final int sittingId;
  @override
  State<WritePage> createState() => _WritePageState();
}

class _WritePageState extends State<WritePage> {
  final _text = TextEditingController(text: 'How do we ');
  final _end = TextEditingController();
  String _start = 'How do we';
  TopicSize _size = TopicSize.home;
  static const _starts = ['How do we', 'Why does', 'What if', 'Should'];

  @override
  void dispose() {
    _text.dispose();
    _end.dispose();
    super.dispose();
  }

  void _pick(String s) => setState(() {
    var rest = _text.text;
    for (final old in _starts) {
      if (rest.startsWith(old)) rest = rest.substring(old.length);
    }
    _start = s;
    _text.text = '$s ${rest.trimLeft()}';
  });

  @override
  Widget build(BuildContext context) => Page56(
    sky: Sky.dawn,
    head: const Bar('OUR TOPIC'),
    children: [
      const Sc('Start with'),
      Chips(
        {for (final s in _starts) s: s.split(' do').first.split(' does').first},
        (s) => s == _start,
        _pick,
      ),
      const Gap(3),
      Field(
        _text,
        max: 160,
        lines: 3,
        hint: 'What is the problem?',
        counter: true,
      ),
      const Sc('So that'),
      Field(
        _end,
        max: 100,
        lines: 2,
        hint: 'What good looks like. May stay empty.',
      ),
      const Sc('Size'),
      Seg(sizeNames, _size, (s) => setState(() => _size = s)),
    ],
    foot: [
      Builder(
        builder: (context) => ListenableBuilder(
          listenable: _text,
          builder: (_, _) => Btn(
            'PUT IT ON THE TABLE',
            _text.text.trim().length < 12
                ? null
                : () => putTopic(
                    context,
                    widget.sittingId,
                    _text.text,
                    _end.text,
                    _size,
                  ),
          ),
        ),
      ),
    ],
  );
}

class WordPage extends StatefulWidget {
  const WordPage(this.sittingId, {super.key});
  final int sittingId;
  @override
  State<WordPage> createState() => _WordPageState();
}

class _WordPageState extends State<WordPage> {
  final _word = TextEditingController();
  List<TopicCard> _cards = [];
  int _at = 0;

  @override
  void dispose() {
    _word.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Page56(
    sky: Sky.dawn,
    head: const Bar('ONE WORD'),
    children: [
      const Sc('Give me one word'),
      Field(_word, max: 30, hint: 'Water', focus: true),
      if (_cards.isNotEmpty) const Sc('Three topics'),
      for (final (i, t) in _cards.indexed)
        Builder(
          builder: (context) => Padding(
            padding: EdgeInsets.only(bottom: 1.2 * context.u),
            child: Pan(
              color: i == _at ? h400 : c050,
              selected: i == _at,
              onTap: () => setState(() => _at = i),
              pad: const EdgeInsets.all(3.2),
              child: Tx(t.text, F.bd),
            ),
          ),
        ),
      if (_cards.isNotEmpty) ...[
        const Gap(1),
        const Mid('Written by AI. You may edit it.', F.cap),
      ],
    ],
    foot: [
      if (_cards.isNotEmpty)
        Builder(
          builder: (context) => Btn(
            'USE THIS ONE',
            () => take(context, widget.sittingId, _cards[_at]),
          ),
        ),
      ListenableBuilder(
        listenable: _word,
        builder: (_, _) {
          Future<void> ask() async {
            final c = await client.topic.suggest(_word.text);
            if (mounted) {
              setState(() {
                _cards = c;
                _at = 0;
              });
            }
          }

          final ok = _word.text.trim().isEmpty ? null : ask;
          return _cards.isEmpty ? Btn('ASK', ok) : Btn.bone('THREE MORE', ok);
        },
      ),
    ],
  );
}

/// Why a topic was refused, and what to try instead.
class StoppedPage extends StatelessWidget {
  const StoppedPage(this.why, this.sittingId, this.size, {super.key});
  final TableException why;
  final int sittingId;
  final TopicSize size;
  @override
  Widget build(BuildContext context) => Page56(
    sky: Sky.gloomy,
    floor: 30,
    head: const Bar(''),
    children: [
      Center(
        child: Poke(
          Art(20, 24, (p) => p.owl(10, 23, 9)),
          says: owlSays,
          label: 'The owl',
        ),
      ),
      Mid(
        why.code == 'please_call' ? 'Please talk to someone' : 'Not this one',
        F.ti,
        slab: true,
      ),
      const Gap(2),
      Mid(why.message, F.bd, w: 700),
      const Gap(3),
      if (why.suggestions?.isNotEmpty ?? false) ...[
        const Sc('Try instead'),
        for (final s in why.suggestions!)
          Builder(
            builder: (context) => R(
              s,
              icon: FontAwesomeIcons.arrowsRotate,
              onTap: () => putTopic(context, sittingId, s, null, size),
            ),
          ),
      ],
    ],
    foot: [Btn.bone('Change my words', () => Navigator.of(context).pop())],
  );
}
