import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../application/providers/fidel_practice_provider.dart';
import '../../domain/services/haptic_service.dart';
import '../theme/app_theme.dart';
import '../widgets/challenge_card.dart';
import '../widgets/choice_button.dart';
import 'fidel_practice_result_view.dart';

class FidelPracticeView extends ConsumerStatefulWidget {
  const FidelPracticeView({super.key});

  @override
  ConsumerState<FidelPracticeView> createState() => _FidelPracticeViewState();
}

class _FidelPracticeViewState extends ConsumerState<FidelPracticeView>
    with SingleTickerProviderStateMixin {
  String? _selectedChoiceId;
  bool _isRevealed = false;
  bool _hasNavigatedToResult = false;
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
    final practiceState = ref.watch(fidelPracticeProvider);

    if (practiceState == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    // Update progress animation
    final progress =
        practiceState.currentChallengeIndex / practiceState.challenges.length;
    _progressController.animateTo(progress);

    // Check if complete
    if (practiceState.isComplete) {
      if (!_hasNavigatedToResult) {
        _hasNavigatedToResult = true;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            HapticService.success();
            _navigateToResult();
          }
        });
      }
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
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'FIDEL: ${practiceState.fidelBase}',
                            style: Theme.of(context).textTheme.labelLarge,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Round ${practiceState.currentRound}/${practiceState.totalRounds}',
                            style: Theme.of(
                              context,
                            ).textTheme.bodyMedium?.copyWith(fontSize: 12),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Text(
                    '${practiceState.remainingCount}',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: AppTheme.accent,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Progress indicator
              AnimatedBuilder(
                animation: _progressAnimation,
                builder: (context, child) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: _progressAnimation.value,
                      backgroundColor: AppTheme.surface,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        AppTheme.accent,
                      ),
                      minHeight: 4,
                    ),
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
                  duration: Duration(milliseconds: 200 + (index * 50)),
                  tween: Tween(begin: 0.0, end: 1.0),
                  curve: Curves.easeOutCubic,
                  builder: (context, value, child) {
                    return Opacity(
                      opacity: value,
                      child: Transform.translate(
                        offset: Offset(0, 20.0 * (1 - value)),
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

  void _handleChoiceTap(String choiceId) {
    if (_isRevealed) return;

    setState(() {
      _selectedChoiceId = choiceId;
      _isRevealed = true;
    });

    // Wait for feedback animation, then submit
    Future.delayed(const Duration(milliseconds: 1000), () {
      if (mounted) {
        ref.read(fidelPracticeProvider.notifier).submitChoice(choiceId);

        setState(() {
          _selectedChoiceId = null;
          _isRevealed = false;
        });
      }
    });
  }

  void _navigateToResult() {
    final state = ref.read(fidelPracticeProvider);
    if (state == null) return;

    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            FidelPracticeResultView(resultState: state),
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
              ref.read(fidelPracticeProvider.notifier).endSession();
              Navigator.of(context).pop(); // Close dialog
              if (context.canPop()) {
                context.pop(); // Go back to shell
              } else {
                context.go('/tower/fidel'); // Fallback
              }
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
