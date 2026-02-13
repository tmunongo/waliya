import '../data_sources/local_db_source.dart';
import '../models/achievement_model.dart';

class AchievementRepository {
  final LocalDbSource _dbSource;

  AchievementRepository(this._dbSource);

  // Load all achievements
  Future<Map<String, AchievementModel>> loadAll() async {
    return _dbSource.getAllAchievements();
  }

  // Save a single achievement
  Future<void> save(AchievementModel achievement) async {
    await _dbSource.saveAchievement(achievement);
  }

  // Save multiple achievements
  Future<void> saveAll(Map<String, AchievementModel> achievements) async {
    await _dbSource.saveAllAchievements(achievements);
  }

  // Get a specific achievement
  AchievementModel? get(String id) {
    return _dbSource.getAchievement(id);
  }

  // Clear all achievements
  Future<void> clearAll() async {
    await _dbSource.clearAllAchievements();
  }
}
