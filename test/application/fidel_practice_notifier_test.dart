import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:waliya/application/providers/data_providers.dart';
import 'package:waliya/application/providers/fidel_practice_provider.dart';
import 'package:waliya/data/data_sources/local_db_source.dart';
import 'package:waliya/data/models/fidel_progress_model.dart';
import 'package:waliya/data/models/fidel_set.dart';

class MockLocalDbSource extends LocalDbSource {
  final Map<String, FidelProgressModel> _progress = {};

  @override
  FidelProgressModel? getFidelProgress(String fidelBase) {
    return _progress[fidelBase];
  }

  @override
  Future<void> saveFidelProgress(FidelProgressModel progress) async {
    _progress[progress.fidelBase] = progress;
  }

  @override
  Map<String, FidelProgressModel> getAllFidelProgress() {
    return _progress;
  }
}

void main() {
  group('FidelPracticeNotifier', () {
    late ProviderContainer container;
    late MockLocalDbSource mockDb;

    final testFidelSet = FidelSet(
      base: 'ሀ',
      orderIndex: 1,
      variations: [
        FidelVariation(fidel: 'ሀ', sound: 'ha'),
        FidelVariation(fidel: 'ሁ', sound: 'hu'),
        FidelVariation(fidel: 'ሂ', sound: 'hi'),
        FidelVariation(fidel: 'ሃ', sound: 'ha'),
        FidelVariation(fidel: 'ሄ', sound: 'hé'),
        FidelVariation(fidel: 'ህ', sound: 'h'),
        FidelVariation(fidel: 'ሆ', sound: 'ho'),
      ],
    );

    setUp(() {
      mockDb = MockLocalDbSource();
      container = ProviderContainer(
        overrides: [
          localDbSourceProvider.overrideWithValue(mockDb),
          fidelDataProvider.overrideWith((ref) => Future.value([testFidelSet])),
        ],
      );
    });

    tearDown(() {
      container.dispose();
    });

    test('initial state is null', () {
      final state = container.read(fidelPracticeProvider);
      expect(state, isNull);
    });

    test('startPractice initializes state with challenges', () async {
      await container.read(fidelPracticeProvider.notifier).startPractice('ሀ');

      final state = container.read(fidelPracticeProvider);
      expect(state, isNotNull);
      expect(state!.fidelBase, 'ሀ');
      expect(state.challenges.length, 14);
      expect(state.currentChallengeIndex, 0);
      expect(state.isComplete, isFalse);
    });

    test('submitChoice processes result and advances challenge', () async {
      await container.read(fidelPracticeProvider.notifier).startPractice('ሀ');

      final initialState = container.read(fidelPracticeProvider)!;
      final currentChallenge = initialState.currentChallenge!;

      // Submit the correct choice
      container
          .read(fidelPracticeProvider.notifier)
          .submitChoice(currentChallenge.correctChoiceId);

      final nextState = container.read(fidelPracticeProvider)!;
      expect(nextState.currentChallengeIndex, 1);
      expect(nextState.results.length, 1);
      expect(nextState.results.first.correct, isTrue);
    });

    test(
      'completing all challenges saves progress and sets isComplete',
      () async {
        await container.read(fidelPracticeProvider.notifier).startPractice('ሀ');

        // Answer all 14 challenges
        for (int i = 0; i < 14; i++) {
          final state = container.read(fidelPracticeProvider)!;
          final challenge = state.currentChallenge!;
          container
              .read(fidelPracticeProvider.notifier)
              .submitChoice(challenge.correctChoiceId);
        }

        final finalState = container.read(fidelPracticeProvider)!;
        expect(finalState.isComplete, isTrue);

        // Verify DB was updated
        final progress = mockDb.getFidelProgress('ሀ');
        expect(progress, isNotNull);
        expect(progress!.correctCount, 14);
        expect(progress.practiceCount, 1);
      },
    );

    test('endSession resets state to null', () async {
      await container.read(fidelPracticeProvider.notifier).startPractice('ሀ');
      expect(container.read(fidelPracticeProvider), isNotNull);

      container.read(fidelPracticeProvider.notifier).endSession();
      expect(container.read(fidelPracticeProvider), isNull);
    });
  });
}
