import 'package:hive_flutter/hive_flutter.dart';

import '../models/progression_state_model.dart';
import '../models/review_state_model.dart';

class LocalDbSource {
  static const String _reviewBoxName = 'review_states';
  static const String _progressionBoxName = 'progression';

  Box<ReviewStateModel>? _reviewBox;
  Box<ProgressionStateModel>? _progressionBox;

  // Initialize Hive
  Future<void> initialize() async {
    await Hive.initFlutter();

    // Register adapters
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(ReviewStateModelAdapter());
    }
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(ProgressionStateModelAdapter());
    }

    // Open boxes
    _reviewBox = await Hive.openBox<ReviewStateModel>(_reviewBoxName);
    _progressionBox = await Hive.openBox<ProgressionStateModel>(
      _progressionBoxName,
    );
  }

  // === Review State Operations ===

  Future<void> saveReviewState(ReviewStateModel state) async {
    await _reviewBox?.put(state.itemId, state);
  }

  Future<void> saveAllReviewStates(Map<String, ReviewStateModel> states) async {
    await _reviewBox?.putAll(states);
  }

  ReviewStateModel? getReviewState(String itemId) {
    return _reviewBox?.get(itemId);
  }

  Map<String, ReviewStateModel> getAllReviewStates() {
    final box = _reviewBox;
    if (box == null) return {};

    return Map.fromEntries(
      box.keys.map((key) => MapEntry(key as String, box.get(key)!)),
    );
  }

  Future<void> deleteReviewState(String itemId) async {
    await _reviewBox?.delete(itemId);
  }

  Future<void> clearAllReviewStates() async {
    await _reviewBox?.clear();
  }

  // === Progression Operations ===

  Future<void> saveProgression(ProgressionStateModel state) async {
    await _progressionBox?.put('current', state);
  }

  ProgressionStateModel? getProgression() {
    return _progressionBox?.get('current');
  }

  Future<void> clearProgression() async {
    await _progressionBox?.clear();
  }

  // === Utility ===

  Future<void> closeAll() async {
    await _reviewBox?.close();
    await _progressionBox?.close();
  }
}
