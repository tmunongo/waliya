import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'application/providers/providers.dart';

void main() {
  runApp(const ProviderScope(child: AmharicTowerApp()));
}

class AmharicTowerApp extends StatelessWidget {
  const AmharicTowerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Amharic Tower',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0A0A0A),
      ),
      home: const ProviderTestView(),
    );
  }
}

class ProviderTestView extends ConsumerWidget {
  const ProviderTestView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progression = ref.watch(progressionProvider);
    final floorRun = ref.watch(floorRunProvider);

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Current Floor: ${progression.currentFloor}'),
            Text('Highest Floor: ${progression.highestFloorReached}'),
            const SizedBox(height: 20),
            if (floorRun == null)
              ElevatedButton(
                onPressed: () {
                  ref.read(floorRunProvider.notifier).startFloor(1);
                },
                child: const Text('Start Floor 1'),
              )
            else
              Text(
                'Floor ${floorRun.floorNumber} - Challenge ${floorRun.currentChallengeIndex + 1}/${floorRun.challenges.length}',
              ),
          ],
        ),
      ),
    );
  }
}
