import 'dart:math';

import '../../data/models/fidel_set.dart';
import '../../data/models/phrase_item.dart';
import '../../data/models/vocab_item.dart';
import '../entities/challenge.dart';
import '../enums/challenge_type.dart';

class ChallengeGenerator {
  final Random _random = Random();

  // Generate a set of challenges for a floor
  List<Challenge> generateFloorChallenges({
    required List<VocabItem> vocab,
    required List<PhraseItem> phrases,
    required List<FidelSet> fidel,
    required int challengeCount,
    required int maxDifficulty,
    List<String>? priorityItemIds, // SM-2 due items
  }) {
    final challenges = <Challenge>[];
    final usedItemIds = <String>{};

    // First, create challenges from priority items (SM-2 due)
    if (priorityItemIds != null && priorityItemIds.isNotEmpty) {
      for (final itemId in priorityItemIds.take(challengeCount)) {
        final challenge = _createChallengeForItem(
          itemId: itemId,
          vocab: vocab,
          phrases: phrases,
          fidel: fidel,
        );
        if (challenge != null) {
          challenges.add(challenge);
          usedItemIds.add(itemId);
        }
      }
    }

    // Fill remaining slots with random items at appropriate difficulty
    while (challenges.length < challengeCount) {
      final challenge = _generateRandomChallenge(
        vocab: vocab,
        phrases: phrases,
        fidel: fidel,
        maxDifficulty: maxDifficulty,
        excludeIds: usedItemIds,
      );

      if (challenge != null) {
        challenges.add(challenge);
        usedItemIds.add(challenge.itemId);
      }
    }

    // Shuffle to avoid predictable patterns
    challenges.shuffle(_random);

    return challenges;
  }

  // Generate a random challenge
  Challenge? _generateRandomChallenge({
    required List<VocabItem> vocab,
    required List<PhraseItem> phrases,
    required List<FidelSet> fidel,
    required int maxDifficulty,
    required Set<String> excludeIds,
  }) {
    // Pick a random source type
    final sourceType = _random.nextInt(3); // 0=vocab, 1=phrase, 2=fidel

    if (sourceType == 0 || sourceType == 1) {
      // Vocab or phrase challenge
      final List<dynamic> items = sourceType == 0 ? vocab : phrases;
      final eligible = items
          .where(
            (item) =>
                item.difficultyLevel <= maxDifficulty &&
                !excludeIds.contains(_getItemId(item)),
          )
          .toList();

      if (eligible.isEmpty) return null;

      final item = eligible[_random.nextInt(eligible.length)];
      return _createLanguageItemChallenge(item, vocab, phrases);
    } else {
      // Fidel challenge
      if (fidel.isEmpty) return null;

      final fidelSet = fidel[_random.nextInt(fidel.length)];
      return _createFidelChallenge(fidelSet);
    }
  }

  // Create challenge for a specific item ID
  Challenge? _createChallengeForItem({
    required String itemId,
    required List<VocabItem> vocab,
    required List<PhraseItem> phrases,
    required List<FidelSet> fidel,
  }) {
    // Try to find in vocab
    final vocabItem = vocab.cast<VocabItem?>().firstWhere(
      (v) => _getItemId(v!) == itemId,
      orElse: () => null,
    );
    if (vocabItem != null) {
      return _createLanguageItemChallenge(vocabItem, vocab, phrases);
    }

    // Try to find in phrases
    final phraseItem = phrases.cast<PhraseItem?>().firstWhere(
      (p) => _getItemId(p!) == itemId,
      orElse: () => null,
    );
    if (phraseItem != null) {
      return _createLanguageItemChallenge(phraseItem, vocab, phrases);
    }

    // Try to find in fidel (itemId format: "base_sound" e.g., "ቀ_qi")
    if (itemId.contains('_')) {
      final parts = itemId.split('_');
      final base = parts[0];
      final fidelSet = fidel.cast<FidelSet?>().firstWhere(
        (f) => f!.base == base,
        orElse: () => null,
      );
      if (fidelSet != null) {
        return _createFidelChallenge(fidelSet, targetSound: parts[1]);
      }
    }

    return null;
  }

  // Create challenge from vocab or phrase item
  Challenge _createLanguageItemChallenge(
    dynamic item, // VocabItem or PhraseItem
    List<VocabItem> vocab,
    List<PhraseItem> phrases,
  ) {
    // Randomly pick challenge type
    final types = [
      ChallengeType.meaningMatch,
      ChallengeType.reverseTranslation,
      ChallengeType.romanizationMatch,
    ];
    final type = types[_random.nextInt(types.length)];

    switch (type) {
      case ChallengeType.meaningMatch:
        return _createMeaningMatchChallenge(item, vocab, phrases);
      case ChallengeType.reverseTranslation:
        return _createReverseTranslationChallenge(item, vocab, phrases);
      case ChallengeType.romanizationMatch:
        return _createRomanizationChallenge(item, vocab, phrases);
      default:
        return _createMeaningMatchChallenge(item, vocab, phrases);
    }
  }

  // Meaning Match: "What does ነገ mean?"
  Challenge _createMeaningMatchChallenge(
    dynamic item,
    List<VocabItem> vocab,
    List<PhraseItem> phrases,
  ) {
    final distractors = _getDistractors(item, vocab, phrases, count: 2);

    final choices = [
      Choice(id: 'correct', text: item.english, correct: true),
      ...distractors.map(
        (d) => Choice(id: d.english, text: d.english, correct: false),
      ),
    ]..shuffle(_random);

    return Challenge(
      id: 'chal_${_generateId()}',
      type: ChallengeType.meaningMatch,
      itemId: _getItemId(item),
      itemType: item is VocabItem ? 'vocab' : 'phrase',
      prompt: 'What does this mean?',
      displayText: item.amharic,
      choices: choices,
      correctChoiceId: 'correct',
      difficultyLevel: item.difficultyLevel,
    );
  }

  // Reverse Translation: "How do you say 'Tomorrow' in Amharic?"
  Challenge _createReverseTranslationChallenge(
    dynamic item,
    List<VocabItem> vocab,
    List<PhraseItem> phrases,
  ) {
    final distractors = _getDistractors(item, vocab, phrases, count: 2);

    final choices = [
      Choice(id: 'correct', text: item.amharic, correct: true),
      ...distractors.map(
        (d) => Choice(id: d.amharic, text: d.amharic, correct: false),
      ),
    ]..shuffle(_random);

    return Challenge(
      id: 'chal_${_generateId()}',
      type: ChallengeType.reverseTranslation,
      itemId: _getItemId(item),
      itemType: item is VocabItem ? 'vocab' : 'phrase',
      prompt: 'How do you say "${item.english}" in Amharic?',
      displayText: item.english,
      choices: choices,
      correctChoiceId: 'correct',
      difficultyLevel: item.difficultyLevel,
    );
  }

  // Romanization Match: "Select the correct romanization"
  Challenge _createRomanizationChallenge(
    dynamic item,
    List<VocabItem> vocab,
    List<PhraseItem> phrases,
  ) {
    final distractors = _getDistractors(item, vocab, phrases, count: 2);

    final choices = [
      Choice(id: 'correct', text: item.romanization, correct: true),
      ...distractors.map(
        (d) => Choice(id: d.romanization, text: d.romanization, correct: false),
      ),
    ]..shuffle(_random);

    return Challenge(
      id: 'chal_${_generateId()}',
      type: ChallengeType.romanizationMatch,
      itemId: _getItemId(item),
      itemType: item is VocabItem ? 'vocab' : 'phrase',
      prompt: 'Select the correct romanization',
      displayText: item.amharic,
      choices: choices,
      correctChoiceId: 'correct',
      difficultyLevel: item.difficultyLevel,
    );
  }

  // Create fidel challenge
  Challenge _createFidelChallenge(FidelSet fidelSet, {String? targetSound}) {
    final target = targetSound != null
        ? fidelSet.variations.firstWhere((v) => v.sound == targetSound)
        : fidelSet.variations[_random.nextInt(fidelSet.variations.length)];

    // Get 2 other variations as distractors
    final distractors =
        fidelSet.variations.where((v) => v.sound != target.sound).toList()
          ..shuffle(_random);

    final choices = [
      Choice(id: 'correct', text: target.fidel, correct: true),
      ...distractors
          .take(2)
          .map((d) => Choice(id: d.sound, text: d.fidel, correct: false)),
    ]..shuffle(_random);

    return Challenge(
      id: 'chal_${_generateId()}',
      type: ChallengeType.fidelVariation,
      itemId: '${fidelSet.base}_${target.sound}',
      itemType: 'fidel',
      prompt: 'Which character makes the "${target.sound}" sound?',
      displayText: target.sound,
      choices: choices,
      correctChoiceId: 'correct',
      difficultyLevel: 1,
    );
  }

  // Helper: Get distractors from same category/difficulty
  List<dynamic> _getDistractors(
    dynamic item,
    List<VocabItem> vocab,
    List<PhraseItem> phrases, {
    required int count,
  }) {
    final List<dynamic> allItems = [...vocab, ...phrases];
    final sameCategory = allItems
        .where(
          (i) =>
              i.category == item.category && _getItemId(i) != _getItemId(item),
        )
        .toList();

    if (sameCategory.length >= count) {
      sameCategory.shuffle(_random);
      return sameCategory.take(count).toList();
    }

    // Fallback: same difficulty
    final sameDifficulty =
        allItems
            .where(
              (i) =>
                  i.difficultyLevel == item.difficultyLevel &&
                  _getItemId(i) != _getItemId(item),
            )
            .toList()
          ..shuffle(_random);

    return sameDifficulty.take(count).toList();
  }

  // Helper: Generate unique ID
  String _generateId() => DateTime.now().millisecondsSinceEpoch.toString();

  // Helper: Get consistent item ID
  String _getItemId(dynamic item) {
    return '${item.category}_${item.orderIndex}';
  }
}
