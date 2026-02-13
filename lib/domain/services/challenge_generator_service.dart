import '../entities/challenge.dart';
import '../enums/challenge_type.dart';

class ChallengeGeneratorService {
  Future<List<Challenge>> generateChallenges(int floorNumber, int count) async {
    // Mock data for now
    // In a real app, this would query a database of Items (Fidel, Vocab, Phrases)
    // and generate challenges based on SRS algorithms and difficulty.

    final List<Challenge> mockChallenges = [
      Challenge(
        id: 'c1',
        type: ChallengeType.meaningMatch,
        itemId: 'vocab_tomorrow',
        itemType: 'vocab',
        prompt: 'What does this mean?',
        displayText: 'ነገ',
        choices: [
          const Choice(id: 'ch1', text: 'Tomorrow', correct: true),
          const Choice(id: 'ch2', text: 'Today', correct: false),
          const Choice(id: 'ch3', text: 'Yesterday', correct: false),
          const Choice(id: 'ch4', text: 'Now', correct: false),
        ],
        correctChoiceId: 'ch1',
        difficultyLevel: 1,
      ),
      Challenge(
        id: 'c2',
        type: ChallengeType.soundRecognition,
        itemId: 'fidel_ha',
        itemType: 'fidel',
        prompt: 'Which fidel represents the sound "ha"?',
        displayText: 'ha',
        choices: [
          const Choice(id: 'ch5', text: 'ሀ', correct: true),
          const Choice(id: 'ch6', text: 'ለ', correct: false),
          const Choice(
            id: 'ch7',
            text: 'ሐ',
            correct: false,
          ), // Similar sound, but distinct character
          const Choice(id: 'ch8', text: 'መ', correct: false),
        ],
        correctChoiceId: 'ch5',
        difficultyLevel: 1,
      ),
      Challenge(
        id: 'c3',
        type: ChallengeType.meaningMatch,
        itemId: 'vocab_house',
        itemType: 'vocab',
        prompt: 'Select the correct meaning',
        displayText: 'ቤት',
        choices: [
          const Choice(id: 'ch9', text: 'Car', correct: false),
          const Choice(id: 'ch10', text: 'House', correct: true),
          const Choice(id: 'ch11', text: 'Tree', correct: false),
          const Choice(id: 'ch12', text: 'Road', correct: false),
        ],
        correctChoiceId: 'ch10',
        difficultyLevel: 1,
      ),
      Challenge(
        id: 'c4',
        type: ChallengeType.romanizationMatch,
        itemId: 'fidel_le',
        itemType: 'fidel',
        prompt: 'How is this pronounced?',
        displayText: 'ለ',
        choices: [
          const Choice(id: 'ch13', text: 'le', correct: true),
          const Choice(id: 'ch14', text: 'la', correct: false),
          const Choice(id: 'ch15', text: 'li', correct: false),
          const Choice(id: 'ch16', text: 'lu', correct: false),
        ],
        correctChoiceId: 'ch13',
        difficultyLevel: 1,
      ),
      Challenge(
        id: 'c5',
        type: ChallengeType.reverseTranslation,
        itemId: 'vocab_hello',
        itemType: 'phrase',
        prompt: 'How do you say "Hello"?',
        displayText: 'Hello',
        choices: [
          const Choice(id: 'ch17', text: 'ሰላም (Selam)', correct: true),
          const Choice(id: 'ch18', text: 'ቻው (Chaw)', correct: false),
          const Choice(
            id: 'ch19',
            text: 'አመሰግናለሁ (Ameseginalehu)',
            correct: false,
          ),
          const Choice(id: 'ch20', text: 'ይቅርታ (Yikirta)', correct: false),
        ],
        correctChoiceId: 'ch17',
        difficultyLevel: 1,
      ),
    ];

    // Return a subset or loop if count > mockChallenges.length
    if (count <= mockChallenges.length) {
      return mockChallenges.take(count).toList();
    } else {
      // Logic to generate more or repeat for now
      final List<Challenge> extended = [];
      for (int i = 0; i < count; i++) {
        var original = mockChallenges[i % mockChallenges.length];
        // Ensure unique IDs even if repeated
        extended.add(original.copyWith(id: '${original.id}_$i'));
      }
      return extended;
    }
  }
}
