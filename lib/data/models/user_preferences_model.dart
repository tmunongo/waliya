import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';

part 'user_preferences_model.freezed.dart';
part 'user_preferences_model.g.dart';

@HiveType(typeId: 2)
@freezed
class UserPreferencesModel with _$UserPreferencesModel {
  const factory UserPreferencesModel({
    @HiveField(0) String? userName,
    @HiveField(1) @Default(true) bool hapticsEnabled,
    @HiveField(2) @Default(true) bool soundEnabled,
    @HiveField(3) @Default(false) bool dailyReminders,
    @HiveField(4, defaultValue: false)
    @Default(false)
    bool hasCompletedOnboarding,
  }) = _UserPreferencesModel;

  factory UserPreferencesModel.fromJson(Map<String, dynamic> json) =>
      _$UserPreferencesModelFromJson(json);
}
