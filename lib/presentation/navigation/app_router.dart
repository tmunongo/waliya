import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../application/providers/user_preferences_provider.dart';
import '../views/achievements_view.dart';
import '../views/daily_practice_view.dart';
import '../views/fidel_practice_view.dart';
import '../views/fidel_tower_view.dart';
import '../views/floor_view.dart';
import '../views/main_shell.dart';
import '../views/onboarding/onboarding_view.dart';
import '../views/onboarding/welcome_name_view.dart';
import '../views/settings_view.dart';
import '../views/statistics_view.dart';
import '../views/tower_view.dart';

// Keys for navigation state preservation
final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorTowerKey = GlobalKey<NavigatorState>(debugLabel: 'tower');
final _shellNavigatorPracticeKey = GlobalKey<NavigatorState>(
  debugLabel: 'practice',
);
final _shellNavigatorStatsKey = GlobalKey<NavigatorState>(debugLabel: 'stats');
final _shellNavigatorSettingsKey = GlobalKey<NavigatorState>(
  debugLabel: 'settings',
);

final appRouterProvider = Provider<GoRouter>((ref) {
  final preferences = ref.watch(userPreferencesProvider);

  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: preferences.hasCompletedOnboarding ? '/tower' : '/welcome',
    routes: [
      GoRoute(
        path: '/welcome',
        builder: (context, state) => const WelcomeNameView(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingView(),
      ),
      // Stateful Shell Route for Bottom Navigation
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return MainShell(navigationShell: navigationShell);
        },
        branches: [
          // Tower Branch
          StatefulShellBranch(
            navigatorKey: _shellNavigatorTowerKey,
            routes: [
              GoRoute(
                path: '/tower',
                builder: (context, state) => const TowerView(),
                routes: [
                  GoRoute(
                    path: 'fidel',
                    builder: (context, state) => const FidelTowerView(),
                  ),
                  GoRoute(
                    path: 'achievements',
                    builder: (context, state) => const AchievementsView(),
                  ),
                  // Removed floor route from shell
                ],
              ),
            ],
          ),
          // Practice Branch
          StatefulShellBranch(
            navigatorKey: _shellNavigatorPracticeKey,
            routes: [
              GoRoute(
                path: '/practice',
                builder: (context, state) => const DailyPracticeView(),
              ),
            ],
          ),
          // Statistics Branch
          StatefulShellBranch(
            navigatorKey: _shellNavigatorStatsKey,
            routes: [
              GoRoute(
                path: '/stats',
                builder: (context, state) => const StatisticsView(),
              ),
            ],
          ),
          // Settings Branch
          StatefulShellBranch(
            navigatorKey: _shellNavigatorSettingsKey,
            routes: [
              GoRoute(
                path: '/settings',
                builder: (context, state) => const SettingsView(),
              ),
            ],
          ),
        ],
      ),
      // Full screen routes (outside shell)
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: '/fidel_practice',
        builder: (context, state) => const FidelPracticeView(),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: '/floor',
        builder: (context, state) => const FloorView(),
      ),
    ],
  );
});
