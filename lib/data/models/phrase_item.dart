import 'package:freezed_annotation/freezed_annotation.dart';

part 'phrase_item.freezed.dart';
part 'phrase_item.g.dart';

@freezed
class PhraseItem with _$PhraseItem {
  const factory PhraseItem({
    required String amharic,
    required String romanization,
    required String english,
    required int difficultyLevel,
    required String category,
    required int orderIndex,
    Map<String, String>? conjugations,
  }) = _PhraseItem;

  factory PhraseItem.fromJson(Map<String, dynamic> json) =>
      _$PhraseItemFromJson(json);
}
