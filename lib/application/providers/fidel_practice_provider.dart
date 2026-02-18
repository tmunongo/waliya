import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/fidel_progress_model.dart';
import '../../domain/entities/fidel_practice_state.dart';
import '../../domain/enums/challenge_type.dart';
import '../../domain/services/fidel_challenge_generator.dart';
import 'data_providers.dart';

class FidelPracticeNotifier extends Notifier<FidelPracticeState?> {
  final _challengeGenerator = FidelChallengeGenerator();

  @override
  FidelPracticeState? build() {
    return null;
  }

  // Start practice for a specific fidel
  Future<void> startPractice(String fidelBase) async {
    // Load fidel data
    final allFidel = await ref.read(fidelDataProvider.future);
    final fidelSet = allFidel.firstWhere((f) => f.base == fidelBase);

    // Generate challenges (14 challenges = 2 rounds of all 7 variations)
    final challenges = _challengeGenerator.generateFidelChallenges(
      fidelSet: fidelSet,
      count: 14,
    );

    // Initialize state
    state = FidelPracticeState(
      fidelBase: fidelBase,
      currentRound: 1,
      totalRounds: 2,
      currentChallengeIndex: 0,
      challenges: challenges,
      results: [],
      sessionStartTime: DateTime.now(),
      currentChallengeStartTime: DateTime.now(),
    );
  }

  // Submit a choice
  void submitChoice(String choiceId) {
    if (state == null) return;

    final current = state!;
    final challenge = current.currentChallenge;
    if (challenge == null) return;

    // Evaluate correctness
    final isCorrect = challenge.correctChoiceId == choiceId;

    // Calculate response time
    final responseTime = DateTime.now().difference(
      current.currentChallengeStartTime ?? current.sessionStartTime,
    );

    // Extract fidel character and sound from challenge
    final fidelChar = challenge.type == ChallengeType.soundRecognition
        ? challenge.choices.firstWhere((c) => c.id == 'correct').text
        : challenge.displayText;

    final sound = challenge.type == ChallengeType.soundRecognition
        ? challenge.displayText
        : challenge.choices.firstWhere((c) => c.id == 'correct').text;

    // Create result
    final result = FidelPracticeResult(
      challengeId: challenge.id,
      fidelCharacter: fidelChar,
      sound: sound,
      correct: isCorrect,
      responseTime: responseTime,
      timestamp: DateTime.now(),
    );

    // Update state
    state = current.copyWith(
      currentChallengeIndex: current.currentChallengeIndex + 1,
      results: [...current.results, result],
      currentChallengeStartTime: DateTime.now(),
    );

    // Check if complete
    if (state!.isComplete) {
      _updateProgress();
    }
  }

  // Update fidel progress
  Future<void> _updateProgress() async {
    if (state == null) return;

    final current = state!;
    final dbSource = ref.read(localDbSourceProvider);

    // Get existing progress
    final existing = dbSource.getFidelProgress(current.fidelBase);

    final totalChallenges =
        (existing?.totalChallenges ?? 0) + current.challenges.length;
    final correctCount = (existing?.correctCount ?? 0) + current.correctCount;
    final accuracy = correctCount / totalChallenges;

    // Calculate mastery level (0.0 to 1.0)
    // Based on accuracy and practice count
    final practiceCount = (existing?.practiceCount ?? 0) + 1;
    final masteryLevel =
        (accuracy * 0.7 + (practiceCount / 10).clamp(0, 1) * 0.3).clamp(
          0.0,
          1.0,
        );

    final progress = FidelProgressModel(
      fidelBase: current.fidelBase,
      practiceCount: practiceCount,
      correctCount: correctCount,
      totalChallenges: totalChallenges,
      masteryLevel: masteryLevel,
      lastPracticed: DateTime.now(),
      unlocked: true,
    );

    await dbSource.saveFidelProgress(progress);
    ref.invalidate(allFidelProgressProvider);
  }

  // End session
  void endSession() {
    state = null;
  }
}

// Provider
final fidelPracticeProvider =
    NotifierProvider<FidelPracticeNotifier, FidelPracticeState?>(
      FidelPracticeNotifier.new,
    );

// Helper provider to get all fidel progress
final allFidelProgressProvider = Provider<Map<String, FidelProgressModel>>((
  ref,
) {
  final dbSource = ref.watch(localDbSourceProvider);
  return dbSource.getAllFidelProgress();
});
