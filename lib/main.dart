import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'application/providers/data_providers.dart';
import 'data/data_sources/local_db_source.dart';
import 'presentation/theme/app_theme.dart';
import 'presentation/views/main_shell.dart';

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
      child: const TeraraTowerApp(),
    ),
  );
}

class TeraraTowerApp extends StatelessWidget {
  const TeraraTowerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Terara Tower',
      theme: AppTheme.darkTheme,
      home: const MainShell(),
      debugShowCheckedModeBanner: false,
    );
  }
}
