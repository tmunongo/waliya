import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/review_state_model.dart';
import '../../data/repositories/review_state_repository.dart';
import '../../domain/services/sm2_calculator.dart';
import 'data_providers.dart';

class ReviewStateNotifier extends Notifier<Map<String, ReviewStateModel>> {
  late final ReviewStateRepository _repository;

  @override
  Map<String, ReviewStateModel> build() {
    _repository = ref.watch(reviewStateRepositoryProvider);
    _loadFromDatabase();
    return {};
  }

  // Load all review states from database
  Future<void> _loadFromDatabase() async {
    final loadedStates = await _repository.loadAll();
    state = loadedStates;
  }

  // Initialize review state for an item
  Future<void> initializeItem(String itemId) async {
    if (!state.containsKey(itemId)) {
      final newState = ReviewStateModel.initial(itemId);
      state = {...state, itemId: newState};
      await _repository.save(newState); // Persist immediately
    }
  }

  // Update review state after a challenge
  Future<void> updateAfterChallenge(String itemId, int quality) async {
    final current = state[itemId] ?? ReviewStateModel.initial(itemId);
    final updated = SM2Calculator.calculateNextReview(current, quality);

    state = {...state, itemId: updated};
    await _repository.save(updated); // Persist to database
  }

  // Get items due for review
  List<String> getItemsDueForReview() {
    final dueReviews = SM2Calculator.getItemsDueForReview(
      state.values.toList(),
    );
    return dueReviews.map((r) => r.itemId).toList();
  }

  // Get review state for specific item
  ReviewStateModel? getReviewState(String itemId) {
    return state[itemId];
  }

  // Reset all review states (for testing/debugging)
  Future<void> resetAll() async {
    await _repository.clearAll();
    state = {};
  }
}

final reviewStateProvider =
    NotifierProvider<ReviewStateNotifier, Map<String, ReviewStateModel>>(
      ReviewStateNotifier.new,
    );
