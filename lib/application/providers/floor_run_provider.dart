import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/floor_run_state.dart';
import '../../domain/services/achievement_service.dart';
import '../../domain/services/challenge_generator.dart';
import '../../domain/services/sm2_calculator.dart';
import 'achievement_provider.dart';
import 'data_providers.dart';
import 'progression_provider.dart';
import 'review_state_provider.dart';

class FloorRunNotifier extends Notifier<FloorRunState?> {
  late final ChallengeGenerator _generator;
  late final ReviewStateNotifier _reviewStateNotifier;
  late final ProgressionNotifier _progressionNotifier;

  @override
  FloorRunState? build() {
    _generator = ref.watch(challengeGeneratorProvider);
    _reviewStateNotifier = ref.watch(reviewStateProvider.notifier);
    _progressionNotifier = ref.watch(progressionProvider.notifier);
    return null;
  }

  // Initialize a new floor run
  Future<void> startFloor(int floorNumber) async {
    // Load language data
    final vocab = await ref.read(vocabDataProvider.future);
    final phrases = await ref.read(phrasesDataProvider.future);
    final fidel = await ref.read(fidelDataProvider.future);

    // Generate challenges for this floor
    // Floor size increases with level
    final challengeCount = 5 + (floorNumber ~/ 5);

    final challenges = _generator.generateFloorChallenges(
      vocab: vocab,
      phrases: phrases,
      fidel: fidel,
      challengeCount: challengeCount,
      maxDifficulty:
          (floorNumber ~/ 3) + 1, // Increase difficulty every 3 floors
    );

    // Initialize review states for new items
    for (final challenge in challenges) {
      _reviewStateNotifier.initializeItem(challenge.itemId);
    }

    state = FloorRunState(
      floorNumber: floorNumber,
      currentChallengeIndex: 0,
      integrity: 3, // Default 3 lives
      maxIntegrity: 3,
      challenges: challenges,
      results: [],
      floorStartTime: DateTime.now(),
      currentChallengeStartTime: DateTime.now(),
      fastAnswerCount: 0,
    );
  }

  // Submit an answer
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
    _reviewStateNotifier.updateAfterChallenge(challenge.itemId, quality);

    // Track fast answers (under 2 seconds and correct)
    int newFastAnswerCount = current.fastAnswerCount;
    if (isCorrect && responseTime.inSeconds <= 2) {
      newFastAnswerCount++;
    }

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
      fastAnswerCount: newFastAnswerCount,
    );

    // Check end conditions
    if (state!.hasFailed) {
      _handleFloorFailed();
    } else if (state!.isComplete) {
      _handleFloorCleared();
    }
  }

  void _handleFloorFailed() {
    // Logic for failed floor
    // print('Floor Failed!');
    // We could update progression with failure here if needed
  }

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
    _progressionNotifier.completeFloor(
      floorNumber: state!.floorNumber,
      challengeCount: state!.challenges.length,
      correctCount: state!.correctCount,
      isPerfect: state!.isPerfect,
      categoryPoints: categoryPoints,
    );

    // Check for new achievements
    _checkAchievements();
  }

  void _checkAchievements() {
    if (state == null) return;

    final progression = ref.read(progressionProvider);
    final currentAchievements = ref.read(achievementProvider);

    final newAchievements = AchievementService.checkAchievements(
      currentAchievements: currentAchievements,
      highestFloor: progression.highestFloorReached,
      dailyStreak: progression.dailyStreak,
      perfectFloorsCount: progression.perfectFloorsCount,
      totalChallenges: progression.totalChallengesCompleted,
      accuracyRate: progression.accuracyRate,
      fastAnswerCount: state!.fastAnswerCount,
      isComeback: state!.isComeback,
      completionTime: DateTime.now(),
    );

    if (newAchievements.isNotEmpty) {
      ref
          .read(achievementProvider.notifier)
          .unlockAchievements(newAchievements);
    }
  }

  void resetFloor() {
    state = null;
  }
}

final floorRunProvider = NotifierProvider<FloorRunNotifier, FloorRunState?>(
  FloorRunNotifier.new,
);
