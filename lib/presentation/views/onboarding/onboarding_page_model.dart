class OnboardingPageModel {
  final String emoji;
  final String title;
  final String description;
  final String? hint;

  const OnboardingPageModel({
    required this.emoji,
    required this.title,
    required this.description,
    this.hint,
  });
}

final onboardingPages = [
  const OnboardingPageModel(
    emoji: '🏰',
    title: 'Welcome to\nTerara Tower',
    description:
        'A minimalist language puzzle game that helps you learn Amharic through challenges and spaced repetition.',
  ),
  const OnboardingPageModel(
    emoji: '⬆️',
    title: 'Climb the Tower',
    description:
        'Each floor presents language challenges. Answer correctly to ascend. Lose all integrity and the floor resets.',
    hint: 'Perfect floors unlock achievements',
  ),
  const OnboardingPageModel(
    emoji: '🎯',
    title: 'Daily Practice',
    description:
        'The game learns what you struggle with. Items you know well appear less often. Items you forget return sooner.',
    hint: 'Based on SM-2 spaced repetition',
  ),
  const OnboardingPageModel(
    emoji: '🏆',
    title: 'Earn Achievements',
    description:
        'Unlock badges for milestones: reaching high floors, maintaining streaks, and mastering the language.',
    hint: 'Some achievements are hidden',
  ),
  const OnboardingPageModel(
    emoji: '✨',
    title: 'Ready to Begin?',
    description:
        'Start your journey with Floor 1. Take your time, focus on accuracy, and enjoy the process.',
  ),
];
