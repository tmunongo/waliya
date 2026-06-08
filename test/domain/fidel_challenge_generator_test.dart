import 'package:flutter_test/flutter_test.dart';
import 'package:waliya/data/models/fidel_set.dart';
import 'package:waliya/domain/enums/challenge_type.dart';
import 'package:waliya/domain/services/fidel_challenge_generator.dart';

void main() {
  group('FidelChallengeGenerator', () {
    late FidelChallengeGenerator generator;
    late FidelSet testFidelSet;

    setUp(() {
      generator = FidelChallengeGenerator();

      testFidelSet = FidelSet(
        base: 'ሀ',
        orderIndex: 1,
        variations: [
          FidelVariation(fidel: 'ሀ', sound: 'ha'),
          FidelVariation(fidel: 'ሁ', sound: 'hu'),
          FidelVariation(fidel: 'ሂ', sound: 'hi'),
          FidelVariation(fidel: 'ሃ', sound: 'ha'),
          FidelVariation(fidel: 'ሄ', sound: 'hé'),
          FidelVariation(fidel: 'ህ', sound: 'h'),
          FidelVariation(fidel: 'ሆ', sound: 'ho'),
        ],
      );
    });

    test('generates requested number of challenges', () {
      final count = 10;
      final challenges = generator.generateFidelChallenges(
        fidelSet: testFidelSet,
        count: count,
      );

      expect(challenges.length, count);
    });

    test('generated challenge IDs are completely unique', () {
      final count = 14;
      final challenges = generator.generateFidelChallenges(
        fidelSet: testFidelSet,
        count: count,
      );

      final ids = challenges.map((c) => c.id).toSet();
      // Since it's a Set, if there were duplicates, the length would be less than count
      expect(ids.length, count);
    });

    test('challenge contains exactly 1 correct choice and 2 distractors', () {
      final challenges = generator.generateFidelChallenges(
        fidelSet: testFidelSet,
        count: 5,
      );

      for (final challenge in challenges) {
        expect(challenge.choices.length, 3);
        final correctChoices = challenge.choices
            .where((c) => c.correct)
            .toList();
        final incorrectChoices = challenge.choices
            .where((c) => !c.correct)
            .toList();

        expect(correctChoices.length, 1);
        expect(incorrectChoices.length, 2);

        // Correct choice ID matches what is indicated
        expect(correctChoices.first.id, challenge.correctChoiceId);
      }
    });

    test('generates mix of ChallengeTypes', () {
      // 14 challenges is enough to see both types
      final challenges = generator.generateFidelChallenges(
        fidelSet: testFidelSet,
        count: 14,
      );

      final soundTypes = challenges
          .where((c) => c.type == ChallengeType.soundRecognition)
          .length;
      final variationTypes = challenges
          .where((c) => c.type == ChallengeType.fidelVariation)
          .length;

      // Since it alternates in a loop, should be exactly split
      expect(soundTypes, 7);
      expect(variationTypes, 7);
    });
  });
}
