import 'package:flutter/material.dart';

class OnboardingPageModel {
  final IconData icon;
  final String title;
  final String description;
  final String? hint;

  const OnboardingPageModel({
    required this.icon,
    required this.title,
    required this.description,
    this.hint,
  });

  static const List<OnboardingPageModel> onboardingPages = [
    OnboardingPageModel(
      icon: Icons.auto_stories,
      title: 'Learn Amharic',
      description:
          'Master the Fidel system, build vocabulary, and learn essential phrases through spaced repetition.',
    ),
    OnboardingPageModel(
      icon: Icons.castle,
      title: 'Climb the Tower',
      description:
          'Test your knowledge in the Tower. Each floor gets harder. How high can you go?',
      hint: 'Perfect scores earn you bonus mastery points!',
    ),
    OnboardingPageModel(
      icon: Icons.fitness_center,
      title: 'Daily Practice',
      description:
          'Keep your streak alive and review what you\'ve learned. Consistency is key to fluency.',
    ),
    OnboardingPageModel(
      icon: Icons.trending_up,
      title: 'Track Progress',
      description:
          'Watch your mastery grow with detailed statistics. Unlock achievements as you learn.',
    ),
  ];
}
