enum ChallengeType {
  meaningMatch,        // "What does ነገ mean?"
  reverseTranslation,  // "How do you say 'Tomorrow' in Amharic?"
  soundRecognition,    // "Which fidel makes the 'qi' sound?"
  romanizationMatch,   // "Select the correct romanization"
  fidelVariation,      // "Which variation of ቀ represents 'qē'?"
}

extension ChallengeTypeExtension on ChallengeType {
  String get displayName {
    switch (this) {
      case ChallengeType.meaningMatch:
        return 'Meaning Match';
      case ChallengeType.reverseTranslation:
        return 'Translation';
      case ChallengeType.soundRecognition:
        return 'Sound Recognition';
      case ChallengeType.romanizationMatch:
        return 'Romanization';
      case ChallengeType.fidelVariation:
        return 'Fidel Variation';
    }
  }
}