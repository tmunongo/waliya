import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';

part 'progression_state_model.freezed.dart';
part 'progression_state_model.g.dart';

@HiveType(typeId: 1)
@freezed
class ProgressionStateModel with _$ProgressionStateModel {
  const factory ProgressionStateModel({
    @HiveField(0) @Default(1) int highestFloorReached,
    @HiveField(1) @Default(1) int currentFloor,
    @HiveField(2) @Default(0) int totalChallengesCompleted,
    @HiveField(3) @Default(0) int totalCorrectAnswers,
    @HiveField(4) @Default(0) int perfectFloorsCount,
    @HiveField(5) @Default(0) int dailyStreak,
    @HiveField(6) DateTime? lastPlayedDate,
    @HiveField(7) @Default({}) Map<String, int> categoryMastery,
  }) = _ProgressionStateModel;

  factory ProgressionStateModel.fromJson(Map<String, dynamic> json) =>
      _$ProgressionStateModelFromJson(json);
}
