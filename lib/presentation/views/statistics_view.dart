import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../application/providers/statistics_provider.dart';
import '../theme/app_theme.dart';

class StatisticsView extends ConsumerStatefulWidget {
  const StatisticsView({super.key});

  @override
  ConsumerState<StatisticsView> createState() => _StatisticsViewState();
}

class _StatisticsViewState extends ConsumerState<StatisticsView>
    with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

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
    final stats = ref.watch(statisticsProvider);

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
                  child: Row(
                    children: [
                      // Removed Back button since it's now a tab
                      Text(
                        'STATISTICS',
                        style: Theme.of(context).textTheme.displaySmall,
                      ),
                    ],
                  ),
                ),

                // Scrollable content
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    children: [
                      // Overview stats
                      _SectionTitle(title: 'OVERVIEW'),
                      const SizedBox(height: 16),

                      Row(
                        children: [
                          Expanded(
                            child: _StatCard(
                              icon: Icons.assessment_outlined,
                              label: 'CHALLENGES',
                              value: '${stats.totalChallenges}',
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _StatCard(
                              icon: Icons.track_changes_outlined,
                              label: 'ACCURACY',
                              value:
                                  '${(stats.overallAccuracy * 100).toInt()}%',
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      Row(
                        children: [
                          Expanded(
                            child: _StatCard(
                              icon: Icons.castle_outlined,
                              label: 'FLOORS',
                              value: '${stats.totalFloors}',
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _StatCard(
                              icon: Icons.local_fire_department_outlined,
                              label: 'STREAK',
                              value: '${stats.currentStreak}',
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 32),

                      // Accuracy chart
                      _SectionTitle(title: 'ACCURACY TREND (14 DAYS)'),
                      const SizedBox(height: 16),

                      _AccuracyChart(trends: stats.accuracyTrend),

                      const SizedBox(height: 32),

                      // Activity heatmap
                      _SectionTitle(title: 'ACTIVITY (30 DAYS)'),
                      const SizedBox(height: 16),

                      _ActivityHeatmap(activity: stats.dailyActivity),

                      const SizedBox(height: 32),

                      // Category breakdown
                      _SectionTitle(title: 'CATEGORY BREAKDOWN'),
                      const SizedBox(height: 16),

                      ...stats.categoryStats.entries.map((entry) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: _CategoryProgressBar(
                            category: entry.key,
                            stats: entry.value,
                          ),
                        );
                      }),

                      const SizedBox(height: 32),

                      // Fidel Mastery
                      _SectionTitle(title: 'FIDEL MASTERY'),
                      const SizedBox(height: 16),

                      _FidelProgressCard(
                        mastered: stats.fidelMastered,
                        practiced: stats.fidelPracticed,
                        total: stats.totalFidel,
                      ),

                      const SizedBox(height: 32),

                      // Review schedule
                      _SectionTitle(title: 'REVIEW SCHEDULE'),
                      const SizedBox(height: 16),

                      _ReviewScheduleCard(
                        dueToday: stats.itemsDueToday,
                        dueTomorrow: stats.itemsDueTomorrow,
                        dueThisWeek: stats.itemsDueThisWeek,
                      ),

                      const SizedBox(height: 32),

                      // Records
                      _SectionTitle(title: 'RECORDS'),
                      const SizedBox(height: 16),

                      _RecordCard(
                        icon: Icons.star_outline,
                        label: 'Perfect Floors',
                        value: '${stats.perfectFloors}',
                      ),

                      const SizedBox(height: 12),

                      _RecordCard(
                        icon: Icons.local_fire_department_outlined,
                        label: 'Longest Streak',
                        value: '${stats.longestStreak} days',
                      ),

                      const SizedBox(height: 12),

                      _RecordCard(
                        icon: Icons.timer_outlined,
                        label: 'Time Played',
                        value: _formatDuration(stats.totalTimePlayed),
                      ),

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

  String _formatDuration(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes % 60;

    if (hours > 0) {
      return '${hours}h ${minutes}m';
    } else {
      return '${minutes}m';
    }
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(
        context,
      ).textTheme.labelLarge?.copyWith(color: AppTheme.secondary),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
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
            children: [
              Icon(icon, size: 24, color: AppTheme.secondary),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  label,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: AppTheme.secondary,
                    fontSize: 11,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: Theme.of(
              context,
            ).textTheme.displaySmall?.copyWith(fontSize: 32),
          ),
        ],
      ),
    );
  }
}

class _AccuracyChart extends StatelessWidget {
  final List trends;

  const _AccuracyChart({required this.trends});

  @override
  Widget build(BuildContext context) {
    if (trends.isEmpty) {
      return const SizedBox(
        height: 200,
        child: Center(child: Text('No data yet')),
      );
    }

    final spots = trends.asMap().entries.map((entry) {
      return FlSpot(entry.key.toDouble(), entry.value.accuracy * 100);
    }).toList();

    return Container(
      height: 200,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.secondary.withValues(alpha: 0.3)),
      ),
      child: LineChart(
        LineChartData(
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            horizontalInterval: 20,
            getDrawingHorizontalLine: (value) {
              return FlLine(
                color: AppTheme.secondary.withValues(alpha: 0.1),
                strokeWidth: 1,
              );
            },
          ),
          titlesData: FlTitlesData(
            show: true,
            rightTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            topTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 30,
                interval: 3,
                getTitlesWidget: (value, meta) {
                  if (value.toInt() >= trends.length) return const Text('');

                  final date = trends[value.toInt()].date as DateTime;
                  return Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      '${date.month}/${date.day}',
                      style: const TextStyle(
                        color: AppTheme.secondary,
                        fontSize: 10,
                      ),
                    ),
                  );
                },
              ),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: 20,
                reservedSize: 40,
                getTitlesWidget: (value, meta) {
                  return Text(
                    '${value.toInt()}%',
                    style: const TextStyle(
                      color: AppTheme.secondary,
                      fontSize: 10,
                    ),
                  );
                },
              ),
            ),
          ),
          borderData: FlBorderData(show: false),
          minX: 0,
          maxX: (trends.length - 1).toDouble(),
          minY: 0,
          maxY: 100,
          lineBarsData: [
            LineChartBarData(
              spots: spots,
              isCurved: true,
              color: AppTheme.accent,
              barWidth: 3,
              isStrokeCapRound: true,
              dotData: const FlDotData(show: false),
              belowBarData: BarAreaData(
                show: true,
                color: AppTheme.accent.withValues(alpha: 0.1),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActivityHeatmap extends StatelessWidget {
  final Map<String, int> activity;

  const _ActivityHeatmap({required this.activity});

  @override
  Widget build(BuildContext context) {
    final sortedDates = activity.keys.toList()..sort();
    final maxActivity = activity.values.fold<int>(0, math.max);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.secondary.withValues(alpha: 0.3)),
      ),
      child: Column(
        children: [
          // Heatmap grid
          Wrap(
            spacing: 4,
            runSpacing: 4,
            children: sortedDates.map((date) {
              final count = activity[date] ?? 0;
              final intensity = maxActivity > 0 ? count / maxActivity : 0.0;

              return Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: count > 0
                      ? AppTheme.accent.withValues(
                          alpha: 0.2 + (intensity * 0.8),
                        )
                      : AppTheme.background,
                  borderRadius: BorderRadius.circular(2),
                  border: Border.all(
                    color: AppTheme.secondary.withValues(alpha: 0.2),
                    width: 0.5,
                  ),
                ),
              );
            }).toList(),
          ),

          const SizedBox(height: 12),

          // Legend
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Less',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 11,
                  color: AppTheme.secondary,
                ),
              ),
              const SizedBox(width: 8),
              ...List.generate(5, (index) {
                final intensity = index / 4;
                return Padding(
                  padding: const EdgeInsets.only(right: 4),
                  child: Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: AppTheme.accent.withValues(
                        alpha: 0.2 + (intensity * 0.8),
                      ),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                );
              }),
              const SizedBox(width: 8),
              Text(
                'More',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 11,
                  color: AppTheme.secondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CategoryProgressBar extends StatelessWidget {
  final String category;
  final dynamic stats; // CategoryStats

  const _CategoryProgressBar({required this.category, required this.stats});

  @override
  Widget build(BuildContext context) {
    final accuracy = (stats.accuracy * 100).toInt();

    return Container(
      padding: const EdgeInsets.all(16),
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
                category.toUpperCase(),
                style: Theme.of(context).textTheme.labelLarge,
              ),
              Text(
                '$accuracy%',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppTheme.accent,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: stats.accuracy,
              backgroundColor: AppTheme.background,
              valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.accent),
              minHeight: 8,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '${stats.correct} / ${stats.challenges} correct',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _ReviewScheduleCard extends StatelessWidget {
  final int dueToday;
  final int dueTomorrow;
  final int dueThisWeek;

  const _ReviewScheduleCard({
    required this.dueToday,
    required this.dueTomorrow,
    required this.dueThisWeek,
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
        children: [
          _ScheduleRow(
            icon: Icons.calendar_today_outlined,
            label: 'Due Today',
            count: dueToday,
            highlight: true,
          ),
          const SizedBox(height: 12),
          _ScheduleRow(
            icon: Icons.upcoming_outlined,
            label: 'Due Tomorrow',
            count: dueTomorrow,
          ),
          const SizedBox(height: 12),
          _ScheduleRow(
            icon: Icons.date_range_outlined,
            label: 'Due This Week',
            count: dueThisWeek,
          ),
        ],
      ),
    );
  }
}

class _ScheduleRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final int count;
  final bool highlight;

  const _ScheduleRow({
    required this.icon,
    required this.label,
    required this.count,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: AppTheme.secondary),
        const SizedBox(width: 12),
        Expanded(
          child: Text(label, style: Theme.of(context).textTheme.bodyLarge),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: highlight
                ? AppTheme.accent.withValues(alpha: 0.2)
                : AppTheme.background,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: highlight
                  ? AppTheme.accent
                  : AppTheme.secondary.withValues(alpha: 0.3),
            ),
          ),
          child: Text(
            '$count',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: highlight ? AppTheme.accent : AppTheme.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

class _RecordCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _RecordCard({
    required this.icon,
    required this.label,
    required this.value,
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
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppTheme.accent.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: Center(child: Icon(icon, size: 24, color: AppTheme.accent)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: Theme.of(context).textTheme.bodyMedium),
                const SizedBox(height: 4),
                Text(value, style: Theme.of(context).textTheme.headlineMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FidelProgressCard extends StatelessWidget {
  final int mastered;
  final int practiced;
  final int total;

  const _FidelProgressCard({
    required this.mastered,
    required this.practiced,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    final progress = total > 0 ? mastered / total : 0.0;
    final percentage = (progress * 100).toInt();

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
              Row(
                children: [
                  const Icon(
                    Icons.grid_view,
                    size: 20,
                    color: AppTheme.primary,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'PROGRESS',
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                ],
              ),
              Text(
                '$percentage%',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppTheme.accent,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: AppTheme.background,
              valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.success),
              minHeight: 12,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _StatBadge(
                label: 'Mastered',
                value: '$mastered / $total',
                color: AppTheme.success,
              ),
              const SizedBox(width: 16),
              _StatBadge(
                label: 'Practiced',
                value: '$practiced',
                color: AppTheme.accent,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatBadge extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _StatBadge({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: AppTheme.secondary,
            fontSize: 10,
          ),
        ),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: color.withValues(alpha: 0.5), width: 0.5),
          ),
          child: Text(
            value,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
