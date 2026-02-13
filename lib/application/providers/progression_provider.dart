import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/progression_repository.dart';
import '../../domain/entities/progression_state.dart';
import 'data_providers.dart';

class ProgressionNotifier extends Notifier<ProgressionState> {
  late final ProgressionRepository _repository;

  @override
  ProgressionState build() {
    _repository = ref.watch(progressionRepositoryProvider);
    _loadFromDatabase();
    return const ProgressionState();
  }

  // Load progression from database
  Future<void> _loadFromDatabase() async {
    final loaded = await _repository.load();
    state = loaded;
  }

  // Update after completing a floor
  Future<void> completeFloor({
    required int floorNumber,
    required int challengeCount,
    required int correctCount,
    required bool isPerfect,
    required Map<String, int> categoryPoints,
  }) async {
    final now = DateTime.now();
    final lastPlayed = state.lastPlayedDate;

    // Calculate streak
    int newStreak = state.dailyStreak;
    if (lastPlayed != null) {
      final daysSinceLastPlay = now.difference(lastPlayed).inDays;
      if (daysSinceLastPlay == 1) {
        newStreak += 1;
      } else if (daysSinceLastPlay > 1) {
        newStreak = 1;
      }
    } else {
      newStreak = 1;
    }

    // Update category mastery
    final updatedMastery = Map<String, int>.from(state.categoryMastery);
    categoryPoints.forEach((category, points) {
      updatedMastery[category] = (updatedMastery[category] ?? 0) + points;
    });

    state = state.copyWith(
      highestFloorReached: floorNumber > state.highestFloorReached
          ? floorNumber
          : state.highestFloorReached,
      currentFloor: floorNumber + 1,
      totalChallengesCompleted: state.totalChallengesCompleted + challengeCount,
      totalCorrectAnswers: state.totalCorrectAnswers + correctCount,
      perfectFloorsCount: isPerfect
          ? state.perfectFloorsCount + 1
          : state.perfectFloorsCount,
      dailyStreak: newStreak,
      lastPlayedDate: now,
      categoryMastery: updatedMastery,
    );

    await _repository.save(state);
  }

  // Fail a floor
  void failFloor() {
    // Could track failures here if desired
  }

  // Set current floor
  Future<void> setCurrentFloor(int floorNumber) async {
    state = state.copyWith(currentFloor: floorNumber);
    await _repository.save(state);
  }

  // Reset progression (for testing/new game)
  Future<void> reset() async {
    state = const ProgressionState();
    await _repository.save(state);
  }
}

final progressionProvider =
    NotifierProvider<ProgressionNotifier, ProgressionState>(
      ProgressionNotifier.new,
    );
