import 'package:freezed_annotation/freezed_annotation.dart';

import 'challenge.dart';

part 'daily_practice_state.freezed.dart';

@freezed
class DailyPracticeState with _$DailyPracticeState {
  const factory DailyPracticeState({
    required int totalItems,
    required int currentIndex,
    required List<Challenge> challenges,
    required List<PracticeResult> results,
    required DateTime sessionStartTime,
    DateTime? currentChallengeStartTime,
  }) = _DailyPracticeState;

  const DailyPracticeState._();

  // Computed properties
  bool get isComplete => currentIndex >= challenges.length;
  Challenge? get currentChallenge =>
      currentIndex < challenges.length ? challenges[currentIndex] : null;
  int get correctCount => results.where((r) => r.correct).length;
  int get remainingCount => challenges.length - currentIndex;
  double get progressPercentage =>
      challenges.isEmpty ? 0.0 : currentIndex / challenges.length;
  double get accuracy => results.isEmpty ? 0.0 : correctCount / results.length;
}

@freezed
class PracticeResult with _$PracticeResult {
  const factory PracticeResult({
    required String challengeId,
    required String itemId,
    required bool correct,
    required Duration responseTime,
    required int qualityScore,
    required DateTime timestamp,
  }) = _PracticeResult;
}
