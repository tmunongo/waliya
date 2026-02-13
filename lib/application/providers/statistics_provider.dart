import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/statistics.dart';
import '../../domain/services/statistics_service.dart';
import 'achievement_provider.dart';
import 'progression_provider.dart';
import 'review_state_provider.dart';

final statisticsProvider = Provider<AppStatistics>((ref) {
  final progression = ref.watch(progressionProvider);
  final achievements = ref.watch(achievementProvider);
  final reviewStates = ref.watch(reviewStateProvider);

  return StatisticsService.calculateStatistics(
    progression: progression,
    achievements: achievements,
    reviewStates: reviewStates,
  );
});
