import 'package:flutter_test/flutter_test.dart';
import 'package:waliya/data/models/review_state_model.dart';
import 'package:waliya/domain/services/sm2_calculator.dart';

void main() {
  group('SM2Calculator.calculateQuality', () {
    test('returns 0 when correct is false', () {
      expect(
        SM2Calculator.calculateQuality(false, const Duration(seconds: 1)),
        0,
      );
    });

    test('returns 5 for very fast response', () {
      expect(
        SM2Calculator.calculateQuality(true, const Duration(seconds: 1)),
        5,
      );
      expect(
        SM2Calculator.calculateQuality(true, const Duration(seconds: 2)),
        5,
      );
    });

    test('returns 4 for confident response', () {
      expect(
        SM2Calculator.calculateQuality(true, const Duration(seconds: 3)),
        4,
      );
      expect(
        SM2Calculator.calculateQuality(true, const Duration(seconds: 4)),
        4,
      );
    });

    test('returns 3 for hesitant response', () {
      expect(
        SM2Calculator.calculateQuality(true, const Duration(seconds: 6)),
        3,
      );
      expect(
        SM2Calculator.calculateQuality(true, const Duration(seconds: 7)),
        3,
      );
    });

    test('returns 2 for very slow response', () {
      expect(
        SM2Calculator.calculateQuality(true, const Duration(seconds: 8)),
        2,
      );
      expect(
        SM2Calculator.calculateQuality(true, const Duration(minutes: 1)),
        2,
      );
    });
  });

  group('SM2Calculator.calculateNextReview', () {
    late ReviewStateModel initialState;

    setUp(() {
      initialState = ReviewStateModel(
        itemId: 'test',
        repetitions: 0,
        interval: 0,
        easiness: 2.5,
        nextReview: DateTime.now(),
        lastReviewed: DateTime.now().subtract(const Duration(days: 1)),
      );
    });

    test('resets item when quality is < 3', () {
      final nextState = SM2Calculator.calculateNextReview(initialState, 2);

      expect(nextState.repetitions, 0);
      expect(nextState.interval, 1);
      // Next review should be roughly +1 day from now
      final diff = nextState.nextReview.difference(DateTime.now()).inHours;
      expect(diff, closeTo(24, 1));
    });

    test('first successful repetition sets interval to 1', () {
      final nextState = SM2Calculator.calculateNextReview(initialState, 4);

      expect(nextState.repetitions, 1);
      expect(nextState.interval, 1);
    });

    test('second successful repetition sets interval to 6', () {
      final stateRep1 = initialState.copyWith(repetitions: 1, interval: 1);
      final nextState = SM2Calculator.calculateNextReview(stateRep1, 4);

      expect(nextState.repetitions, 2);
      expect(nextState.interval, 6);
    });

    test('third successful repetition sets interval based on easiness', () {
      final stateRep2 = initialState.copyWith(
        repetitions: 2,
        interval: 6,
        easiness: 2.5,
      );
      final nextState = SM2Calculator.calculateNextReview(stateRep2, 4);

      expect(nextState.repetitions, 3);
      // 6 * 2.5 = 15
      expect(nextState.interval, 15);
    });

    test('easiness never drops below 1.3', () {
      final hardState = initialState.copyWith(easiness: 1.3);
      final nextState = SM2Calculator.calculateNextReview(hardState, 3);

      expect(nextState.easiness, greaterThanOrEqualTo(1.3));
    });
  });
}
