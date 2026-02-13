import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/review_state_model.dart';
import '../../domain/services/sm2_calculator.dart';

class ReviewStateNotifier extends Notifier<Map<String, ReviewStateModel>> {
  @override
  Map<String, ReviewStateModel> build() {
    return {};
  }
  
  // Initialize review state for an item
  void initializeItem(String itemId) {
    if (!state.containsKey(itemId)) {
      state = {
        ...state,
        itemId: ReviewStateModel.initial(itemId),
      };
    }
  }
  
  // Update review state after a challenge
  void updateAfterChallenge(String itemId, int quality) {
    final current = state[itemId] ?? ReviewStateModel.initial(itemId);
    final updated = SM2Calculator.calculateNextReview(current, quality);
    
    state = {...state, itemId: updated};
    // TODO: Persist to database
  }
  
  // Get items due for review
  List<String> getItemsDueForReview() {
    final dueReviews = SM2Calculator.getItemsDueForReview(state.values.toList());
    return dueReviews.map((r) => r.itemId).toList();
  }
  
  // Get review state for specific item
  ReviewStateModel? getReviewState(String itemId) {
    return state[itemId];
  }
  
  // Load all review states (from database)
  Future<void> loadReviewStates() async {
    // TODO: Load from Hive/sqflite
    // For now, start with empty state
  }
}

final reviewStateProvider = 
    NotifierProvider<ReviewStateNotifier, Map<String, ReviewStateModel>>(ReviewStateNotifier.new);
