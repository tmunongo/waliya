import 'package:freezed_annotation/freezed_annotation.dart';

part 'achievement.freezed.dart';

enum AchievementCategory {
  floors,
  streaks,
  accuracy,
  challenges,
  mastery,
  speed,
  special,
}

enum AchievementRarity { common, rare, epic, legendary }

@freezed
class Achievement with _$Achievement {
  const factory Achievement({
    required String id,
    required String title,
    required String description,
    required AchievementCategory category,
    required AchievementRarity rarity,
    required int targetValue,
    required String icon,
    bool? hidden, // Hidden until unlocked
  }) = _Achievement;
}

extension AchievementCategoryExtension on AchievementCategory {
  String get displayName {
    switch (this) {
      case AchievementCategory.floors:
        return 'Floors';
      case AchievementCategory.streaks:
        return 'Streaks';
      case AchievementCategory.accuracy:
        return 'Accuracy';
      case AchievementCategory.challenges:
        return 'Challenges';
      case AchievementCategory.mastery:
        return 'Mastery';
      case AchievementCategory.speed:
        return 'Speed';
      case AchievementCategory.special:
        return 'Special';
    }
  }
}

extension AchievementRarityExtension on AchievementRarity {
  String get displayName {
    switch (this) {
      case AchievementRarity.common:
        return 'Common';
      case AchievementRarity.rare:
        return 'Rare';
      case AchievementRarity.epic:
        return 'Epic';
      case AchievementRarity.legendary:
        return 'Legendary';
    }
  }
}
