import 'package:freezed_annotation/freezed_annotation.dart';

part 'progression_state.freezed.dart';
part 'progression_state.g.dart';

@freezed
class ProgressionState with _$ProgressionState {
  const factory ProgressionState({
    @Default(1) int highestFloorReached,
    @Default(1) int currentFloor,
    @Default(0) int totalChallengesCompleted,
    @Default(0) int totalCorrectAnswers,
    @Default(0) int perfectFloorsCount,
    @Default(0) int dailyStreak,
    DateTime? lastPlayedDate,
    @Default({}) Map<String, int> categoryMastery,  // "essential": 45
  }) = _ProgressionState;
  
  const ProgressionState._();
  
  factory ProgressionState.fromJson(Map<String, dynamic> json) =>
      _$ProgressionStateFromJson(json);
  
  // Computed properties
  double get accuracyRate => totalChallengesCompleted > 0
      ? totalCorrectAnswers / totalChallengesCompleted
      : 0.0;
      
  int get totalMasteryPoints => 
      categoryMastery.values.fold(0, (sum, points) => sum + points);
}