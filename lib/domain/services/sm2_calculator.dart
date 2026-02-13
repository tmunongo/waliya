import '../../data/models/review_state_model.dart';

class SM2Calculator {
  // Calculate SM-2 quality based on correctness and response time
  static int calculateQuality(bool correct, Duration responseTime) {
    if (!correct) return 0;
    
    final seconds = responseTime.inSeconds;
    
    if (seconds <= 2) return 5;      // instant recall
    if (seconds <= 4) return 4;      // confident
    if (seconds <= 7) return 3;      // hesitant but correct
    return 2;                        // very slow but correct
  }
  
  // Calculate next review state based on quality
  static ReviewStateModel calculateNextReview(
    ReviewStateModel current,
    int quality,
  ) {
    if (quality < 3) {
      // Failed: reset
      return current.copyWith(
        repetitions: 0,
        interval: 1,
        nextReview: DateTime.now().add(const Duration(days: 1)),
        lastReviewed: DateTime.now(),
      );
    }
    
    // Passed: calculate next interval
    final newRepetitions = current.repetitions + 1;
    int newInterval;
    
    if (newRepetitions == 1) {
      newInterval = 1;
    } else if (newRepetitions == 2) {
      newInterval = 6;
    } else {
      newInterval = (current.interval * current.easiness).round();
    }
    
    // Update easiness factor
    final newEasiness = _calculateEasiness(current.easiness, quality);
    
    return current.copyWith(
      repetitions: newRepetitions,
      interval: newInterval,
      easiness: newEasiness,
      nextReview: DateTime.now().add(Duration(days: newInterval)),
      lastReviewed: DateTime.now(),
    );
  }
  
  // Calculate new easiness factor
  static double _calculateEasiness(double currentEasiness, int quality) {
    final adjustment = 0.1 - (5 - quality) * (0.08 + (5 - quality) * 0.02);
    final newEasiness = currentEasiness + adjustment;
    return newEasiness < 1.3 ? 1.3 : newEasiness; // enforce minimum
  }
  
  // Get items that are due for review
  static List<ReviewStateModel> getItemsDueForReview(
    List<ReviewStateModel> allReviews,
  ) {
    final now = DateTime.now();
    return allReviews
        .where((review) => review.nextReview.isBefore(now) || 
                          review.nextReview.isAtSameMomentAs(now))
        .toList();
  }
  
  // Prioritize items by overdue days and difficulty
  static List<ReviewStateModel> prioritizeReviews(
    List<ReviewStateModel> dueReviews,
  ) {
    return dueReviews
      ..sort((a, b) {
        final aDaysOverdue = DateTime.now().difference(a.nextReview).inDays;
        final bDaysOverdue = DateTime.now().difference(b.nextReview).inDays;
        return bDaysOverdue.compareTo(aDaysOverdue); // most overdue first
      });
  }
}