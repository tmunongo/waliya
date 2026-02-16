import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';

part 'fidel_progress_model.freezed.dart';
part 'fidel_progress_model.g.dart';

@HiveType(typeId: 4)
@freezed
class FidelProgressModel with _$FidelProgressModel {
  const factory FidelProgressModel({
    @HiveField(0) required String fidelBase,
    @HiveField(1) @Default(0) int practiceCount,
    @HiveField(2) @Default(0) int correctCount,
    @HiveField(3) @Default(0) int totalChallenges,
    @HiveField(4) @Default(0.0) double masteryLevel, // 0.0 to 1.0
    @HiveField(5) DateTime? lastPracticed,
    @HiveField(6) @Default(false) bool unlocked,
  }) = _FidelProgressModel;

  factory FidelProgressModel.fromJson(Map<String, dynamic> json) =>
      _$FidelProgressModelFromJson(json);
}
