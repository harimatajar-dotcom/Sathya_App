import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';
import '../core/constants/app_dimensions.dart';
import '../core/constants/app_strings.dart';
import '../core/constants/app_text_styles.dart';
import '../core/theme/app_palette.dart';

class ScratchNudgeBanner extends StatelessWidget {
  final int pendingCards;
  final VoidCallback? onScratchTap;

  const ScratchNudgeBanner({
    super.key,
    required this.pendingCards,
    this.onScratchTap,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingMedium,
        vertical: AppDimensions.paddingSmall,
      ),
      decoration: BoxDecoration(
        color: isDark ? AppColors.nudgeBgDark : AppColors.accentSoft,
        borderRadius: BorderRadius.circular(AppDimensions.radiusLarge),
        border: Border.all(
          color: isDark ? AppColors.nudgeBorderDark : AppColors.accent,
          width: 1,
        ),
      ),
      child: Row(
        children: [
          _RedCardIcon(),
          const SizedBox(width: AppDimensions.paddingMedium),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '$pendingCards ${AppStrings.cardReady}',
                  style: AppTextStyles.nudgeTitle,
                ),
                Text(
                  AppStrings.scratchCta,
                  style: AppTextStyles.nudgeBody.copyWith(
                    color: palette.textMuted,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppDimensions.paddingSmall),
          _ScratchPill(onTap: onScratchTap),
        ],
      ),
    );
  }
}

class _RedCardIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        color: AppColors.scratchIconBg,
        borderRadius: BorderRadius.circular(AppDimensions.radiusSmall - 2),
      ),
      child: const Icon(
        Icons.credit_card,
        color: AppColors.white,
        size: 18,
      ),
    );
  }
}

class _ScratchPill extends StatelessWidget {
  final VoidCallback? onTap;
  const _ScratchPill({this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.accent,
      borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
        child: Container(
          height: AppDimensions.pillHeight,
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.paddingMedium,
          ),
          alignment: Alignment.center,
          child: const Text(
            AppStrings.scratchButton,
            style: AppTextStyles.scratchPill,
          ),
        ),
      ),
    );
  }
}
