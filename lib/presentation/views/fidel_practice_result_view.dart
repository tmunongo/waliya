import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../application/providers/fidel_practice_provider.dart';
import '../../domain/entities/fidel_practice_state.dart';
import '../../domain/services/haptic_service.dart';
import '../theme/app_theme.dart';

class FidelPracticeResultView extends ConsumerStatefulWidget {
  final FidelPracticeState resultState;

  const FidelPracticeResultView({super.key, required this.resultState});

  @override
  ConsumerState<FidelPracticeResultView> createState() =>
      _FidelPracticeResultViewState();
}

class _FidelPracticeResultViewState
    extends ConsumerState<FidelPracticeResultView>
    with TickerProviderStateMixin {
  bool _isRestarting = false;
  late AnimationController _titleController;
  late AnimationController _statsController;
  late AnimationController _buttonsController;

  late Animation<double> _titleFadeAnimation;
  late Animation<Offset> _titleSlideAnimation;
  late Animation<double> _statsScaleAnimation;
  late Animation<double> _buttonsFadeAnimation;

  @override
  void initState() {
    super.initState();

    // Title animation
    _titleController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _titleFadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _titleController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
      ),
    );

    _titleSlideAnimation =
        Tween<Offset>(begin: const Offset(0, -0.5), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _titleController,
            curve: const Interval(0.0, 0.6, curve: Curves.easeOutCubic),
          ),
        );

    // Stats animation
    _statsController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _statsScaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _statsController, curve: Curves.easeOutBack),
    );

    // Buttons animation
    _buttonsController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );

    _buttonsFadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _buttonsController, curve: Curves.easeOut),
    );

    // Start animations in sequence
    _titleController.forward().then((_) {
      _statsController.forward().then((_) {
        _buttonsController.forward();
      });
    });
  }

  @override
  void dispose() {
    _titleController.dispose();
    _statsController.dispose();
    _buttonsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final practiceState = widget.resultState;

    final correctCount = practiceState.correctCount;
    final totalCount = practiceState.challenges.length;
    final accuracy = (practiceState.accuracy * 100).toInt();
    final sessionDuration = DateTime.now().difference(
      practiceState.sessionStartTime,
    );

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Animated result title
              FadeTransition(
                opacity: _titleFadeAnimation,
                child: SlideTransition(
                  position: _titleSlideAnimation,
                  child: Column(
                    children: [
                      // Show the fidel character large
                      Text(
                        practiceState.fidelBase,
                        style: const TextStyle(fontSize: 120),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'PRACTICE COMPLETE',
                        style: Theme.of(context).textTheme.displayMedium
                            ?.copyWith(color: AppTheme.accent),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'You practiced ${practiceState.fidelBase} variations',
                        style: Theme.of(context).textTheme.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 48),

              // Animated stats
              ScaleTransition(
                scale: _statsScaleAnimation,
                child: Column(
                  children: [
                    _StatRow(
                      label: 'CORRECT',
                      value: '$correctCount / $totalCount',
                      delay: const Duration(milliseconds: 0),
                    ),
                    const SizedBox(height: 16),
                    _StatRow(
                      label: 'ACCURACY',
                      value: '$accuracy%',
                      delay: const Duration(milliseconds: 100),
                    ),
                    const SizedBox(height: 16),
                    _StatRow(
                      label: 'TIME',
                      value: _formatDuration(sessionDuration),
                      delay: const Duration(milliseconds: 200),
                    ),
                  ],
                ),
              ),

              const Spacer(),

              // Motivational message
              FadeTransition(
                opacity: _buttonsFadeAnimation,
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppTheme.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppTheme.accent.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.lightbulb_outline,
                        color: AppTheme.accent,
                        size: 24,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          _getMotivationalMessage(accuracy),
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Buttons
              FadeTransition(
                opacity: _buttonsFadeAnimation,
                child: Column(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () async {
                          if (_isRestarting) return;
                          setState(() => _isRestarting = true);
                          HapticService.medium();

                          // Practice same fidel again
                          final fidelBase = practiceState.fidelBase;
                          ref.read(fidelPracticeProvider.notifier).endSession();

                          await ref
                              .read(fidelPracticeProvider.notifier)
                              .startPractice(fidelBase);

                          if (context.mounted) {
                            context.pushReplacement('/fidel_practice');
                          }

                          if (mounted) {
                            setState(() => _isRestarting = false);
                          }
                        },
                        child: Text(
                          'PRACTICE ${practiceState.fidelBase} AGAIN',
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () {
                          HapticService.light();
                          ref.read(fidelPracticeProvider.notifier).endSession();
                          if (context.canPop()) {
                            context.pop();
                          } else {
                            context.go('/tower/fidel');
                          }
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppTheme.primary,
                          side: const BorderSide(
                            color: AppTheme.secondary,
                            width: 2,
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        child: const Text('CHOOSE ANOTHER FIDEL'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes;
    final seconds = duration.inSeconds % 60;
    return '${minutes}m ${seconds}s';
  }

  String _getMotivationalMessage(int accuracy) {
    if (accuracy >= 95) {
      return 'Excellent! You\'ve mastered these variations.';
    } else if (accuracy >= 85) {
      return 'Great work! Keep practicing to strengthen your memory.';
    } else if (accuracy >= 75) {
      return 'Good progress! A few more rounds will help.';
    } else if (accuracy >= 60) {
      return 'Nice effort! Repetition is the key to mastery.';
    } else {
      return 'Keep going! These characters take time to learn.';
    }
  }
}

class _StatRow extends StatefulWidget {
  final String label;
  final String value;
  final Duration delay;

  const _StatRow({
    required this.label,
    required this.value,
    required this.delay,
  });

  @override
  State<_StatRow> createState() => _StatRowState();
}

class _StatRowState extends State<_StatRow>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    Future.delayed(widget.delay, () {
      if (mounted) {
        _controller.forward();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(widget.label, style: Theme.of(context).textTheme.bodyMedium),
          Text(widget.value, style: Theme.of(context).textTheme.headlineMedium),
        ],
      ),
    );
  }
}
