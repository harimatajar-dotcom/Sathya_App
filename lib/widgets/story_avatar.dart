import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';
import '../core/constants/app_dimensions.dart';
import '../core/constants/app_text_styles.dart';
import '../core/theme/app_palette.dart';
import '../models/story_model.dart';

class StoryAvatar extends StatelessWidget {
  final StoryModel story;
  final VoidCallback? onTap;

  const StoryAvatar({super.key, required this.story, this.onTap});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
      child: SizedBox(
        width: 78,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _RingedThumbnail(thumbnailUrl: story.thumbnail),
            const SizedBox(height: AppDimensions.paddingSmall),
            Text(
              story.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: AppTextStyles.categoryLabel.copyWith(
                color: palette.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RingedThumbnail extends StatelessWidget {
  final String thumbnailUrl;
  const _RingedThumbnail({required this.thumbnailUrl});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Container(
      width: AppDimensions.categoryAvatarSize +
          AppDimensions.categoryRingWidth * 2,
      height: AppDimensions.categoryAvatarSize +
          AppDimensions.categoryRingWidth * 2,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: AppColors.regular,
          width: AppDimensions.categoryRingWidth,
        ),
      ),
      padding: const EdgeInsets.all(2),
      child: ClipOval(
        child: thumbnailUrl.isEmpty
            ? Container(color: palette.surfacePill)
            : Image.network(
                thumbnailUrl,
                fit: BoxFit.cover,
                loadingBuilder: (_, child, progress) {
                  if (progress == null) return child;
                  return Container(color: palette.surfacePill);
                },
                errorBuilder: (_, __, ___) => Container(
                  color: palette.surfacePill,
                  alignment: Alignment.center,
                  child: Icon(
                    Icons.play_circle_outline,
                    size: 22,
                    color: palette.textMuted,
                  ),
                ),
              ),
      ),
    );
  }
}

class StoryAvatarSkeleton extends StatelessWidget {
  const StoryAvatarSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return SizedBox(
      width: 78,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: AppDimensions.categoryAvatarSize +
                AppDimensions.categoryRingWidth * 2,
            height: AppDimensions.categoryAvatarSize +
                AppDimensions.categoryRingWidth * 2,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: palette.surfacePill,
              border: Border.all(
                color: palette.cardBorder,
                width: AppDimensions.categoryRingWidth,
              ),
            ),
          ),
          const SizedBox(height: AppDimensions.paddingSmall),
          Container(
            height: 10,
            width: 56,
            decoration: BoxDecoration(
              color: palette.surfacePill,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(height: 4),
          Container(
            height: 10,
            width: 40,
            decoration: BoxDecoration(
              color: palette.surfacePill,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ],
      ),
    );
  }
}
