import '../data_sources/local_db_source.dart';
import '../models/user_preferences_model.dart';

class UserPreferencesRepository {
  final LocalDbSource _dbSource;

  UserPreferencesRepository(this._dbSource);

  // Load preferences
  Future<UserPreferencesModel> load() async {
    final prefs = _dbSource.getPreferences();
    return prefs ?? const UserPreferencesModel();
  }

  // Save preferences
  Future<void> save(UserPreferencesModel preferences) async {
    await _dbSource.savePreferences(preferences);
  }

  // Clear preferences
  Future<void> clear() async {
    await _dbSource.clearPreferences();
  }
}
