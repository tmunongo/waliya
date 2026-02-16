import 'package:hive_flutter/hive_flutter.dart';

import '../models/achievement_model.dart';
import '../models/fidel_progress_model.dart';
import '../models/progression_state_model.dart';
import '../models/review_state_model.dart';
import '../models/user_preferences_model.dart';

class LocalDbSource {
  static const String _reviewBoxName = 'review_states';
  static const String _progressionBoxName = 'progression';
  static const String _preferencesBoxName = 'preferences';
  static const String _achievementsBoxName = 'achievements';
  static const String _fidelProgressBoxName = 'fidel_progress';

  Box<ReviewStateModel>? _reviewBox;
  Box<ProgressionStateModel>? _progressionBox;
  Box<UserPreferencesModel>? _preferencesBox;
  Box<AchievementModel>? _achievementsBox;
  Box<FidelProgressModel>? _fidelProgressBox;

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
    if (!Hive.isAdapterRegistered(2)) {
      Hive.registerAdapter(UserPreferencesModelAdapter());
    }
    if (!Hive.isAdapterRegistered(3)) {
      Hive.registerAdapter(AchievementModelAdapter());
    }
    if (!Hive.isAdapterRegistered(4)) {
      Hive.registerAdapter(FidelProgressModelAdapter());
    }

    // Open boxes
    _reviewBox = await Hive.openBox<ReviewStateModel>(_reviewBoxName);
    _progressionBox = await Hive.openBox<ProgressionStateModel>(
      _progressionBoxName,
    );
    _preferencesBox = await Hive.openBox<UserPreferencesModel>(
      _preferencesBoxName,
    );
    _achievementsBox = await Hive.openBox<AchievementModel>(
      _achievementsBoxName,
    );
    _fidelProgressBox = await Hive.openBox<FidelProgressModel>(
      _fidelProgressBoxName,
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

  // === User Preferences Operations ===

  Future<void> savePreferences(UserPreferencesModel preferences) async {
    await _preferencesBox?.put('current', preferences);
  }

  UserPreferencesModel? getPreferences() {
    return _preferencesBox?.get('current');
  }

  Future<void> clearPreferences() async {
    await _preferencesBox?.clear();
  }

  // === Achievement Operations ===

  Future<void> saveAchievement(AchievementModel achievement) async {
    await _achievementsBox?.put(achievement.id, achievement);
  }

  Future<void> saveAllAchievements(
    Map<String, AchievementModel> achievements,
  ) async {
    await _achievementsBox?.putAll(achievements);
  }

  AchievementModel? getAchievement(String id) {
    return _achievementsBox?.get(id);
  }

  Map<String, AchievementModel> getAllAchievements() {
    final box = _achievementsBox;
    if (box == null) return {};

    return Map.fromEntries(
      box.keys.map((key) => MapEntry(key as String, box.get(key)!)),
    );
  }

  Future<void> clearAllAchievements() async {
    await _achievementsBox?.clear();
  }

  // === Fidel Progress Operations ===

  Future<void> saveFidelProgress(FidelProgressModel progress) async {
    await _fidelProgressBox?.put(progress.fidelBase, progress);
  }

  FidelProgressModel? getFidelProgress(String fidelBase) {
    return _fidelProgressBox?.get(fidelBase);
  }

  Map<String, FidelProgressModel> getAllFidelProgress() {
    final box = _fidelProgressBox;
    if (box == null) return {};

    return Map.fromEntries(
      box.keys.map((key) => MapEntry(key as String, box.get(key)!)),
    );
  }

  Future<void> clearAllFidelProgress() async {
    await _fidelProgressBox?.clear();
  }

  // === Utility ===

  Future<void> closeAll() async {
    await _reviewBox?.close();
    await _progressionBox?.close();
    await _preferencesBox?.close();
    await _achievementsBox?.close();
    await _fidelProgressBox?.close();
  }
}
