import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';

part 'achievement_model.freezed.dart';
part 'achievement_model.g.dart';

@HiveType(typeId: 3)
@freezed
class AchievementModel with _$AchievementModel {
  const factory AchievementModel({
    @HiveField(0) required String id,
    @HiveField(1) required bool unlocked,
    @HiveField(2) DateTime? unlockedAt,
    @HiveField(3) @Default(0) int progress,
  }) = _AchievementModel;

  factory AchievementModel.fromJson(Map<String, dynamic> json) =>
      _$AchievementModelFromJson(json);
}
