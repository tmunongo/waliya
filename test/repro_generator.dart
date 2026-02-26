import 'dart:math';

void main() {
  final random = Random();
  final variations = List.generate(7, (i) => 'Var$i');

  print('Original variations: $variations');

  // Simulation of generateFidelChallenges logic
  final shuffledVariations = List.from(variations)..shuffle(random);
  print('Shuffled variations: $shuffledVariations');

  final challenges = <String>[];
  final count = 14;

  for (int i = 0; i < count && i < shuffledVariations.length * 2; i++) {
    final variation = shuffledVariations[i % shuffledVariations.length];

    // Simulate challenge creation
    if (i % 2 == 0) {
      challenges.add('TypeA($variation)');
    } else {
      challenges.add('TypeB($variation)');
    }
  }

  challenges.shuffle(random);

  print('Generated ${challenges.length} challenges:');
  challenges.forEach(print);

  // Verify distribution
  final counts = <String, int>{};
  for (var c in challenges) {
    counts[c] = (counts[c] ?? 0) + 1;
  }

  print('\nDistribution:');
  counts.forEach((k, v) => print('$k: $v'));

  // Check strict alternation per variation
  // Logic check:
  // i=0: index 0 (Var X) -> Type A
  // i=7: index 0 (Var X) -> Type B (since 7%2 != 0)
  // This looks correct if shuffledVariations has odd length.

  if (shuffledVariations.length % 2 != 0) {
    print('\nOdd length list logic holds.');
  } else {
    print('\nWARN: Even length list logic might fail?');
    // If length is 6:
    // i=0: index 0 -> Type A
    // i=6: index 0 -> Type A (since 6%2 == 0)
    // So index 0 gets Type A twice!
  }
}
