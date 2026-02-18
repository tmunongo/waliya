import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'application/providers/data_providers.dart';
import 'data/data_sources/local_db_source.dart';
import 'domain/services/notification_service.dart';
import 'presentation/navigation/app_router.dart';
import 'presentation/theme/app_theme.dart';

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
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      title: 'Terara Tower',
      theme: AppTheme.darkTheme,
      routerConfig: router,
      debugShowCheckedModeBanner: false,
    );
  }
}
