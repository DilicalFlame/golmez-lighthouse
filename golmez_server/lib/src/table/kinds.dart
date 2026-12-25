import 'dart:math';

import '../generated/protocol.dart';

/// Two sides for a Sprint Debate. "Love marriage or arranged?" gives both;
/// anything else is argued for and against.
(String, String) sidesOf(String topic) {
  final t = topic.replaceAll(RegExp(r'[?.!\s]+$'), '');
  final parts = t.split(RegExp(r'\s+or\s+', caseSensitive: false));
  if (parts.length != 2) return ('For', 'Against');
  String big(String s) {
    final x = s.replaceAll(RegExp(r'^[,\s]+|[,\s]+$'), '');
    return x.isEmpty ? x : x[0].toUpperCase() + x.substring(1);
  }

  final a = big(parts[0]), b = big(parts[1]);
  return a.isEmpty || b.isEmpty || a.length > 34 || b.length > 34
      ? ('For', 'Against')
      : (a, b);
}

const opening = 30, reply = 20;

final debates = [
  for (final (size, text) in const [
    (TopicSize.silly, 'Love marriage or arranged?'),
    (TopicSize.silly, 'Chai or coffee?'),
    (TopicSize.silly, 'Window seat or aisle seat?'),
    (TopicSize.silly, 'Cats or dogs?'),
    (TopicSize.silly, 'Aam in slices or whole?'),
    (TopicSize.home, 'Joint family or own flat?'),
    (TopicSize.home, 'Save for later or enjoy it now?'),
    (TopicSize.home, 'Call first or just turn up?'),
    (TopicSize.campus, 'Morning exams or evening exams?'),
    (TopicSize.campus, 'Study alone or in a group?'),
    (TopicSize.campus, 'Attendance or freedom?'),
    (TopicSize.world, 'Office or work from home?'),
  ])
    TopicCard(
      text: text,
      size: size,
      affected: ['Us'],
      done: 'The table knows which side argued better.',
    ),
];

const _moreHats = [
  'The neighbour',
  'Whoever pays for it',
  'Whoever cleans up after',
  'Somebody who is ten years old',
  'A grandmother',
  'Somebody who was not invited',
  'A person who arrives late',
  'The one who said no last time',
];

/// Wishes fit anybody, because topics are often written by the table itself.
const _wishes = [
  'You want to be asked before anything is decided. Give way the moment somebody asks you.',
  'You are tired. You will say yes to the plan that gives you the least to do.',
  'You were blamed the last time. You want somebody to say that it was not your fault.',
  'You secretly like things as they are. A small change is fine. A big one scares you.',
  'You care about money and will not admit it. Ask what it costs until somebody answers.',
  'You want everybody to stay friends, even if the plan becomes a little worse.',
  'You had the best idea a year ago and nobody listened. You want credit for one idea.',
  'You will share anything with a person who respects you, and nothing with one who does not.',
  'You know something that could go wrong. Say it only if somebody asks for problems.',
  'You want it finished today. Slow plans make you cross.',
];

/// One hat for each person, from the people in the story first.
List<Hat> hatsFor(TopicCard topic, int n, Random random) {
  final story = [
    for (final a in topic.affected)
      if (!RegExp(
        r'^(us|me|we|you|everyone|everybody)\b',
        caseSensitive: false,
      ).hasMatch(a.trim()))
        a.trim(),
  ]..shuffle(random);
  final more = [..._moreHats]..shuffle(random);
  final wishes = [..._wishes]..shuffle(random);
  final who = [...story, ...more].take(n).toList()..shuffle(random);
  return [
    for (final (i, w) in who.indexed) Hat(who: w, wish: wishes[i]),
  ];
}

/// For a Fixer Table when nobody has a broken plan of their own.
({Fix fix, TopicCard topic}) brokenPlan() => (
  fix: Fix(
    title: 'No phones, ever',
    shape: PlanShape.steps,
    score: 31,
    why: 'What does the child do when the phone is gone?',
    pieces: [
      PlanPiece(id: 1, kind: PieceKind.title, text: 'No phones, ever'),
      for (final (i, t) in const [
        "Take the kid's phone away",
        'Tell him phones are bad',
        'Give it back if he cries',
        'Repeat tomorrow',
      ].indexed)
        PlanPiece(id: i + 2, kind: PieceKind.line, text: t, y: i * 20.0),
    ],
  ),
  topic: TopicCard(
    text: 'How do we get one hour without phones at home?',
    size: TopicSize.home,
    affected: ['The child', 'The parents', 'The grandparents'],
    done: 'One hour together, and nobody cries.',
  ),
);
