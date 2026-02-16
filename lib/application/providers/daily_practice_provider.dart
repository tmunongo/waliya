import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/daily_practice_state.dart';
import '../../domain/services/challenge_generator.dart';
import '../../domain/services/sm2_calculator.dart';
import 'data_providers.dart';
import 'review_state_provider.dart';

class DailyPracticeNotifier extends Notifier<DailyPracticeState?> {
  late final ChallengeGenerator _challengeGenerator;
  late final ReviewStateNotifier _reviewStateNotifier;

  @override
  DailyPracticeState? build() {
    _challengeGenerator = ref.watch(challengeGeneratorProvider);
    _reviewStateNotifier = ref.watch(reviewStateProvider.notifier);
    return null;
  }

  // Start a daily practice session
  Future<void> startDailyPractice({int? maxItems}) async {
    // Load language data
    final vocab = await ref.read(vocabDataProvider.future);
    final phrases = await ref.read(phrasesDataProvider.future);
    final fidel = await ref.read(fidelDataProvider.future);

    // Get items due for review
    final dueItemIds = _reviewStateNotifier.getItemsDueForReview();

    // If no items due and maxItems is specified, use random items
    final List<String> itemsToReview;
    if (dueItemIds.isEmpty) {
      if (maxItems == null) {
        // No items due and no maxItems specified, don't start session
        state = null;
        return;
      }
      // Generate random challenges from all available items
      final allItemIds = <String>[
        ...vocab.map((v) => '${v.category}_${v.orderIndex}'),
        ...phrases.map((p) => '${p.category}_${p.orderIndex}'),
        ...fidel.expand((f) => f.variations.map((v) => '${f.base}_${v.sound}')),
      ];

      // Shuffle and take maxItems
      final shuffled = List<String>.from(allItemIds)..shuffle();
      itemsToReview = shuffled.take(maxItems).toList();
    } else {
      // Limit items if specified
      itemsToReview = maxItems != null && dueItemIds.length > maxItems
          ? dueItemIds.take(maxItems).toList()
          : dueItemIds;
    }

    // Generate challenges from due items
    final challenges = _challengeGenerator.generateFloorChallenges(
      vocab: vocab,
      phrases: phrases,
      fidel: fidel,
      challengeCount: itemsToReview.length,
      maxDifficulty: 3,
      priorityItemIds: itemsToReview,
    );

    // Initialize review states for items
    for (final challenge in challenges) {
      _reviewStateNotifier.initializeItem(challenge.itemId);
    }

    // Initialize practice state
    state = DailyPracticeState(
      totalItems: challenges.length,
      currentIndex: 0,
      challenges: challenges,
      results: [],
      sessionStartTime: DateTime.now(),
      currentChallengeStartTime: DateTime.now(),
    );
  }

  // Submit a choice for the current challenge
  Future<void> submitChoice(String choiceId) async {
    if (state == null) return;

    final current = state!;
    final challenge = current.currentChallenge;
    if (challenge == null) return;

    // Evaluate correctness
    final isCorrect = challenge.correctChoiceId == choiceId;

    // Calculate response time
    final responseTime = DateTime.now().difference(
      current.currentChallengeStartTime ?? current.sessionStartTime,
    );

    // Calculate SM-2 quality
    final quality = SM2Calculator.calculateQuality(isCorrect, responseTime);

    // Update review state
    await _reviewStateNotifier.updateAfterChallenge(challenge.itemId, quality);

    // Create result
    final result = PracticeResult(
      challengeId: challenge.id,
      itemId: challenge.itemId,
      correct: isCorrect,
      responseTime: responseTime,
      qualityScore: quality,
      timestamp: DateTime.now(),
    );

    // Update state
    state = current.copyWith(
      currentIndex: current.currentIndex + 1,
      results: [...current.results, result],
      currentChallengeStartTime: DateTime.now(),
    );
  }

  // Get items due count without starting session
  int getDueItemsCount() {
    return _reviewStateNotifier.getItemsDueForReview().length;
  }

  // End practice session
  void endSession() {
    state = null;
  }
}

// Provider
final dailyPracticeProvider =
    NotifierProvider<DailyPracticeNotifier, DailyPracticeState?>(
      DailyPracticeNotifier.new,
    );

// Helper provider to get due items count - watches async review state directly
final dueItemsCountProvider = Provider<int>((ref) {
  final reviewStatesAsync = ref.watch(reviewStateProvider);

  return reviewStatesAsync.when(
    data: (reviewStates) {
      final dueReviews = SM2Calculator.getItemsDueForReview(
        reviewStates.values.toList(),
      );
      return dueReviews.length;
    },
    loading: () => 0,
    error: (error, stackTrace) => 0,
  );
});
