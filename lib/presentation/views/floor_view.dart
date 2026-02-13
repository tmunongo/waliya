import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../application/providers/providers.dart';
import '../theme/app_theme.dart';
import '../widgets/challenge_card.dart';
import '../widgets/choice_button.dart';
import '../widgets/integrity_display.dart';

class FloorView extends ConsumerStatefulWidget {
  const FloorView({super.key});

  @override
  ConsumerState<FloorView> createState() => _FloorViewState();
}

class _FloorViewState extends ConsumerState<FloorView> {
  String? _selectedChoiceId;
  bool _isRevealed = false;

  @override
  Widget build(BuildContext context) {
    final floorRun = ref.watch(floorRunProvider);

    if (floorRun == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    // Check end conditions
    if (floorRun.hasFailed) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _navigateToResult(false);
      });
    } else if (floorRun.isComplete) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _navigateToResult(true);
      });
    }

    final challenge = floorRun.currentChallenge;
    if (challenge == null) {
      return const Scaffold(
        body: Center(child: Text('No challenge available')),
      );
    }

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              // Header: Floor number and integrity
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'FLOOR ${floorRun.floorNumber}',
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  IntegrityDisplay(
                    current: floorRun.integrity,
                    max: floorRun.maxIntegrity,
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Progress indicator
              LinearProgressIndicator(
                value:
                    floorRun.currentChallengeIndex / floorRun.challenges.length,
                backgroundColor: AppTheme.surface,
                valueColor: const AlwaysStoppedAnimation<Color>(
                  AppTheme.accent,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '${floorRun.currentChallengeIndex + 1} / ${floorRun.challenges.length}',
                style: Theme.of(context).textTheme.bodyMedium,
              ),

              const Spacer(),

              // Challenge display
              ChallengeCard(challenge: challenge),

              const Spacer(),

              // Choices
              ...challenge.choices.map((choice) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: ChoiceButton(
                    choice: choice,
                    isRevealed: _isRevealed,
                    isSelected: _selectedChoiceId == choice.id,
                    onTap: () => _handleChoiceTap(choice.id),
                  ),
                );
              }),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  void _handleChoiceTap(String choiceId) {
    if (_isRevealed) return;

    setState(() {
      _selectedChoiceId = choiceId;
      _isRevealed = true;
    });

    // Wait for feedback animation, then submit
    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) {
        ref.read(floorRunProvider.notifier).submitChoice(choiceId);

        setState(() {
          _selectedChoiceId = null;
          _isRevealed = false;
        });
      }
    });
  }

  void _navigateToResult(bool success) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => ResultView(success: success)),
    );
  }
}

// Import for ResultView (we'll create this next)
class ResultView extends StatelessWidget {
  final bool success;

  const ResultView({super.key, required this.success});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text(success ? 'Floor Cleared!' : 'Floor Failed')),
    );
  }
}
