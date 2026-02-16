import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../application/providers/data_providers.dart';
import '../../application/providers/fidel_practice_provider.dart';
import '../../domain/services/haptic_service.dart';
import '../theme/app_theme.dart';
import 'fidel_practice_view.dart';

class FidelTowerView extends ConsumerStatefulWidget {
  const FidelTowerView({super.key});

  @override
  ConsumerState<FidelTowerView> createState() => _FidelTowerViewState();
}

class _FidelTowerViewState extends ConsumerState<FidelTowerView>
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
    final fidelAsync = ref.watch(fidelDataProvider);
    final progressMap = ref.watch(allFidelProgressProvider);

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
                            'FIDEL PRACTICE',
                            style: Theme.of(context).textTheme.displaySmall,
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Padding(
                        padding: const EdgeInsets.only(left: 56),
                        child: Text(
                          'Master the Ge\'ez script, character by character',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ),

                // Fidel grid
                Expanded(
                  child: fidelAsync.when(
                    data: (fidelSets) {
                      return GridView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              childAspectRatio: 0.95,
                              crossAxisSpacing: 16,
                              mainAxisSpacing: 16,
                            ),
                        itemCount: fidelSets.length,
                        itemBuilder: (context, index) {
                          final fidelSet = fidelSets[index];
                          final progress = progressMap[fidelSet.base];

                          return _FidelTowerCard(
                            fidelSet: fidelSet,
                            progress: progress,
                            onTap: () => _startPractice(fidelSet.base),
                          );
                        },
                      );
                    },
                    loading: () => const Center(
                      child: CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(
                          AppTheme.accent,
                        ),
                      ),
                    ),
                    error: (err, stack) =>
                        Center(child: Text('Error loading fidel: $err')),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _startPractice(String fidelBase) async {
    HapticService.medium();

    await ref.read(fidelPracticeProvider.notifier).startPractice(fidelBase);

    if (mounted) {
      Navigator.of(context).push(
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) =>
              const FidelPracticeView(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            const begin = Offset(1.0, 0.0);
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
  }
}

class _FidelTowerCard extends StatelessWidget {
  final dynamic fidelSet; // FidelSet
  final dynamic progress; // FidelProgressModel?
  final VoidCallback onTap;

  const _FidelTowerCard({
    required this.fidelSet,
    required this.progress,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final masteryLevel = progress?.masteryLevel ?? 0.0;
    final practiceCount = progress?.practiceCount ?? 0;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: masteryLevel > 0.7
                ? AppTheme.accent.withValues(alpha: 0.5)
                : AppTheme.secondary.withValues(alpha: 0.3),
            width: masteryLevel > 0.7 ? 2 : 1,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Base fidel character
            Text(
              fidelSet.base,
              style: const TextStyle(fontSize: 48, fontWeight: FontWeight.w400),
            ),

            const SizedBox(height: 8),

            // First sound (for reference)
            Text(
              fidelSet.variations[0].sound,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppTheme.secondary,
                fontSize: 14,
              ),
            ),

            const SizedBox(height: 12),

            // Progress bar
            if (masteryLevel > 0) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: masteryLevel,
                  backgroundColor: AppTheme.background,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    masteryLevel > 0.7 ? AppTheme.success : AppTheme.accent,
                  ),
                  minHeight: 4,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Practiced $practiceCount ${practiceCount == 1 ? 'time' : 'times'}',
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontSize: 10),
              ),
            ] else ...[
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppTheme.accent.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  'NEW',
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: AppTheme.accent,
                    fontSize: 10,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
