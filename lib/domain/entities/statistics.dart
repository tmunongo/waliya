import 'package:freezed_annotation/freezed_annotation.dart';

part 'statistics.freezed.dart';

@freezed
class AppStatistics with _$AppStatistics {
  const factory AppStatistics({
    required int totalChallenges,
    required int totalCorrect,
    required int totalIncorrect,
    required double overallAccuracy,
    required int totalFloors,
    required int perfectFloors,
    required int currentStreak,
    required int longestStreak,
    required Duration totalTimePlayed,
    required Map<String, CategoryStats> categoryStats,
    required Map<String, int> dailyActivity, // Date string -> challenge count
    required List<AccuracyTrend> accuracyTrend,
    required int itemsDueToday,
    required int itemsDueTomorrow,
    required int itemsDueThisWeek,
    required Map<String, int> rarityUnlocked, // Achievement rarity counts
    @Default(0) int fidelMastered,
    @Default(0) int fidelPracticed,
    @Default(0) int totalFidel,
  }) = _AppStatistics;
}

@freezed
class CategoryStats with _$CategoryStats {
  const factory CategoryStats({
    required String category,
    required int challenges,
    required int correct,
    required double accuracy,
    required int masteryPoints,
  }) = _CategoryStats;
}

@freezed
class AccuracyTrend with _$AccuracyTrend {
  const factory AccuracyTrend({
    required DateTime date,
    required double accuracy,
    required int challenges,
  }) = _AccuracyTrend;
}
