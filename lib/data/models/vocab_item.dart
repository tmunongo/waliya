import 'package:freezed_annotation/freezed_annotation.dart';

part 'vocab_item.freezed.dart';
part 'vocab_item.g.dart';

@freezed
class VocabItem with _$VocabItem {
  const factory VocabItem({
    required String amharic,
    required String romanization,
    required String english,
    required int difficultyLevel,
    required String category,
    required int orderIndex,
    Map<String, String>? conjugations,
  }) = _VocabItem;

  factory VocabItem.fromJson(Map<String, dynamic> json) =>
      _$VocabItemFromJson(json);
}
