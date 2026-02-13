import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../application/providers/daily_practice_provider.dart';
import '../../domain/services/haptic_service.dart';
import '../theme/app_theme.dart';
import 'daily_practice_view.dart';
import 'tower_view.dart';

class DailyPracticeResultView extends ConsumerStatefulWidget {
  const DailyPracticeResultView({super.key});

  @override
  ConsumerState<DailyPracticeResultView> createState() =>
      _DailyPracticeResultViewState();
}

class _DailyPracticeResultViewState
    extends ConsumerState<DailyPracticeResultView>
    with TickerProviderStateMixin {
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
    final practiceState = ref.watch(dailyPracticeProvider);

    if (practiceState == null) {
      return const Scaffold(body: Center(child: Text('No data')));
    }

    final correctCount = practiceState.correctCount;
    final totalCount = practiceState.totalItems;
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
                      Text('🎯', style: const TextStyle(fontSize: 64)),
                      const SizedBox(height: 16),
                      Text(
                        'PRACTICE COMPLETE',
                        style: Theme.of(context).textTheme.displayMedium
                            ?.copyWith(color: AppTheme.accent),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Great work on your daily practice!',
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
                      label: 'REVIEWED',
                      value: '$totalCount items',
                      delay: const Duration(milliseconds: 0),
                    ),
                    const SizedBox(height: 16),
                    _StatRow(
                      label: 'CORRECT',
                      value: '$correctCount / $totalCount',
                      delay: const Duration(milliseconds: 100),
                    ),
                    const SizedBox(height: 16),
                    _StatRow(
                      label: 'ACCURACY',
                      value: '$accuracy%',
                      delay: const Duration(milliseconds: 200),
                    ),
                    const SizedBox(height: 16),
                    _StatRow(
                      label: 'TIME',
                      value: _formatDuration(sessionDuration),
                      delay: const Duration(milliseconds: 300),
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
                        onPressed: () {
                          HapticService.medium();
                          ref.read(dailyPracticeProvider.notifier).endSession();
                          Navigator.of(context).pushAndRemoveUntil(
                            MaterialPageRoute(
                              builder: (_) => const TowerView(),
                            ),
                            (route) => false,
                          );
                        },
                        child: const Text('RETURN TO TOWER'),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () async {
                          HapticService.light();
                          ref.read(dailyPracticeProvider.notifier).endSession();

                          // Check if there are more items
                          final dueCount = ref.read(dueItemsCountProvider);

                          if (dueCount > 0) {
                            await ref
                                .read(dailyPracticeProvider.notifier)
                                .startDailyPractice();

                            if (context.mounted) {
                              Navigator.of(context).pushReplacement(
                                MaterialPageRoute(
                                  builder: (_) => const DailyPracticeView(),
                                ),
                              );
                            }
                          } else {
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('No more items due today!'),
                                  behavior: SnackBarBehavior.floating,
                                ),
                              );
                            }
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
                        child: const Text('PRACTICE MORE'),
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
      return 'Outstanding! Your mastery is impressive.';
    } else if (accuracy >= 85) {
      return 'Excellent work! Keep up the great progress.';
    } else if (accuracy >= 75) {
      return 'Good job! Consistency is key to improvement.';
    } else if (accuracy >= 60) {
      return 'Nice effort! Practice makes perfect.';
    } else {
      return 'Keep practicing! You\'re building your skills.';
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
