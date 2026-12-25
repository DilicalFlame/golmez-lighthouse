import '../generated/protocol.dart';

/// Seconds for each phase of a Round Table.
class Recipe {
  const Recipe({
    required this.topic,
    required this.think,
    required this.talk,
    required this.turn,
    required this.pick,
    required this.make,
    required this.seal,
    this.pour = 8,
    this.shape = 15,
  });

  final int topic, think, talk, turn, pour, pick, shape, make, seal;

  static Recipe of(Pace pace) => switch (pace) {
    // The spec gives no turn or pour length for the demo pace. 12 and 5 fit
    // three rated turns into its 60 seconds.
    Pace.demo => const Recipe(
      topic: 10,
      think: 0,
      talk: 60,
      turn: 12,
      pour: 5,
      pick: 15,
      shape: 10,
      make: 40,
      seal: 10,
    ),
    Pace.quick => const Recipe(
      topic: 15,
      think: 20,
      talk: 120,
      turn: 20,
      pick: 25,
      make: 90,
      seal: 20,
    ),
    Pace.full => const Recipe(
      topic: 30,
      think: 60,
      talk: 480,
      turn: 45,
      pick: 60,
      make: 300,
      seal: 30,
    ),
    Pace.deep => const Recipe(
      topic: 60,
      think: 120,
      talk: 1500,
      turn: 90,
      pick: 120,
      make: 900,
      seal: 45,
    ),
  };
}
