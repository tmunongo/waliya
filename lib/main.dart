import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'presentation/theme/app_theme.dart';
import 'presentation/views/tower_view.dart';

void main() {
  runApp(const ProviderScope(child: AmharicTowerApp()));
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
