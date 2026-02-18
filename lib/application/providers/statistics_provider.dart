import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/review_state_model.dart';
import '../../domain/entities/statistics.dart';
import '../../domain/services/statistics_service.dart';
import 'achievement_provider.dart';
import 'fidel_practice_provider.dart';
import 'progression_provider.dart';
import 'review_state_provider.dart';

final statisticsProvider = Provider<AppStatistics>((ref) {
  final progression = ref.watch(progressionProvider);
  final achievements = ref.watch(achievementProvider);
  final reviewStatesAsync = ref.watch(reviewStateProvider);

  // Handle async state - return default stats if loading or error
  final reviewStates = reviewStatesAsync.when(
    data: (states) => states,
    loading: () => <String, ReviewStateModel>{},
    error: (error, stackTrace) => <String, ReviewStateModel>{},
  );

  final fidelProgress = ref.watch(allFidelProgressProvider);

  return StatisticsService.calculateStatistics(
    progression: progression,
    achievements: achievements,
    reviewStates: reviewStates,
    fidelProgress: fidelProgress,
  );
});
