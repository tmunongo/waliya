import 'package:freezed_annotation/freezed_annotation.dart';
import 'challenge.dart';

part 'fidel_practice_state.freezed.dart';

@freezed
class FidelPracticeState with _$FidelPracticeState {
  const factory FidelPracticeState({
    required String fidelBase, // e.g., "ቀ"
    required int currentRound, // 1-3 rounds
    required int totalRounds,
    required int currentChallengeIndex,
    required List<Challenge> challenges,
    required List<FidelPracticeResult> results,
    required DateTime sessionStartTime,
    DateTime? currentChallengeStartTime,
  }) = _FidelPracticeState;

  const FidelPracticeState._();

  // Computed properties
  bool get isComplete => currentChallengeIndex >= challenges.length;
  Challenge? get currentChallenge => currentChallengeIndex < challenges.length
      ? challenges[currentChallengeIndex]
      : null;
  int get correctCount => results.where((r) => r.correct).length;
  int get remainingCount => challenges.length - currentChallengeIndex;
  double get accuracy => results.isEmpty ? 0.0 : correctCount / results.length;
  bool get roundComplete => currentChallengeIndex >= challenges.length;
}

@freezed
class FidelPracticeResult with _$FidelPracticeResult {
  const factory FidelPracticeResult({
    required String challengeId,
    required String fidelCharacter,
    required String sound,
    required bool correct,
    required Duration responseTime,
    required DateTime timestamp,
  }) = _FidelPracticeResult;
}
