import 'package:flutter_test/flutter_test.dart';
import 'package:waliya/domain/entities/challenge.dart';
import 'package:waliya/domain/entities/fidel_practice_state.dart';
import 'package:waliya/domain/enums/challenge_type.dart';

void main() {
  group('FidelPracticeState computed properties', () {
    late FidelPracticeState state;

    final challenge1 = Challenge(
      id: 'c1',
      type: ChallengeType.soundRecognition,
      itemId: 'test',
      itemType: 'fidel',
      prompt: 'test prompt',
      displayText: 'test',
      choices: [],
      correctChoiceId: 'correct1',
      difficultyLevel: 1,
    );

    final challenge2 = Challenge(
      id: 'c2',
      type: ChallengeType.fidelVariation,
      itemId: 'test',
      itemType: 'fidel',
      prompt: 'test prompt',
      displayText: 'test',
      choices: [],
      correctChoiceId: 'correct2',
      difficultyLevel: 1,
    );

    setUp(() {
      state = FidelPracticeState(
        fidelBase: 'ሀ',
        currentRound: 1,
        totalRounds: 2,
        currentChallengeIndex: 0,
        challenges: [challenge1, challenge2],
        results: [],
        sessionStartTime: DateTime(2025, 1, 1),
      );
    });

    test('isComplete returns false when there are remaining challenges', () {
      expect(state.isComplete, isFalse);

      final nextState = state.copyWith(currentChallengeIndex: 1);
      expect(nextState.isComplete, isFalse);
    });

    test(
      'isComplete returns true when index reaches or exceeds challenges length',
      () {
        final endState = state.copyWith(currentChallengeIndex: 2);
        expect(endState.isComplete, isTrue);

        final overState = state.copyWith(currentChallengeIndex: 3);
        expect(overState.isComplete, isTrue);
      },
    );

    test('currentChallenge returns correct challenge', () {
      expect(state.currentChallenge, challenge1);

      final nextState = state.copyWith(currentChallengeIndex: 1);
      expect(nextState.currentChallenge, challenge2);
    });

    test('currentChallenge returns null when complete', () {
      final endState = state.copyWith(currentChallengeIndex: 2);
      expect(endState.currentChallenge, isNull);
    });

    test('remainingCount returns correct count', () {
      expect(state.remainingCount, 2);

      final nextState = state.copyWith(currentChallengeIndex: 1);
      expect(nextState.remainingCount, 1);

      final endState = state.copyWith(currentChallengeIndex: 2);
      expect(endState.remainingCount, 0);
    });

    test('correctCount and accuracy calculate properly', () {
      final results = [
        FidelPracticeResult(
          challengeId: 'c1',
          fidelCharacter: 'ሀ',
          sound: 'ha',
          correct: true,
          responseTime: const Duration(seconds: 1),
          timestamp: DateTime.now(),
        ),
        FidelPracticeResult(
          challengeId: 'c2',
          fidelCharacter: 'ሁ',
          sound: 'hu',
          correct: false,
          responseTime: const Duration(seconds: 1),
          timestamp: DateTime.now(),
        ),
      ];

      final stateWithResults = state.copyWith(results: results);

      expect(stateWithResults.correctCount, 1);
      expect(stateWithResults.accuracy, 0.5); // 1/2 correct
    });

    test('accuracy is 0.0 when there are no results', () {
      expect(state.accuracy, 0.0);
    });
  });
}
