import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/review_state_model.dart';
import '../../data/repositories/review_state_repository.dart';
import '../../domain/services/sm2_calculator.dart';
import 'data_providers.dart';

class ReviewStateNotifier extends AsyncNotifier<Map<String, ReviewStateModel>> {
  late final ReviewStateRepository _repository;

  @override
  Future<Map<String, ReviewStateModel>> build() async {
    _repository = ref.watch(reviewStateRepositoryProvider);
    // Load from database and return
    return await _repository.loadAll();
  }

  // Initialize review state for an item
  Future<void> initializeItem(String itemId) async {
    final currentState = state.value ?? {};
    if (!currentState.containsKey(itemId)) {
      final newState = ReviewStateModel.initial(itemId);
      state = AsyncValue.data({...currentState, itemId: newState});
      await _repository.save(newState); // Persist immediately
    }
  }

  // Update review state after a challenge
  Future<void> updateAfterChallenge(String itemId, int quality) async {
    final currentState = state.value ?? {};
    final current = currentState[itemId] ?? ReviewStateModel.initial(itemId);
    final updated = SM2Calculator.calculateNextReview(current, quality);

    state = AsyncValue.data({...currentState, itemId: updated});
    await _repository.save(updated); // Persist to database
  }

  // Get items due for review
  List<String> getItemsDueForReview() {
    final currentState = state.value ?? {};
    final dueReviews = SM2Calculator.getItemsDueForReview(
      currentState.values.toList(),
    );
    return dueReviews.map((r) => r.itemId).toList();
  }

  // Get review state for specific item
  ReviewStateModel? getReviewState(String itemId) {
    final currentState = state.value ?? {};
    return currentState[itemId];
  }

  // Reset all review states (for testing/debugging)
  Future<void> resetAll() async {
    await _repository.clearAll();
    state = const AsyncValue.data({});
  }
}

final reviewStateProvider =
    AsyncNotifierProvider<ReviewStateNotifier, Map<String, ReviewStateModel>>(
      ReviewStateNotifier.new,
    );
