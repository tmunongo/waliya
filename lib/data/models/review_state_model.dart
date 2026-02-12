import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';

part 'review_state_model.freezed.dart';
part 'review_state_model.g.dart';

@freezed
class ReviewStateModel with _$ReviewStateModel {
  @HiveType(typeId: 0)
  const factory ReviewStateModel({
    @HiveField(0) required String itemId,
    @HiveField(1) @Default(1) int interval,
    @HiveField(2) @Default(0) int repetitions,
    @HiveField(3) @Default(2.5) double easiness,
    @HiveField(4) required DateTime nextReview,
    @HiveField(5) DateTime? lastReviewed,
  }) = _ReviewStateModel;

  factory ReviewStateModel.fromJson(Map<String, dynamic> json) =>
      _$ReviewStateModelFromJson(json);

  // Initial state for new items
  factory ReviewStateModel.initial(String itemId) {
    return ReviewStateModel(
      itemId: itemId,
      interval: 1,
      repetitions: 0,
      easiness: 2.5,
      nextReview: DateTime.now(),
      lastReviewed: null,
    );
  }
}
