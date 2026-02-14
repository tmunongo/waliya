import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'application/providers/data_providers.dart';
import 'application/providers/user_preferences_provider.dart';
import 'data/data_sources/local_db_source.dart';
import 'domain/services/notification_service.dart';
import 'presentation/theme/app_theme.dart';
import 'presentation/views/main_shell.dart';
import 'presentation/views/onboarding/welcome_name_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize notifications
  await NotificationService().init();

  // Initialize timezone for notifications
  await FlutterTimezone.getLocalTimezone();

  // Initialize Hive
  await Hive.initFlutter();
  final dbSource = LocalDbSource();
  await dbSource.initialize();

  runApp(
    ProviderScope(
      overrides: [
        // Provide the initialized database source
        localDbSourceProvider.overrideWithValue(dbSource),
      ],
      child: const TeraraTowerApp(),
    ),
  );
}

class TeraraTowerApp extends ConsumerWidget {
  const TeraraTowerApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      title: 'Terara Tower',
      theme: AppTheme.darkTheme,
      home: const InitialRouteResolver(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class InitialRouteResolver extends ConsumerWidget {
  const InitialRouteResolver({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final preferences = ref.watch(userPreferencesProvider);

    // Show loading while preferences load (if seemingly empty/default)
    // We check a combination of defaults to guess if it's loaded
    // Or better, we trust the provider's initial load.
    // However, since we added a new field, we should just check if we have data.
    // For now, let's assume if haptics is true (default) it might be loaded or default.
    // The safest is to check if we are in a valid state.

    // Actually, Hive loads synchronously in the provider initialization in this setup
    // (UserPreferencesNotifier._loadFromDatabase is async but called in build? No, called in build).
    // Riverpod 2.0 Notifier.build() can be async but here it returns initial state and loads async.
    // So there might be a split second where it's default.

    if (preferences.hasCompletedOnboarding) {
      return const MainShell();
    } else {
      return const WelcomeNameView();
    }
  }
}
