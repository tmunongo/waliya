import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../application/providers/providers.dart';
import '../../domain/services/achievement_service.dart';
import '../../domain/services/haptic_service.dart';
import '../theme/app_theme.dart';
import '../widgets/achievement_unlock_dialog.dart';
import 'floor_view.dart';
import 'tower_view.dart';

class ResultView extends ConsumerStatefulWidget {
  final bool success;

  const ResultView({super.key, required this.success});

  @override
  ConsumerState<ResultView> createState() => _ResultViewState();
}

class _ResultViewState extends ConsumerState<ResultView>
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

    // Check for newly unlocked achievements
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkAndShowAchievements();
    });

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

  void _checkAndShowAchievements() {
    final floorRun = ref.read(floorRunProvider);
    if (floorRun == null || !widget.success) return;

    final progression = ref.read(progressionProvider);
    final currentAchievements = ref.read(achievementProvider);

    final newAchievements = AchievementService.checkAchievements(
      currentAchievements: currentAchievements,
      highestFloor: progression.highestFloorReached,
      dailyStreak: progression.dailyStreak,
      perfectFloorsCount: progression.perfectFloorsCount,
      totalChallenges: progression.totalChallengesCompleted,
      accuracyRate: progression.accuracyRate,
      fastAnswerCount: floorRun.fastAnswerCount,
      isComeback: floorRun.isComeback,
      completionTime: DateTime.now(),
    );

    if (newAchievements.isNotEmpty && context.mounted) {
      Future.delayed(const Duration(milliseconds: 1500), () {
        if (mounted) {
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (_) =>
                AchievementUnlockDialog(achievements: newAchievements),
          );
        }
      });
    }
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
    final floorRun = ref.watch(floorRunProvider);

    if (floorRun == null) {
      return const Scaffold(body: Center(child: Text('No data')));
    }

    final correctCount = floorRun.correctCount;
    final totalCount = floorRun.challenges.length;
    final accuracy = totalCount > 0
        ? (correctCount / totalCount * 100).toInt()
        : 0;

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
                      Text(
                        widget.success ? 'FLOOR CLEARED' : 'FLOOR FAILED',
                        style: Theme.of(context).textTheme.displayMedium
                            ?.copyWith(
                              color: widget.success
                                  ? AppTheme.success
                                  : AppTheme.error,
                            ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Floor ${floorRun.floorNumber}',
                        style: Theme.of(context).textTheme.bodyMedium,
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
                      label: 'PERFECT',
                      value: floorRun.isPerfect ? 'YES' : 'NO',
                      delay: const Duration(milliseconds: 200),
                    ),
                  ],
                ),
              ),

              const Spacer(),

              // Animated buttons
              FadeTransition(
                opacity: _buttonsFadeAnimation,
                child: Column(
                  children: [
                    if (widget.success) ...[
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            HapticService.medium();
                            ref.read(floorRunProvider.notifier).resetFloor();
                            final nextFloor = floorRun.floorNumber + 1;
                            ref
                                .read(floorRunProvider.notifier)
                                .startFloor(nextFloor);
                            Navigator.of(
                              context,
                            ).pushReplacement(_createRoute(const FloorView()));
                          },
                          child: const Text('NEXT FLOOR'),
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],

                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () {
                          HapticService.light();
                          ref.read(floorRunProvider.notifier).resetFloor();
                          Navigator.of(context).pushAndRemoveUntil(
                            _createRoute(const TowerView()),
                            (route) => false,
                          );
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppTheme.primary,
                          side: const BorderSide(
                            color: AppTheme.secondary,
                            width: 2,
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        child: Text(
                          widget.success ? 'RETURN TO TOWER' : 'RETRY FLOOR',
                        ),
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

  Route _createRoute(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(0.0, 1.0);
        const end = Offset.zero;
        const curve = Curves.easeInOutCubic;

        var tween = Tween(
          begin: begin,
          end: end,
        ).chain(CurveTween(curve: curve));

        var fadeAnimation = Tween<double>(
          begin: 0.0,
          end: 1.0,
        ).animate(CurvedAnimation(parent: animation, curve: Curves.easeIn));

        return FadeTransition(
          opacity: fadeAnimation,
          child: SlideTransition(
            position: animation.drive(tween),
            child: child,
          ),
        );
      },
      transitionDuration: const Duration(milliseconds: 400),
    );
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
  late Animation<int> _counterAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    // Parse the value to animate numbers
    final numericValue =
        int.tryParse(widget.value.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;

    _counterAnimation = IntTween(
      begin: 0,
      end: numericValue,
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
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(widget.label, style: Theme.of(context).textTheme.bodyMedium),
        AnimatedBuilder(
          animation: _counterAnimation,
          builder: (context, child) {
            // Format the value appropriately
            String displayValue;
            if (widget.label == 'ACCURACY') {
              displayValue = '${_counterAnimation.value}%';
            } else if (widget.label == 'PERFECT') {
              displayValue = widget.value;
            } else {
              // For "CORRECT" keep the original format
              displayValue = widget.value;
            }

            return Text(
              displayValue,
              style: Theme.of(context).textTheme.headlineMedium,
            );
          },
        ),
      ],
    );
  }
}
