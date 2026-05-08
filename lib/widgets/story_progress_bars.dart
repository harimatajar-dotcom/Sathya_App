import 'package:flutter/material.dart';

class StoryProgressBars extends StatelessWidget {
  final int total;
  final int currentIndex;
  final double currentProgress;

  const StoryProgressBars({
    super.key,
    required this.total,
    required this.currentIndex,
    required this.currentProgress,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(total, (i) {
        final value = i < currentIndex
            ? 1.0
            : i == currentIndex
                ? currentProgress.clamp(0.0, 1.0)
                : 0.0;
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(2),
              child: LinearProgressIndicator(
                value: value,
                backgroundColor: Colors.white.withValues(alpha: 0.28),
                valueColor:
                    const AlwaysStoppedAnimation<Color>(Colors.white),
                minHeight: 3,
              ),
            ),
          ),
        );
      }),
    );
  }
}
