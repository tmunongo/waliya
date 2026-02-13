import 'package:flutter/material.dart';

import '../../domain/entities/challenge.dart';
import '../../domain/enums/challenge_type.dart';
import '../theme/app_theme.dart';

class ChallengeCard extends StatefulWidget {
  final Challenge challenge;

  const ChallengeCard({super.key, required this.challenge});

  @override
  State<ChallengeCard> createState() => _ChallengeCardState();
}

class _ChallengeCardState extends State<ChallengeCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  String? _previousChallengeId;

  @override
  void initState() {
    super.initState();
    _previousChallengeId = widget.challenge.id;

    _controller = AnimationController(
      duration: AppTheme.normalTransition,
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.1),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    _controller.forward();
  }

  @override
  void didUpdateWidget(ChallengeCard oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Animate when challenge changes
    if (widget.challenge.id != _previousChallengeId) {
      _controller.reset();
      _controller.forward();
      _previousChallengeId = widget.challenge.id;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Challenge type indicator
            Text(
              widget.challenge.type.displayName.toUpperCase(),
              style: Theme.of(
                context,
              ).textTheme.labelLarge?.copyWith(color: AppTheme.secondary),
            ),
            const SizedBox(height: 32),

            // Prompt
            Text(
              widget.challenge.prompt,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),

            // Display text (the Amharic or target text)
            AnimatedContainer(
              duration: AppTheme.normalTransition,
              curve: AppTheme.defaultCurve,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppTheme.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: AppTheme.secondary.withValues(alpha: 0.3),
                  width: 1,
                ),
              ),
              child: Text(
                widget.challenge.displayText,
                style: Theme.of(
                  context,
                ).textTheme.displaySmall?.copyWith(fontWeight: FontWeight.w400),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
