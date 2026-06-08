import 'dart:math';

import '../../data/models/fidel_set.dart';
import '../entities/challenge.dart';
import '../enums/challenge_type.dart';

class FidelChallengeGenerator {
  final Random _random = Random();

  // Generate challenges for a single fidel family
  List<Challenge> generateFidelChallenges({
    required FidelSet fidelSet,
    required int count,
  }) {
    final challenges = <Challenge>[];

    // Randomize the order of variations
    final shuffledVariations = List.from(fidelSet.variations)..shuffle(_random);

    // Create different types of challenges
    for (int i = 0; i < count && i < shuffledVariations.length * 2; i++) {
      final variation = shuffledVariations[i % shuffledVariations.length];

      // Alternate between challenge types
      if (i % 2 == 0) {
        challenges.add(_createSoundToCharacterChallenge(fidelSet, variation));
      } else {
        challenges.add(_createCharacterToSoundChallenge(fidelSet, variation));
      }
    }

    challenges.shuffle(_random);

    // DEBUG: Print first challenge to verify randomness
    if (challenges.isNotEmpty) {
      print(
        'DEBUG: Generated ${challenges.length} challenges. First: ${challenges.first.displayText} (${challenges.first.type})',
      );
    }

    return challenges;
  }

  // "Which character makes the 'qa' sound?"
  Challenge _createSoundToCharacterChallenge(
    FidelSet fidelSet,
    FidelVariation target,
  ) {
    // Get 2 wrong answers from same family
    final distractors =
        fidelSet.variations.where((v) => v.sound != target.sound).toList()
          ..shuffle(_random);

    final choices = [
      Choice(id: 'correct', text: target.fidel, correct: true),
      ...distractors
          .take(2)
          .map((d) => Choice(id: d.sound, text: d.fidel, correct: false)),
    ]..shuffle(_random);

    return Challenge(
      id: 'fidel_${_generateId()}',
      type: ChallengeType.soundRecognition,
      itemId: '${fidelSet.base}_${target.sound}',
      itemType: 'fidel',
      prompt: 'Which character makes this sound?',
      displayText: target.sound,
      choices: choices,
      correctChoiceId: 'correct',
      difficultyLevel: 1,
    );
  }

  // "What sound does ቂ make?"
  Challenge _createCharacterToSoundChallenge(
    FidelSet fidelSet,
    FidelVariation target,
  ) {
    // Get 2 wrong answers from same family
    final distractors =
        fidelSet.variations.where((v) => v.sound != target.sound).toList()
          ..shuffle(_random);

    final choices = [
      Choice(id: 'correct', text: target.sound, correct: true),
      ...distractors
          .take(2)
          .map((d) => Choice(id: d.fidel, text: d.sound, correct: false)),
    ]..shuffle(_random);

    return Challenge(
      id: 'fidel_${_generateId()}',
      type: ChallengeType.fidelVariation,
      itemId: '${fidelSet.base}_${target.sound}',
      itemType: 'fidel',
      prompt: 'What sound does this character make?',
      displayText: target.fidel,
      choices: choices,
      correctChoiceId: 'correct',
      difficultyLevel: 1,
    );
  }

  int _idCounter = 0;
  String _generateId() =>
      '${DateTime.now().millisecondsSinceEpoch}_${_idCounter++}';
}
