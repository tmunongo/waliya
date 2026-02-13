import '../data_sources/local_db_source.dart';
import '../models/review_state_model.dart';

class ReviewStateRepository {
  final LocalDbSource _dbSource;

  ReviewStateRepository(this._dbSource);

  // Load all review states from database
  Future<Map<String, ReviewStateModel>> loadAll() async {
    return _dbSource.getAllReviewStates();
  }

  // Save a single review state
  Future<void> save(ReviewStateModel state) async {
    await _dbSource.saveReviewState(state);
  }

  // Save multiple review states
  Future<void> saveAll(Map<String, ReviewStateModel> states) async {
    await _dbSource.saveAllReviewStates(states);
  }

  // Get a specific review state
  ReviewStateModel? get(String itemId) {
    return _dbSource.getReviewState(itemId);
  }

  // Delete a review state
  Future<void> delete(String itemId) async {
    await _dbSource.deleteReviewState(itemId);
  }

  // Clear all review states
  Future<void> clearAll() async {
    await _dbSource.clearAllReviewStates();
  }
}
