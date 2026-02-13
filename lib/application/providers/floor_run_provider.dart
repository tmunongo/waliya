import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/floor_run_state.dart';
import '../../domain/services/sm2_calculator.dart';
import 'data_providers.dart';
import 'progression_provider.dart';
import 'review_state_provider.dart';

class FloorRunNotifier extends Notifier<FloorRunState?> {
  @override
  FloorRunState? build() {
    return null;
  }

  // Start a new floor
  Future<void> startFloor(int floorNumber) async {
    // Load language data
    final vocab = await ref.read(vocabDataProvider.future);
    final phrases = await ref.read(phrasesDataProvider.future);
    final fidel = await ref.read(fidelDataProvider.future);

    // Get items due for review
    final reviewNotifier = ref.read(reviewStateProvider.notifier);
    final dueItemIds = reviewNotifier.getItemsDueForReview();

    // Configure floor difficulty
    final config = _getFloorConfig(floorNumber);

    // Generate challenges
    final challengeGenerator = ref.read(challengeGeneratorProvider);
    final challenges = challengeGenerator.generateFloorChallenges(
      vocab: vocab,
      phrases: phrases,
      fidel: fidel,
      challengeCount: config.challengeCount,
      maxDifficulty: config.maxDifficulty,
      priorityItemIds: dueItemIds,
    );

    // Initialize review states for new items
    for (final challenge in challenges) {
      reviewNotifier.initializeItem(challenge.itemId);
    }

    // Initialize floor state
    state = FloorRunState(
      floorNumber: floorNumber,
      currentChallengeIndex: 0,
      integrity: config.startingIntegrity,
      maxIntegrity: config.startingIntegrity,
      challenges: challenges,
      results: [],
      floorStartTime: DateTime.now(),
      currentChallengeStartTime: DateTime.now(),
    );
  }

  // Submit a choice for the current challenge
  void submitChoice(String choiceId) {
    if (state == null) return;

    final current = state!;
    final challenge = current.currentChallenge;
    if (challenge == null) return;

    // Evaluate correctness
    final isCorrect = challenge.correctChoiceId == choiceId;

    // Calculate response time
    final responseTime = DateTime.now().difference(
      current.currentChallengeStartTime ?? current.floorStartTime,
    );

    // Calculate SM-2 quality
    final quality = SM2Calculator.calculateQuality(isCorrect, responseTime);

    // Update review state
    ref
        .read(reviewStateProvider.notifier)
        .updateAfterChallenge(challenge.itemId, quality);

    // Create result
    final result = ChallengeResult(
      challengeId: challenge.id,
      itemId: challenge.itemId,
      correct: isCorrect,
      responseTime: responseTime,
      qualityScore: quality,
      timestamp: DateTime.now(),
    );

    // Update integrity
    final newIntegrity = isCorrect ? current.integrity : current.integrity - 1;

    // Update state
    state = current.copyWith(
      currentChallengeIndex: current.currentChallengeIndex + 1,
      integrity: newIntegrity,
      results: [...current.results, result],
      currentChallengeStartTime: DateTime.now(),
    );

    // Check end conditions
    if (state!.hasFailed) {
      _handleFloorFailed();
    } else if (state!.isComplete) {
      _handleFloorCleared();
    }
  }

  // Handle floor cleared
  void _handleFloorCleared() {
    if (state == null) return;

    // Calculate category points earned
    final categoryPoints = <String, int>{};
    for (final result in state!.results) {
      if (result.correct) {
        final challenge = state!.challenges.firstWhere(
          (c) => c.id == result.challengeId,
        );
        final category = challenge.itemType;
        categoryPoints[category] = (categoryPoints[category] ?? 0) + 1;
      }
    }

    // Update progression
    ref
        .read(progressionProvider.notifier)
        .completeFloor(
          floorNumber: state!.floorNumber,
          challengeCount: state!.challenges.length,
          correctCount: state!.correctCount,
          isPerfect: state!.isPerfect,
          categoryPoints: categoryPoints,
        );
  }

  // Handle floor failed
  void _handleFloorFailed() {
    ref.read(progressionProvider.notifier).failFloor();
  }

  // Reset floor (for retry)
  void resetFloor() {
    state = null;
  }

  // Get floor configuration based on floor number
  _FloorConfig _getFloorConfig(int floorNumber) {
    if (floorNumber <= 3) {
      return _FloorConfig(
        challengeCount: 5,
        startingIntegrity: 3,
        maxDifficulty: 1,
      );
    } else if (floorNumber <= 7) {
      return _FloorConfig(
        challengeCount: 7,
        startingIntegrity: 3,
        maxDifficulty: 2,
      );
    } else if (floorNumber <= 12) {
      return _FloorConfig(
        challengeCount: 8,
        startingIntegrity: 2,
        maxDifficulty: 2,
      );
    } else {
      return _FloorConfig(
        challengeCount: 10,
        startingIntegrity: 2,
        maxDifficulty: 3,
      );
    }
  }
}

class _FloorConfig {
  final int challengeCount;
  final int startingIntegrity;
  final int maxDifficulty;

  _FloorConfig({
    required this.challengeCount,
    required this.startingIntegrity,
    required this.maxDifficulty,
  });
}

// Provider
final floorRunProvider = NotifierProvider<FloorRunNotifier, FloorRunState?>(
  FloorRunNotifier.new,
);
