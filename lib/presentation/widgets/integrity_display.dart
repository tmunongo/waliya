import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class IntegrityDisplay extends StatefulWidget {
  final int current;
  final int max;

  const IntegrityDisplay({super.key, required this.current, required this.max});

  @override
  State<IntegrityDisplay> createState() => _IntegrityDisplayState();
}

class _IntegrityDisplayState extends State<IntegrityDisplay>
    with TickerProviderStateMixin {
  late List<AnimationController> _controllers;
  late List<Animation<double>> _scaleAnimations;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(
      widget.max,
      (index) => AnimationController(
        duration: const Duration(milliseconds: 300),
        vsync: this,
      ),
    );

    _scaleAnimations = _controllers.map((controller) {
      return Tween<double>(
        begin: 1.0,
        end: 1.4,
      ).animate(CurvedAnimation(parent: controller, curve: Curves.easeOutBack));
    }).toList();
  }

  @override
  void didUpdateWidget(IntegrityDisplay oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Animate when integrity decreases
    if (widget.current < oldWidget.current) {
      final lostIndex = widget.current; // Index of the dot that was just lost
      if (lostIndex < _controllers.length) {
        _controllers[lostIndex].forward().then((_) {
          _controllers[lostIndex].reverse();
        });
      }
    }
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(widget.max, (index) {
        final isActive = index < widget.current;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: AnimatedBuilder(
            animation: _controllers[index],
            builder: (context, child) {
              return Transform.scale(
                scale: _scaleAnimations[index].value,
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
                    boxShadow: isActive
                        ? [
                            BoxShadow(
                              color: AppTheme.accent.withValues(alpha: 0.5),
                              blurRadius: 8,
                              spreadRadius: 1,
                            ),
                          ]
                        : null,
                  ),
                ),
              );
            },
          ),
        );
      }),
    );
  }
}
