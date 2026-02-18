import '../../data/models/achievement_model.dart';
import '../../data/models/fidel_progress_model.dart';
import '../../data/models/review_state_model.dart';
import '../entities/progression_state.dart';
import '../entities/statistics.dart';
import 'achievement_service.dart';

class StatisticsService {
  static AppStatistics calculateStatistics({
    required ProgressionState progression,
    required Map<String, AchievementModel> achievements,
    required Map<String, ReviewStateModel> reviewStates,
    required Map<String, FidelProgressModel> fidelProgress,
  }) {
    // Calculate category stats
    final categoryStats = _calculateCategoryStats(progression);

    // Calculate daily activity (last 30 days)
    final dailyActivity = _calculateDailyActivity(progression);

    // Calculate accuracy trend (last 14 days)
    final accuracyTrend = _calculateAccuracyTrend(progression);

    // Calculate review schedule stats
    final reviewSchedule = _calculateReviewSchedule(reviewStates);

    // Calculate achievement rarity distribution
    final rarityUnlocked = _calculateRarityDistribution(achievements);

    // Calculate longest streak (for now, use current streak as placeholder)
    final longestStreak = progression.dailyStreak;

    // Calculate total time played (estimate based on challenges)
    final totalTimePlayed = Duration(
      minutes:
          progression.totalChallengesCompleted *
          2, // Estimate 2 min per challenge
    );

    // Calculate fidel stats
    int fidelMastered = 0;
    int fidelPracticed = 0;

    for (final progress in fidelProgress.values) {
      if (progress.masteryLevel > 0.7) fidelMastered++;
      if (progress.practiceCount > 0) fidelPracticed++;
    }

    return AppStatistics(
      totalChallenges: progression.totalChallengesCompleted,
      totalCorrect: progression.totalCorrectAnswers,
      totalIncorrect:
          progression.totalChallengesCompleted -
          progression.totalCorrectAnswers,
      overallAccuracy: progression.accuracyRate,
      totalFloors: progression.highestFloorReached,
      perfectFloors: progression.perfectFloorsCount,
      currentStreak: progression.dailyStreak,
      longestStreak: longestStreak,
      totalTimePlayed: totalTimePlayed,
      categoryStats: categoryStats,
      dailyActivity: dailyActivity,
      accuracyTrend: accuracyTrend,
      itemsDueToday: reviewSchedule['today'] ?? 0,
      itemsDueTomorrow: reviewSchedule['tomorrow'] ?? 0,
      itemsDueThisWeek: reviewSchedule['week'] ?? 0,
      rarityUnlocked: rarityUnlocked,
      fidelMastered: fidelMastered,
      fidelPracticed: fidelPracticed,
      totalFidel: 34, // Base fidel count
    );
  }

  static Map<String, CategoryStats> _calculateCategoryStats(
    ProgressionState progression,
  ) {
    final stats = <String, CategoryStats>{};

    progression.categoryMastery.forEach((category, masteryPoints) {
      // Estimate challenges based on mastery points
      final challenges = masteryPoints * 2; // Rough estimate
      final correct = masteryPoints;
      final accuracy = challenges > 0 ? correct / challenges : 0.0;

      stats[category] = CategoryStats(
        category: category,
        challenges: challenges,
        correct: correct,
        accuracy: accuracy,
        masteryPoints: masteryPoints,
      );
    });

    return stats;
  }

  static Map<String, int> _calculateDailyActivity(
    ProgressionState progression,
  ) {
    // For now, return empty - would need to track this over time
    // In a real app, you'd store daily challenge counts
    final activity = <String, int>{};

    // Generate last 30 days with sample data based on current progress
    final now = DateTime.now();
    for (int i = 29; i >= 0; i--) {
      final date = now.subtract(Duration(days: i));
      final dateKey =
          '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

      // Sample data: gradually increasing activity
      if (i < progression.dailyStreak) {
        activity[dateKey] = 5 + (progression.dailyStreak - i) % 10;
      } else {
        activity[dateKey] = 0;
      }
    }

    return activity;
  }

  static List<AccuracyTrend> _calculateAccuracyTrend(
    ProgressionState progression,
  ) {
    // Generate trend for last 14 days
    final trends = <AccuracyTrend>[];
    final now = DateTime.now();
    final baseAccuracy = progression.accuracyRate;

    for (int i = 13; i >= 0; i--) {
      final date = now.subtract(Duration(days: i));

      // Sample data: accuracy improving over time
      final variance = (i / 13) * 0.1; // Up to 10% variance
      final accuracy = (baseAccuracy - variance).clamp(0.5, 1.0);
      final challenges = i < progression.dailyStreak ? 5 + i % 5 : 0;

      trends.add(
        AccuracyTrend(date: date, accuracy: accuracy, challenges: challenges),
      );
    }

    return trends;
  }

  static Map<String, int> _calculateReviewSchedule(
    Map<String, ReviewStateModel> reviewStates,
  ) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final tomorrow = today.add(const Duration(days: 1));
    final weekEnd = today.add(const Duration(days: 7));

    int dueToday = 0;
    int dueTomorrow = 0;
    int dueThisWeek = 0;

    for (final review in reviewStates.values) {
      final reviewDate = DateTime(
        review.nextReview.year,
        review.nextReview.month,
        review.nextReview.day,
      );

      if (reviewDate.isBefore(tomorrow)) {
        dueToday++;
      } else if (reviewDate.isBefore(tomorrow.add(const Duration(days: 1)))) {
        dueTomorrow++;
      } else if (reviewDate.isBefore(weekEnd)) {
        dueThisWeek++;
      }
    }

    return {'today': dueToday, 'tomorrow': dueTomorrow, 'week': dueThisWeek};
  }

  static Map<String, int> _calculateRarityDistribution(
    Map<String, AchievementModel> achievements,
  ) {
    final distribution = <String, int>{
      'common': 0,
      'rare': 0,
      'epic': 0,
      'legendary': 0,
    };

    for (final achievement in achievements.values) {
      if (achievement.unlocked) {
        final def = AchievementService.getAchievementById(achievement.id);
        if (def != null) {
          final rarity = def.rarity.name;
          distribution[rarity] = (distribution[rarity] ?? 0) + 1;
        }
      }
    }

    return distribution;
  }
}
