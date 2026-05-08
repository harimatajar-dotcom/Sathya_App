import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';
import '../core/constants/app_dimensions.dart';
import '../core/theme/app_palette.dart';
import '../models/story_model.dart';
import 'story_avatar.dart';

class StoriesStrip extends StatefulWidget {
  final List<StoryModel> stories;
  final bool isLoading;
  final ValueChanged<StoryModel>? onStoryTap;

  const StoriesStrip({
    super.key,
    required this.stories,
    this.isLoading = false,
    this.onStoryTap,
  });

  @override
  State<StoriesStrip> createState() => _StoriesStripState();
}

class _StoriesStripState extends State<StoriesStrip> {
  final ScrollController _controller = ScrollController();
  double _progress = 0;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_handleScroll);
  }

  void _handleScroll() {
    if (!_controller.hasClients) return;
    final max = _controller.position.maxScrollExtent;
    if (max <= 0) {
      if (_progress != 0) setState(() => _progress = 0);
      return;
    }
    final next = (_controller.offset / max).clamp(0.0, 1.0);
    if ((next - _progress).abs() > 0.01) {
      setState(() => _progress = next);
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_handleScroll);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final showSkeletons = widget.stories.isEmpty && widget.isLoading;
    final itemCount = showSkeletons ? 5 : widget.stories.length;

    return Container(
      color: palette.scaffoldBg,
      height: AppDimensions.categoryStripHeight,
      child: Column(
        children: [
          Expanded(
            child: ListView.separated(
              controller: _controller,
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.paddingDefault,
                vertical: AppDimensions.paddingSmall,
              ),
              itemCount: itemCount,
              separatorBuilder: (_, __) =>
                  const SizedBox(width: AppDimensions.paddingMedium),
              itemBuilder: (_, i) {
                if (showSkeletons) return const StoryAvatarSkeleton();
                final story = widget.stories[i];
                return StoryAvatar(
                  story: story,
                  onTap: widget.onStoryTap == null
                      ? null
                      : () => widget.onStoryTap!(story),
                );
              },
            ),
          ),
          _ScrollIndicator(progress: _progress),
        ],
      ),
    );
  }
}

class _ScrollIndicator extends StatelessWidget {
  final double progress;
  const _ScrollIndicator({required this.progress});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingDefault,
        vertical: 4,
      ),
      child: LayoutBuilder(
        builder: (_, constraints) {
          const trackHeight = 2.0;
          final thumbWidth = constraints.maxWidth * 0.18;
          final maxOffset = constraints.maxWidth - thumbWidth;
          return Stack(
            children: [
              Container(
                height: trackHeight,
                decoration: BoxDecoration(
                  color: AppColors.darkBorder,
                  borderRadius: BorderRadius.circular(trackHeight),
                ),
              ),
              Positioned(
                left: maxOffset * progress,
                child: Container(
                  width: thumbWidth,
                  height: trackHeight,
                  decoration: BoxDecoration(
                    color: AppColors.accent,
                    borderRadius: BorderRadius.circular(trackHeight),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
