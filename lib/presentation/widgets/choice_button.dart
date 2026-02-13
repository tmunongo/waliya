import 'package:flutter/material.dart';

import '../../domain/entities/challenge.dart';
import '../../domain/services/haptic_service.dart';
import '../theme/app_theme.dart';

class ChoiceButton extends StatefulWidget {
  final Choice choice;
  final VoidCallback onTap;
  final bool isRevealed;
  final bool isSelected;

  const ChoiceButton({
    super.key,
    required this.choice,
    required this.onTap,
    this.isRevealed = false,
    this.isSelected = false,
  });

  @override
  State<ChoiceButton> createState() => _ChoiceButtonState();
}

class _ChoiceButtonState extends State<ChoiceButton>
    with SingleTickerProviderStateMixin {
  bool _isPressed = false;
  late AnimationController _revealController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _revealController = AnimationController(
      duration: AppTheme.normalTransition,
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.02).animate(
      CurvedAnimation(parent: _revealController, curve: Curves.easeOutCubic),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _revealController, curve: Curves.easeOut),
    );
  }

  @override
  void didUpdateWidget(ChoiceButton oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.isRevealed && !oldWidget.isRevealed) {
      _revealController.forward();

      // Haptic feedback based on correctness
      if (widget.choice.correct) {
        HapticService.success();
      } else if (widget.isSelected) {
        HapticService.error();
      }
    }

    if (!widget.isRevealed && oldWidget.isRevealed) {
      _revealController.reverse();
    }
  }

  @override
  void dispose() {
    _revealController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Color borderColor = AppTheme.secondary;
    Color backgroundColor = AppTheme.background;
    Color textColor = AppTheme.primary;

    if (widget.isRevealed) {
      if (widget.choice.correct) {
        borderColor = AppTheme.success;
        backgroundColor = AppTheme.success.withValues(alpha: 0.1);
        textColor = AppTheme.success;
      } else if (widget.isSelected) {
        borderColor = AppTheme.error;
        backgroundColor = AppTheme.error.withValues(alpha: 0.1);
        textColor = AppTheme.error;
      }
    }

    return GestureDetector(
      onTapDown: (_) {
        if (!widget.isRevealed) {
          setState(() => _isPressed = true);
          HapticService.light();
        }
      },
      onTapUp: (_) {
        setState(() => _isPressed = false);
      },
      onTapCancel: () {
        setState(() => _isPressed = false);
      },
      onTap: widget.isRevealed
          ? null
          : () {
              HapticService.medium();
              widget.onTap();
            },
      child: AnimatedBuilder(
        animation: _revealController,
        builder: (context, child) {
          return Transform.scale(
            scale: _isPressed ? 0.98 : _scaleAnimation.value,
            child: AnimatedContainer(
              duration: AppTheme.quickTransition,
              curve: AppTheme.defaultCurve,
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
              decoration: BoxDecoration(
                color: backgroundColor,
                border: Border.all(color: borderColor, width: 2),
                borderRadius: BorderRadius.circular(12),
                boxShadow: widget.isRevealed && widget.choice.correct
                    ? [
                        BoxShadow(
                          color: AppTheme.success.withValues(
                            alpha: 0.3 * _fadeAnimation.value,
                          ),
                          blurRadius: 20,
                          spreadRadius: 2,
                        ),
                      ]
                    : null,
              ),
              child: Text(
                widget.choice.text,
                style: Theme.of(
                  context,
                ).textTheme.bodyLarge?.copyWith(color: textColor),
                textAlign: TextAlign.center,
              ),
            ),
          );
        },
      ),
    );
  }
}
