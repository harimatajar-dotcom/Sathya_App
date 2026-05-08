import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';
import '../core/constants/app_dimensions.dart';
import '../core/constants/app_strings.dart';
import '../core/constants/app_text_styles.dart';
import '../core/theme/app_palette.dart';

class StatusRow extends StatelessWidget {
  final VoidCallback? onRefresh;
  const StatusRow({super.key, this.onRefresh});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: const BoxDecoration(
            color: AppColors.regular,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: AppDimensions.paddingSmall),
        Text(
          AppStrings.justUpdated,
          style: AppTextStyles.statusText.copyWith(color: palette.textMuted),
        ),
        const Spacer(),
        _RefreshPill(onTap: onRefresh),
      ],
    );
  }
}

class _RefreshPill extends StatelessWidget {
  final VoidCallback? onTap;
  const _RefreshPill({this.onTap});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Material(
      color: isDark ? AppColors.refreshPillBgDark : AppColors.accentSoft,
      borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
        child: Container(
          height: AppDimensions.pillHeight,
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.paddingMedium,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
            border: Border.all(
              color: isDark
                  ? AppColors.refreshPillBorderDark
                  : AppColors.accent,
              width: 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Icon(
                Icons.refresh,
                size: 14,
                color: AppColors.refreshPillFg,
              ),
              SizedBox(width: 4),
              Text(AppStrings.refreshButton, style: AppTextStyles.refreshPill),
            ],
          ),
        ),
      ),
    );
  }
}
