import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/user_preferences_model.dart';
import '../../data/repositories/user_preferences_repository.dart';
import '../../domain/services/notification_service.dart';
import 'data_providers.dart';

class UserPreferencesNotifier extends Notifier<UserPreferencesModel> {
  late final UserPreferencesRepository _repository;

  @override
  UserPreferencesModel build() {
    _repository = ref.watch(userPreferencesRepositoryProvider);
    _loadFromDatabase();
    return const UserPreferencesModel();
  }

  Future<void> _loadFromDatabase() async {
    final loaded = await _repository.load();
    state = loaded;
  }

  // Update user name
  Future<void> setUserName(String name) async {
    final newState = state.copyWith(userName: name.isEmpty ? null : name);
    state = newState;
    await _repository.save(newState);
  }

  // Toggle haptics
  Future<void> toggleHaptics(bool enabled) async {
    final newState = state.copyWith(hapticsEnabled: enabled);
    state = newState;
    await _repository.save(newState);
  }

  // Toggle sound
  Future<void> toggleSound(bool enabled) async {
    final newState = state.copyWith(soundEnabled: enabled);
    state = newState;
    await _repository.save(newState);
  }

  // Toggle daily reminders
  Future<void> toggleDailyReminders(bool enabled) async {
    final newState = state.copyWith(dailyReminders: enabled);
    state = newState;
    await _repository.save(newState);

    // Schedule or cancel notifications based on the toggle
    final notificationService = NotificationService();
    if (enabled) {
      // Request permissions first
      final granted = await notificationService.requestPermissions();
      if (granted) {
        await notificationService.scheduleDailyReminder();
      }
    } else {
      await notificationService.cancelAllReminders();
    }
  }

  // Complete onboarding
  Future<void> completeOnboarding() async {
    final newState = state.copyWith(hasCompletedOnboarding: true);
    state = newState;
    await _repository.save(newState);
  }

  // Clear all preferences
  Future<void> clear() async {
    await _repository.clear();
    state = const UserPreferencesModel();
  }
}

// Repository provider
final userPreferencesRepositoryProvider = Provider<UserPreferencesRepository>((
  ref,
) {
  final dbSource = ref.watch(localDbSourceProvider);
  return UserPreferencesRepository(dbSource);
});

// Preferences provider
final userPreferencesProvider =
    NotifierProvider<UserPreferencesNotifier, UserPreferencesModel>(
      UserPreferencesNotifier.new,
    );
