import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/achievement_model.dart';
import '../../data/repositories/achievement_repository.dart';
import '../../domain/entities/achievement.dart';
import '../../domain/services/achievement_service.dart';
import 'data_providers.dart';

class AchievementNotifier extends Notifier<Map<String, AchievementModel>> {
  late final AchievementRepository _repository;

  @override
  Map<String, AchievementModel> build() {
    _repository = ref.watch(achievementRepositoryProvider);
    _loadFromDatabase();
    return {};
  }

  Future<void> _loadFromDatabase() async {
    final loaded = await _repository.loadAll();
    state = loaded;
  }

  // Unlock an achievement
  Future<void> unlockAchievement(String achievementId) async {
    final achievement = AchievementModel(
      id: achievementId,
      unlocked: true,
      unlockedAt: DateTime.now(),
      progress: 0,
    );

    state = {...state, achievementId: achievement};
    await _repository.save(achievement);
  }

  // Unlock multiple achievements
  Future<void> unlockAchievements(List<Achievement> achievements) async {
    final updates = <String, AchievementModel>{};

    for (final achievement in achievements) {
      updates[achievement.id] = AchievementModel(
        id: achievement.id,
        unlocked: true,
        unlockedAt: DateTime.now(),
        progress: 0,
      );
    }

    state = {...state, ...updates};
    await _repository.saveAll(updates);
  }

  // Check if achievement is unlocked
  bool isUnlocked(String achievementId) {
    return state[achievementId]?.unlocked ?? false;
  }

  // Get unlocked achievements
  List<Achievement> getUnlockedAchievements() {
    return AchievementService.allAchievements
        .where((a) => isUnlocked(a.id))
        .toList();
  }

  // Get locked achievements
  List<Achievement> getLockedAchievements() {
    return AchievementService.allAchievements
        .where((a) => !isUnlocked(a.id) && (a.hidden != true))
        .toList();
  }

  // Get unlock percentage
  double getUnlockPercentage() {
    if (AchievementService.allAchievements.isEmpty) return 0.0;

    final unlockedCount = getUnlockedAchievements().length;
    return unlockedCount / AchievementService.allAchievements.length;
  }

  // Reset all achievements
  Future<void> resetAll() async {
    await _repository.clearAll();
    state = {};
  }
}

// Repository provider
final achievementRepositoryProvider = Provider<AchievementRepository>((ref) {
  final dbSource = ref.watch(localDbSourceProvider);
  return AchievementRepository(dbSource);
});

// Achievement provider
final achievementProvider =
    NotifierProvider<AchievementNotifier, Map<String, AchievementModel>>(
      AchievementNotifier.new,
    );
