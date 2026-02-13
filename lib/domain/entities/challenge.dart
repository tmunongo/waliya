import 'package:freezed_annotation/freezed_annotation.dart';
import '../enums/challenge_type.dart';

part 'challenge.freezed.dart';

@freezed
class Challenge with _$Challenge {
  const factory Challenge({
    required String id,
    required ChallengeType type,
    required String itemId,           // references vocab/phrase/fidel item
    required String itemType,         // 'vocab', 'phrase', or 'fidel'
    required String prompt,           // "What does this mean?"
    required String displayText,      // The Amharic text to show
    required List<Choice> choices,
    required String correctChoiceId,
    required int difficultyLevel,
  }) = _Challenge;
}

@freezed
class Choice with _$Choice {
  const factory Choice({
    required String id,
    required String text,
    required bool correct,
  }) = _Choice;
}