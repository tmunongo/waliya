import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../application/providers/providers.dart';
import '../theme/app_theme.dart';
import 'tower_view.dart';

class ResultView extends ConsumerWidget {
  final bool success;

  const ResultView({super.key, required this.success});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final floorRun = ref.watch(floorRunProvider);

    if (floorRun == null) {
      return const Scaffold(body: Center(child: Text('No data')));
    }

    final correctCount = floorRun.correctCount;
    final totalCount = floorRun.challenges.length;
    final accuracy = (correctCount / totalCount * 100).toInt();

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Result title
              Text(
                success ? 'FLOOR CLEARED' : 'FLOOR FAILED',
                style: Theme.of(context).textTheme.displayMedium?.copyWith(
                  color: success ? AppTheme.success : AppTheme.error,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),

              Text(
                'Floor ${floorRun.floorNumber}',
                style: Theme.of(context).textTheme.bodyMedium,
              ),

              const SizedBox(height: 48),

              // Stats
              _StatRow(label: 'CORRECT', value: '$correctCount / $totalCount'),
              const SizedBox(height: 16),
              _StatRow(label: 'ACCURACY', value: '$accuracy%'),
              const SizedBox(height: 16),
              _StatRow(
                label: 'PERFECT',
                value: floorRun.isPerfect ? 'YES' : 'NO',
              ),

              const Spacer(),

              // Actions
              // Actions
              if (success) ...[
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      ref.read(floorRunProvider.notifier).resetFloor();
                      final nextFloor = floorRun.floorNumber + 1;
                      ref.read(floorRunProvider.notifier).startFloor(nextFloor);
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(builder: (_) => const FloorView()),
                      );
                    },
                    child: const Text('NEXT FLOOR'),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () {
                      ref.read(floorRunProvider.notifier).resetFloor();
                      Navigator.of(context).pushAndRemoveUntil(
                        MaterialPageRoute(builder: (_) => const TowerView()),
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
                    child: const Text('RETURN TO TOWER'),
                  ),
                ),
              ] else ...[
                // Failure Actions
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      // Retry the same floor
                      ref.read(floorRunProvider.notifier).resetFloor();
                      ref
                          .read(floorRunProvider.notifier)
                          .startFloor(floorRun.floorNumber);
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(builder: (_) => const FloorView()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primary,
                      foregroundColor: AppTheme.background,
                    ),
                    child: const Text('RETRY FLOOR'),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () {
                      ref.read(floorRunProvider.notifier).resetFloor();
                      Navigator.of(context).pushAndRemoveUntil(
                        MaterialPageRoute(builder: (_) => const TowerView()),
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
                    child: const Text('RETURN TO TOWER'),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _StatRow extends StatelessWidget {
  final String label;
  final String value;

  const _StatRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: Theme.of(context).textTheme.bodyMedium),
        Text(value, style: Theme.of(context).textTheme.headlineMedium),
      ],
    );
  }
}

// Forward declaration placeholder
class FloorView extends StatelessWidget {
  const FloorView({super.key});

  @override
  Widget build(BuildContext context) => const Scaffold();
}
