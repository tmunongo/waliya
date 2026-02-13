import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../application/providers/daily_practice_provider.dart';
import '../../domain/services/haptic_service.dart';
import '../theme/app_theme.dart';
import '../widgets/challenge_card.dart';
import '../widgets/choice_button.dart';
import 'daily_practice_result_view.dart';

class DailyPracticeView extends ConsumerStatefulWidget {
  const DailyPracticeView({super.key});

  @override
  ConsumerState<DailyPracticeView> createState() => _DailyPracticeViewState();
}

class _DailyPracticeViewState extends ConsumerState<DailyPracticeView>
    with SingleTickerProviderStateMixin {
  String? _selectedChoiceId;
  bool _isRevealed = false;
  late AnimationController _progressController;
  late Animation<double> _progressAnimation;

  @override
  void initState() {
    super.initState();
    _progressController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );

    _progressAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _progressController, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _progressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final practiceState = ref.watch(dailyPracticeProvider);
    final dueCount = ref.watch(dueItemsCountProvider);

    if (practiceState == null) {
      return _buildLandingView(dueCount);
    }

    // Update progress animation
    _progressController.animateTo(practiceState.progressPercentage);

    // Check if complete
    if (practiceState.isComplete) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        HapticService.success();
        _navigateToResult();
      });
    }

    final challenge = practiceState.currentChallenge;
    if (challenge == null) {
      return const Scaffold(
        body: Center(child: Text('No challenge available')),
      );
    }

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => _showExitDialog(),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'DAILY PRACTICE',
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.surface,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: AppTheme.accent.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Text(
                      '${practiceState.remainingCount} LEFT',
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: AppTheme.accent,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Progress indicator
              AnimatedBuilder(
                animation: _progressAnimation,
                builder: (context, child) {
                  return Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: _progressAnimation.value,
                          backgroundColor: AppTheme.surface,
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            AppTheme.accent,
                          ),
                          minHeight: 4,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${practiceState.currentIndex + 1} / ${practiceState.totalItems}',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  );
                },
              ),

              const Spacer(),

              // Challenge display
              ChallengeCard(challenge: challenge),

              const Spacer(),

              // Choices with staggered animation
              ...challenge.choices.asMap().entries.map((entry) {
                final index = entry.key;
                final choice = entry.value;

                return TweenAnimationBuilder<double>(
                  duration: Duration(
                    milliseconds: (200 + (index * 50)).toInt(),
                  ),
                  tween: Tween(begin: 0.0, end: 1.0),
                  curve: Curves.easeOutCubic,
                  builder: (context, value, child) {
                    return Opacity(
                      opacity: value,
                      child: Transform.translate(
                        offset: Offset(0, 20 * (1 - value)),
                        child: child,
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: ChoiceButton(
                      choice: choice,
                      isRevealed: _isRevealed,
                      isSelected: _selectedChoiceId == choice.id,
                      onTap: () => _handleChoiceTap(choice.id),
                    ),
                  ),
                );
              }),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLandingView(int dueCount) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.fitness_center,
                size: 80,
                color: AppTheme.ethiopianYellow,
              ),
              const SizedBox(height: 24),
              Text(
                'Daily Practice',
                style: Theme.of(context).textTheme.displayMedium,
              ),
              const SizedBox(height: 16),
              if (dueCount > 0) ...[
                Text(
                  '$dueCount items due for review',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: () {
                    HapticService.medium();
                    ref
                        .read(dailyPracticeProvider.notifier)
                        .startDailyPractice();
                  },
                  child: const Text('START PRACTICE'),
                ),
              ] else ...[
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 48),
                  child: Text(
                    'No items due for review right now. Great job!',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppTheme.secondary),
                  ),
                ),
                const SizedBox(height: 32),
                OutlinedButton(
                  onPressed: () {
                    HapticService.medium();
                    // Optional: Start practice anyway with random items?
                    // For now, just allow reviewing random items or disabled
                    ref
                        .read(dailyPracticeProvider.notifier)
                        .startDailyPractice(maxItems: 10);
                  },
                  child: const Text('PRACTICE ANYWAY'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  void _handleChoiceTap(String choiceId) {
    if (_isRevealed) return;

    setState(() {
      _selectedChoiceId = choiceId;
      _isRevealed = true;
    });

    // Wait for feedback animation, then submit
    Future.delayed(const Duration(milliseconds: 1000), () {
      if (mounted) {
        ref.read(dailyPracticeProvider.notifier).submitChoice(choiceId);

        setState(() {
          _selectedChoiceId = null;
          _isRevealed = false;
        });
      }
    });
  }

  void _navigateToResult() {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            const DailyPracticeResultView(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(0.0, 1.0);
          const end = Offset.zero;
          const curve = Curves.easeInOutCubic;

          var tween = Tween(
            begin: begin,
            end: end,
          ).chain(CurveTween(curve: curve));

          return SlideTransition(
            position: animation.drive(tween),
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 500),
      ),
    );
  }

  void _showExitDialog() {
    HapticService.medium();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.surface,
        title: Text(
          'Exit Practice?',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        content: Text(
          'Your progress will not be saved if you exit now.',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        actions: [
          TextButton(
            onPressed: () {
              HapticService.light();
              Navigator.of(context).pop();
            },
            child: Text(
              'CANCEL',
              style: Theme.of(
                context,
              ).textTheme.labelLarge?.copyWith(color: AppTheme.secondary),
            ),
          ),
          TextButton(
            onPressed: () {
              HapticService.light();
              ref.read(dailyPracticeProvider.notifier).endSession();
              Navigator.of(context).pop(); // Close dialog
            },
            child: Text(
              'EXIT',
              style: Theme.of(
                context,
              ).textTheme.labelLarge?.copyWith(color: AppTheme.error),
            ),
          ),
        ],
      ),
    );
  }
}
