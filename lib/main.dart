import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'application/providers/data_providers.dart';

void main() {
  runApp(
    const ProviderScope(  // Riverpod root
      child: AmharicTowerApp(),
    ),
  );
}

class AmharicTowerApp extends StatelessWidget {
  const AmharicTowerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Amharic Tower',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0A0A0A),
        primaryColor: Colors.white,
      ),
      home: const DataTestView(),
    );
  }
}

// Temporary test view to verify data loading
class DataTestView extends ConsumerWidget {
  const DataTestView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vocabAsync = ref.watch(vocabDataProvider);
    final fidelAsync = ref.watch(fidelDataProvider);

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Display vocab data status
            vocabAsync.when(
              data: (vocab) => Text(
                'Loaded ${vocab.length} vocab items',
                style: const TextStyle(fontSize: 20),
              ),
              loading: () => const CircularProgressIndicator(),
              error: (err, stack) => Text('Error: $err'),
            ),
            const SizedBox(height: 20),
            // Display fidel data status
            fidelAsync.when(
              data: (fidel) => Text(
                'Loaded ${fidel.length} fidel sets',
                style: const TextStyle(fontSize: 20),
              ),
              loading: () => const CircularProgressIndicator(),
              error: (err, stack) => Text('Error: $err'),
            ),
          ],
        ),
      ),
    );
  }
}