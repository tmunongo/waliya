import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'application/providers/data_providers.dart';
import 'data/data_sources/local_db_source.dart';
import 'presentation/theme/app_theme.dart';
import 'presentation/views/tower_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive
  final dbSource = LocalDbSource();
  await dbSource.initialize();

  runApp(
    ProviderScope(
      overrides: [
        // Provide the initialized database source
        localDbSourceProvider.overrideWithValue(dbSource),
      ],
      child: const AmharicTowerApp(),
    ),
  );
}

class AmharicTowerApp extends StatelessWidget {
  const AmharicTowerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Amharic Tower',
      theme: AppTheme.darkTheme,
      home: const TowerView(),
      debugShowCheckedModeBanner: false,
    );
  }
}
