import 'package:flutter/material.dart';

import '../../domain/entities/progression_state.dart';
import '../theme/app_theme.dart';

class TowerWidget extends StatefulWidget {
  final ProgressionState progression;
  final VoidCallback onFloorTap;

  const TowerWidget({
    super.key,
    required this.progression,
    required this.onFloorTap,
  });

  @override
  State<TowerWidget> createState() => _TowerWidgetState();
}

class _TowerWidgetState extends State<TowerWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();

    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.1).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _scrollController = ScrollController();

    // Scroll to current floor after build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToCurrentFloor();
    });
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(TowerWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.progression.currentFloor != widget.progression.currentFloor) {
      _scrollToCurrentFloor();
    }
  }

  void _scrollToCurrentFloor() {
    if (!_scrollController.hasClients) return;

    // Calculate position: each floor is 80px tall
    // Scroll so current floor is centered
    final floorHeight = 80.0;
    final currentFloorIndex = widget.progression.currentFloor - 1;
    final totalFloors =
        widget.progression.currentFloor + 5; // Show 5 locked floors ahead

    // Reverse order (bottom-to-top), so current floor position from bottom
    final targetPosition = (totalFloors - currentFloorIndex - 1) * floorHeight;

    // Center it by subtracting half viewport
    final viewportHeight = _scrollController.position.viewportDimension;
    final centeredPosition =
        targetPosition - (viewportHeight / 2) + (floorHeight / 2);

    _scrollController.animateTo(
      centeredPosition.clamp(
        _scrollController.position.minScrollExtent,
        _scrollController.position.maxScrollExtent,
      ),
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentFloor = widget.progression.currentFloor;
    final highestFloor = widget.progression.highestFloorReached;
    final totalFloorsToShow = currentFloor + 5; // Show 5 locked floors ahead

    return ListView.builder(
      controller: _scrollController,
      reverse: true, // Bottom-to-top scrolling
      itemCount: totalFloorsToShow,
      itemBuilder: (context, index) {
        // Reverse index for bottom-to-top
        final floorNumber = totalFloorsToShow - index;
        return _FloorSegment(
          floorNumber: floorNumber,
          isCurrent: floorNumber == currentFloor,
          isCompleted: floorNumber < currentFloor,
          isPerfect:
              floorNumber <= highestFloor &&
              widget.progression.perfectFloorsCount > 0, // Simplified check
          isLocked: floorNumber > currentFloor,
          pulseAnimation: _pulseAnimation,
          onTap: () {
            if (floorNumber == currentFloor) {
              widget.onFloorTap();
            }
          },
        );
      },
    );
  }
}

class _FloorSegment extends StatelessWidget {
  final int floorNumber;
  final bool isCurrent;
  final bool isCompleted;
  final bool isPerfect;
  final bool isLocked;
  final Animation<double> pulseAnimation;
  final VoidCallback onTap;

  const _FloorSegment({
    required this.floorNumber,
    required this.isCurrent,
    required this.isCompleted,
    required this.isPerfect,
    required this.isLocked,
    required this.pulseAnimation,
    required this.onTap,
  });

  Color _getFloorColor() {
    if (isLocked) {
      return AppTheme.secondary.withValues(alpha: 0.2);
    } else if (isCurrent) {
      return AppTheme.accent;
    } else if (isPerfect) {
      return AppTheme.ethiopianYellow;
    } else if (isCompleted) {
      return AppTheme.ethiopianGreen;
    }
    return AppTheme.secondary;
  }

  IconData _getFloorIcon() {
    if (isLocked) {
      return Icons.lock_outline;
    } else if (isCurrent) {
      return Icons.play_arrow;
    } else if (isPerfect) {
      return Icons.star;
    } else if (isCompleted) {
      return Icons.check_circle;
    }
    return Icons.circle_outlined;
  }

  @override
  Widget build(BuildContext context) {
    final floorColor = _getFloorColor();
    final icon = _getFloorIcon();

    Widget content = Container(
      height: 80,
      margin: const EdgeInsets.symmetric(horizontal: 40, vertical: 4),
      child: Stack(
        children: [
          // Floor platform
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              height: 4,
              decoration: BoxDecoration(
                color: floorColor,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          // Center content
          Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: floorColor, size: 24),
                const SizedBox(width: 12),
                Text(
                  'FLOOR $floorNumber',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: floorColor,
                    fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );

    // Add pulse animation to current floor
    if (isCurrent) {
      content = AnimatedBuilder(
        animation: pulseAnimation,
        builder: (context, child) {
          return Transform.scale(scale: pulseAnimation.value, child: child);
        },
        child: content,
      );
    }

    return GestureDetector(onTap: isCurrent ? onTap : null, child: content);
  }
}
