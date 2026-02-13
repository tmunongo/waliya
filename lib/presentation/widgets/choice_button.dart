import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../domain/entities/challenge.dart';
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

class _ChoiceButtonState extends State<ChoiceButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    Color borderColor = AppTheme.secondary;
    Color backgroundColor = AppTheme.background;

    if (widget.isRevealed) {
      if (widget.choice.correct) {
        borderColor = AppTheme.success;
        backgroundColor = AppTheme.success.withValues(alpha: 0.1);
      } else if (widget.isSelected) {
        borderColor = AppTheme.error;
        backgroundColor = AppTheme.error.withValues(alpha: 0.1);
      }
    }

    return GestureDetector(
      onTapDown: (_) {
        if (!widget.isRevealed) {
          setState(() => _isPressed = true);
          HapticFeedback.lightImpact();
        }
      },
      onTapUp: (_) {
        setState(() => _isPressed = false);
      },
      onTapCancel: () {
        setState(() => _isPressed = false);
      },
      onTap: widget.isRevealed ? null : widget.onTap,
      child: AnimatedContainer(
        duration: AppTheme.quickTransition,
        curve: AppTheme.defaultCurve,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
        decoration: BoxDecoration(
          color: backgroundColor,
          border: Border.all(color: borderColor, width: 2),
          borderRadius: BorderRadius.circular(12),
        ),
        transform: Matrix4.diagonal3Values(
          _isPressed ? 0.98 : 1.0,
          _isPressed ? 0.98 : 1.0,
          1.0,
        ),
        child: Text(
          widget.choice.text,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: widget.isRevealed && widget.choice.correct
                ? AppTheme.success
                : AppTheme.primary,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
