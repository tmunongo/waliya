import '../../data/models/achievement_model.dart';
import '../entities/achievement.dart';

class AchievementService {
  // Define all achievements
  static final List<Achievement> allAchievements = [
    // Floor Achievements
    const Achievement(
      id: 'first_floor',
      title: 'First Steps',
      description: 'Complete your first floor',
      category: AchievementCategory.floors,
      rarity: AchievementRarity.common,
      targetValue: 1,
      icon: '🏃',
    ),
    const Achievement(
      id: 'floor_5',
      title: 'Rising Up',
      description: 'Reach floor 5',
      category: AchievementCategory.floors,
      rarity: AchievementRarity.common,
      targetValue: 5,
      icon: '⬆️',
    ),
    const Achievement(
      id: 'floor_10',
      title: 'Halfway There',
      description: 'Reach floor 10',
      category: AchievementCategory.floors,
      rarity: AchievementRarity.rare,
      targetValue: 10,
      icon: '🎯',
    ),
    const Achievement(
      id: 'floor_20',
      title: 'Tower Master',
      description: 'Reach floor 20',
      category: AchievementCategory.floors,
      rarity: AchievementRarity.epic,
      targetValue: 20,
      icon: '🏰',
    ),
    const Achievement(
      id: 'floor_50',
      title: 'Legendary Climber',
      description: 'Reach floor 50',
      category: AchievementCategory.floors,
      rarity: AchievementRarity.legendary,
      targetValue: 50,
      icon: '👑',
    ),

    // Streak Achievements
    const Achievement(
      id: 'streak_3',
      title: 'Committed',
      description: 'Maintain a 3-day streak',
      category: AchievementCategory.streaks,
      rarity: AchievementRarity.common,
      targetValue: 3,
      icon: '🔥',
    ),
    const Achievement(
      id: 'streak_7',
      title: 'Weekly Warrior',
      description: 'Maintain a 7-day streak',
      category: AchievementCategory.streaks,
      rarity: AchievementRarity.rare,
      targetValue: 7,
      icon: '⚡',
    ),
    const Achievement(
      id: 'streak_30',
      title: 'Dedication',
      description: 'Maintain a 30-day streak',
      category: AchievementCategory.streaks,
      rarity: AchievementRarity.epic,
      targetValue: 30,
      icon: '💎',
    ),
    const Achievement(
      id: 'streak_100',
      title: 'Unstoppable',
      description: 'Maintain a 100-day streak',
      category: AchievementCategory.streaks,
      rarity: AchievementRarity.legendary,
      targetValue: 100,
      icon: '🌟',
    ),

    // Perfect Floor Achievements
    const Achievement(
      id: 'perfect_1',
      title: 'Perfectionist',
      description: 'Complete a perfect floor',
      category: AchievementCategory.accuracy,
      rarity: AchievementRarity.common,
      targetValue: 1,
      icon: '✨',
    ),
    const Achievement(
      id: 'perfect_5',
      title: 'Flawless Five',
      description: 'Complete 5 perfect floors',
      category: AchievementCategory.accuracy,
      rarity: AchievementRarity.rare,
      targetValue: 5,
      icon: '💫',
    ),
    const Achievement(
      id: 'perfect_10',
      title: 'Perfect Ten',
      description: 'Complete 10 perfect floors',
      category: AchievementCategory.accuracy,
      rarity: AchievementRarity.epic,
      targetValue: 10,
      icon: '⭐',
    ),
    const Achievement(
      id: 'perfect_50',
      title: 'Immaculate',
      description: 'Complete 50 perfect floors',
      category: AchievementCategory.accuracy,
      rarity: AchievementRarity.legendary,
      targetValue: 50,
      icon: '🏆',
    ),

    // Challenge Completion Achievements
    const Achievement(
      id: 'challenges_50',
      title: 'Getting Started',
      description: 'Complete 50 challenges',
      category: AchievementCategory.challenges,
      rarity: AchievementRarity.common,
      targetValue: 50,
      icon: '📝',
    ),
    const Achievement(
      id: 'challenges_100',
      title: 'Centurion',
      description: 'Complete 100 challenges',
      category: AchievementCategory.challenges,
      rarity: AchievementRarity.common,
      targetValue: 100,
      icon: '📚',
    ),
    const Achievement(
      id: 'challenges_500',
      title: 'Scholar',
      description: 'Complete 500 challenges',
      category: AchievementCategory.challenges,
      rarity: AchievementRarity.rare,
      targetValue: 500,
      icon: '🎓',
    ),
    const Achievement(
      id: 'challenges_1000',
      title: 'Master Linguist',
      description: 'Complete 1000 challenges',
      category: AchievementCategory.challenges,
      rarity: AchievementRarity.epic,
      targetValue: 1000,
      icon: '📖',
    ),

    // Accuracy Achievements
    const Achievement(
      id: 'accuracy_80',
      title: 'Solid Performance',
      description: 'Maintain 80% overall accuracy with 50+ challenges',
      category: AchievementCategory.accuracy,
      rarity: AchievementRarity.common,
      targetValue: 80,
      icon: '🎯',
    ),
    const Achievement(
      id: 'accuracy_90',
      title: 'Excellence',
      description: 'Maintain 90% overall accuracy with 100+ challenges',
      category: AchievementCategory.accuracy,
      rarity: AchievementRarity.rare,
      targetValue: 90,
      icon: '🌟',
    ),
    const Achievement(
      id: 'accuracy_95',
      title: 'Near Perfect',
      description: 'Maintain 95% overall accuracy with 200+ challenges',
      category: AchievementCategory.accuracy,
      rarity: AchievementRarity.epic,
      targetValue: 95,
      icon: '💯',
    ),

    // Special Achievements
    const Achievement(
      id: 'speed_demon',
      title: 'Speed Demon',
      description: 'Answer 10 challenges in under 2 seconds each',
      category: AchievementCategory.speed,
      rarity: AchievementRarity.rare,
      targetValue: 10,
      icon: '⚡',
      hidden: true,
    ),
    const Achievement(
      id: 'comeback',
      title: 'Comeback Kid',
      description: 'Complete a floor with only 1 integrity remaining',
      category: AchievementCategory.special,
      rarity: AchievementRarity.rare,
      targetValue: 1,
      icon: '💪',
      hidden: true,
    ),
    const Achievement(
      id: 'night_owl',
      title: 'Night Owl',
      description: 'Complete a floor between midnight and 5 AM',
      category: AchievementCategory.special,
      rarity: AchievementRarity.rare,
      targetValue: 1,
      icon: '🦉',
      hidden: true,
    ),
    const Achievement(
      id: 'early_bird',
      title: 'Early Bird',
      description: 'Complete a floor between 5 AM and 7 AM',
      category: AchievementCategory.special,
      rarity: AchievementRarity.rare,
      targetValue: 1,
      icon: '🐦',
      hidden: true,
    ),
  ];

  // Check which achievements were just unlocked
  static List<Achievement> checkAchievements({
    required Map<String, AchievementModel> currentAchievements,
    required int highestFloor,
    required int dailyStreak,
    required int perfectFloorsCount,
    required int totalChallenges,
    required double accuracyRate,
    required int fastAnswerCount,
    required bool isComeback,
    required DateTime completionTime,
  }) {
    final newlyUnlocked = <Achievement>[];

    for (final achievement in allAchievements) {
      final current = currentAchievements[achievement.id];

      // Skip if already unlocked
      if (current?.unlocked ?? false) continue;

      bool shouldUnlock = false;

      switch (achievement.id) {
        // Floor achievements
        case 'first_floor':
        case 'floor_5':
        case 'floor_10':
        case 'floor_20':
        case 'floor_50':
          shouldUnlock = highestFloor >= achievement.targetValue;
          break;

        // Streak achievements
        case 'streak_3':
        case 'streak_7':
        case 'streak_30':
        case 'streak_100':
          shouldUnlock = dailyStreak >= achievement.targetValue;
          break;

        // Perfect floor achievements
        case 'perfect_1':
        case 'perfect_5':
        case 'perfect_10':
        case 'perfect_50':
          shouldUnlock = perfectFloorsCount >= achievement.targetValue;
          break;

        // Challenge completion achievements
        case 'challenges_50':
        case 'challenges_100':
        case 'challenges_500':
        case 'challenges_1000':
          shouldUnlock = totalChallenges >= achievement.targetValue;
          break;

        // Accuracy achievements
        case 'accuracy_80':
          shouldUnlock =
              totalChallenges >= 50 &&
              (accuracyRate * 100) >= achievement.targetValue;
          break;
        case 'accuracy_90':
          shouldUnlock =
              totalChallenges >= 100 &&
              (accuracyRate * 100) >= achievement.targetValue;
          break;
        case 'accuracy_95':
          shouldUnlock =
              totalChallenges >= 200 &&
              (accuracyRate * 100) >= achievement.targetValue;
          break;

        // Special achievements
        case 'speed_demon':
          shouldUnlock = fastAnswerCount >= achievement.targetValue;
          break;

        case 'comeback':
          shouldUnlock = isComeback;
          break;

        case 'night_owl':
          final hour = completionTime.hour;
          shouldUnlock = hour >= 0 && hour < 5;
          break;

        case 'early_bird':
          final hour = completionTime.hour;
          shouldUnlock = hour >= 5 && hour < 7;
          break;
      }

      if (shouldUnlock) {
        newlyUnlocked.add(achievement);
      }
    }

    return newlyUnlocked;
  }

  // Get achievement by ID
  static Achievement? getAchievementById(String id) {
    try {
      return allAchievements.firstWhere((a) => a.id == id);
    } catch (e) {
      return null;
    }
  }

  // Get achievements by category
  static List<Achievement> getAchievementsByCategory(
    AchievementCategory category,
  ) {
    return allAchievements.where((a) => a.category == category).toList();
  }

  // Get achievements by rarity
  static List<Achievement> getAchievementsByRarity(AchievementRarity rarity) {
    return allAchievements.where((a) => a.rarity == rarity).toList();
  }
}
