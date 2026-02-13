import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../application/providers/achievement_provider.dart';
import '../../domain/entities/achievement.dart';
import '../../domain/services/achievement_service.dart';
import '../../domain/services/haptic_service.dart';
import '../theme/app_theme.dart';

class AchievementsView extends ConsumerStatefulWidget {
  const AchievementsView({super.key});

  @override
  ConsumerState<AchievementsView> createState() => _AchievementsViewState();
}

class _AchievementsViewState extends ConsumerState<AchievementsView>
    with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  AchievementCategory? _selectedCategory;

  @override
  void initState() {
    super.initState();

    _animController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _animController, curve: Curves.easeOut));

    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero).animate(
          CurvedAnimation(parent: _animController, curve: Curves.easeOutCubic),
        );

    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final achievementNotifier = ref.watch(achievementProvider.notifier);
    final unlockedAchievements = achievementNotifier.getUnlockedAchievements();
    final lockedAchievements = achievementNotifier.getLockedAchievements();
    final unlockPercentage = achievementNotifier.getUnlockPercentage();

    // Filter by category if selected
    final displayedUnlocked = _selectedCategory == null
        ? unlockedAchievements
        : unlockedAchievements
              .where((a) => a.category == _selectedCategory)
              .toList();

    final displayedLocked = _selectedCategory == null
        ? lockedAchievements
        : lockedAchievements
              .where((a) => a.category == _selectedCategory)
              .toList();

    return Scaffold(
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: SlideTransition(
            position: _slideAnimation,
            child: Column(
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.arrow_back),
                            onPressed: () {
                              HapticService.light();
                              Navigator.of(context).pop();
                            },
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'ACHIEVEMENTS',
                            style: Theme.of(context).textTheme.displaySmall,
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Progress indicator
                      _ProgressCard(
                        unlocked: unlockedAchievements.length,
                        total: AchievementService.allAchievements.length,
                        percentage: unlockPercentage,
                      ),

                      const SizedBox(height: 16),

                      // Category filters
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            _CategoryChip(
                              label: 'All',
                              isSelected: _selectedCategory == null,
                              onTap: () {
                                setState(() => _selectedCategory = null);
                                HapticService.light();
                              },
                            ),
                            const SizedBox(width: 8),
                            ...AchievementCategory.values.map((category) {
                              return Padding(
                                padding: const EdgeInsets.only(right: 8),
                                child: _CategoryChip(
                                  label: category.displayName,
                                  isSelected: _selectedCategory == category,
                                  onTap: () {
                                    setState(
                                      () => _selectedCategory = category,
                                    );
                                    HapticService.light();
                                  },
                                ),
                              );
                            }),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // Achievement list
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    children: [
                      if (displayedUnlocked.isNotEmpty) ...[
                        Text(
                          'UNLOCKED',
                          style: Theme.of(context).textTheme.labelLarge
                              ?.copyWith(color: AppTheme.secondary),
                        ),
                        const SizedBox(height: 12),
                        ...displayedUnlocked.map((achievement) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: _AchievementTile(
                              achievement: achievement,
                              isUnlocked: true,
                            ),
                          );
                        }),
                        const SizedBox(height: 24),
                      ],

                      if (displayedLocked.isNotEmpty) ...[
                        Text(
                          'LOCKED',
                          style: Theme.of(context).textTheme.labelLarge
                              ?.copyWith(color: AppTheme.secondary),
                        ),
                        const SizedBox(height: 12),
                        ...displayedLocked.map((achievement) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: _AchievementTile(
                              achievement: achievement,
                              isUnlocked: false,
                            ),
                          );
                        }),
                      ],

                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ProgressCard extends StatelessWidget {
  final int unlocked;
  final int total;
  final double percentage;

  const _ProgressCard({
    required this.unlocked,
    required this.total,
    required this.percentage,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.secondary.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'PROGRESS',
                style: Theme.of(
                  context,
                ).textTheme.labelLarge?.copyWith(color: AppTheme.secondary),
              ),
              Text(
                '$unlocked / $total',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: percentage,
              backgroundColor: AppTheme.background,
              valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.accent),
              minHeight: 8,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '${(percentage * 100).toInt()}% complete',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _CategoryChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: AppTheme.quickTransition,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.accent : AppTheme.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected
                ? AppTheme.accent
                : AppTheme.secondary.withValues(alpha: 0.3),
            width: 1.5,
          ),
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: isSelected ? AppTheme.background : AppTheme.primary,
          ),
        ),
      ),
    );
  }
}

class _AchievementTile extends StatelessWidget {
  final Achievement achievement;
  final bool isUnlocked;

  const _AchievementTile({required this.achievement, required this.isUnlocked});

  Color _getRarityColor() {
    switch (achievement.rarity) {
      case AchievementRarity.common:
        return Colors.grey;
      case AchievementRarity.rare:
        return Colors.blue;
      case AchievementRarity.epic:
        return Colors.purple;
      case AchievementRarity.legendary:
        return Colors.amber;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: isUnlocked ? 1.0 : 0.5,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isUnlocked
                ? _getRarityColor().withValues(alpha: 0.5)
                : AppTheme.secondary.withValues(alpha: 0.3),
            width: isUnlocked ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            // Icon
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: isUnlocked
                    ? _getRarityColor().withValues(alpha: 0.2)
                    : AppTheme.background,
                shape: BoxShape.circle,
                border: Border.all(
                  color: _getRarityColor().withValues(alpha: 0.5),
                  width: 2,
                ),
              ),
              child: Center(
                child: Text(
                  isUnlocked ? achievement.icon : '🔒',
                  style: const TextStyle(fontSize: 28),
                ),
              ),
            ),
            const SizedBox(width: 16),

            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          isUnlocked ? achievement.title : '???',
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(fontWeight: FontWeight.w600),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: _getRarityColor().withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          achievement.rarity.displayName.toUpperCase(),
                          style: Theme.of(context).textTheme.labelLarge
                              ?.copyWith(
                                color: _getRarityColor(),
                                fontSize: 10,
                              ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    isUnlocked ? achievement.description : 'Hidden achievement',
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.copyWith(fontSize: 13),
                  ),
                  if (isUnlocked) ...[
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(
                          Icons.check_circle,
                          size: 14,
                          color: AppTheme.accent,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'Unlocked',
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(fontSize: 12, color: AppTheme.accent),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
