import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/progression_state.dart';

class ProgressionNotifier extends Notifier<ProgressionState> {
  @override
  ProgressionState build() {
    return const ProgressionState();
  }
  
  // Update after completing a floor
  void completeFloor({
    required int floorNumber,
    required int challengeCount,
    required int correctCount,
    required bool isPerfect,
    required Map<String, int> categoryPoints,
  }) {
    final now = DateTime.now();
    final lastPlayed = state.lastPlayedDate;
    
    // Calculate streak
    int newStreak = state.dailyStreak;
    if (lastPlayed != null) {
      final daysSinceLastPlay = now.difference(lastPlayed).inDays;
      if (daysSinceLastPlay == 1) {
        newStreak += 1; // Continued streak
      } else if (daysSinceLastPlay > 1) {
        newStreak = 1; // Streak broken, restart
      }
      // Same day = keep current streak
    } else {
      newStreak = 1; // First play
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
    
    _persistState();
  }
  
  // Fail a floor (no progression update, just reset streak if needed)
  void failFloor() {
    // Could add failure tracking here if desired
  }
  
  // Reset to a specific floor
  void setCurrentFloor(int floorNumber) {
    state = state.copyWith(currentFloor: floorNumber);
    _persistState();
  }
  
  // Load saved progression
  Future<void> loadProgression() async {
    // TODO: Load from Hive/shared_preferences
    // For now, use default
  }
  
  // Persist state
  void _persistState() {
    // TODO: Save to Hive/shared_preferences
  }
}

final progressionProvider = 
    NotifierProvider<ProgressionNotifier, ProgressionState>(ProgressionNotifier.new);
