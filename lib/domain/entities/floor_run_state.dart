import 'package:freezed_annotation/freezed_annotation.dart';

import 'challenge.dart';

part 'floor_run_state.freezed.dart';

@freezed
class FloorRunState with _$FloorRunState {
  const factory FloorRunState({
    required int floorNumber,
    required int currentChallengeIndex,
    required int integrity,
    required int maxIntegrity,
    required List<Challenge> challenges,
    required List<ChallengeResult> results,
    required DateTime floorStartTime,
    DateTime? currentChallengeStartTime,
    @Default(0) int fastAnswerCount, // Answers under 2 seconds
  }) = _FloorRunState;

  const FloorRunState._();

  // Computed properties
  bool get isComplete =>
      challenges.isNotEmpty && currentChallengeIndex >= challenges.length;
  bool get hasFailed => integrity <= 0;
  Challenge? get currentChallenge => currentChallengeIndex < challenges.length
      ? challenges[currentChallengeIndex]
      : null;
  int get correctCount => results.where((r) => r.correct).length;
  bool get isPerfect => results.isNotEmpty && results.every((r) => r.correct);
  bool get isComeback => isPerfect && integrity == 1; // Won with 1 integrity
}

@freezed
class ChallengeResult with _$ChallengeResult {
  const factory ChallengeResult({
    required String challengeId,
    required String itemId,
    required bool correct,
    required Duration responseTime,
    required int qualityScore, // SM-2 quality (0-5)
    required DateTime timestamp,
  }) = _ChallengeResult;
}
