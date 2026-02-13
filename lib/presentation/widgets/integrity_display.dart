import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class IntegrityDisplay extends StatelessWidget {
  final int current;
  final int max;

  const IntegrityDisplay({super.key, required this.current, required this.max});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(max, (index) {
        final isActive = index < current;
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: AnimatedContainer(
            duration: AppTheme.normalTransition,
            curve: AppTheme.defaultCurve,
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isActive ? AppTheme.accent : AppTheme.surface,
              border: Border.all(
                color: isActive ? AppTheme.accent : AppTheme.secondary,
                width: 1.5,
              ),
            ),
          ),
        );
      }),
    );
  }
}
