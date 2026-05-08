import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';
import '../core/constants/app_dimensions.dart';
import '../core/constants/app_strings.dart';
import '../core/constants/app_text_styles.dart';
import '../core/theme/app_palette.dart';

class SathyamAppBar extends StatelessWidget implements PreferredSizeWidget {
  final bool isLive;
  final int streak;
  final bool hasUnreadNotifications;
  final bool isDarkMode;
  final VoidCallback? onBellTap;
  final VoidCallback? onEarnTap;
  final VoidCallback? onThemeToggle;

  const SathyamAppBar({
    super.key,
    required this.isLive,
    required this.streak,
    required this.hasUnreadNotifications,
    required this.isDarkMode,
    this.onBellTap,
    this.onEarnTap,
    this.onThemeToggle,
  });

  @override
  Size get preferredSize => const Size.fromHeight(AppDimensions.appBarHeight);

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return AppBar(
      backgroundColor: palette.scaffoldBg,
      surfaceTintColor: palette.scaffoldBg,
      elevation: 0,
      scrolledUnderElevation: 0,
      automaticallyImplyLeading: false,
      toolbarHeight: AppDimensions.appBarHeight,
      titleSpacing: AppDimensions.paddingMedium,
      title: Padding(
        padding: const EdgeInsets.only(right: AppDimensions.paddingSmall),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _BrandBlock(palette: palette),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (isLive) const _LivePill(),
                if (isLive) const SizedBox(width: 4),
                _StreakPill(count: streak),
                const SizedBox(width: 4),
                _CircleChip(
                  icon: Icons.notifications_outlined,
                  bg: palette.surfacePill,
                  iconColor: palette.textPrimary,
                  showDot: hasUnreadNotifications,
                  onTap: onBellTap,
                ),
                const SizedBox(width: 4),
                _EarnPill(onTap: onEarnTap),
                const SizedBox(width: 4),
                _CircleChip(
                  icon: isDarkMode ? Icons.wb_sunny : Icons.dark_mode,
                  bg: AppColors.themeTogglePill,
                  iconColor: AppColors.white,
                  onTap: onThemeToggle,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _BrandBlock extends StatelessWidget {
  final AppPalette palette;
  const _BrandBlock({required this.palette});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(AppStrings.brand, style: AppTextStyles.brand),
        const SizedBox(height: 1),
        Text(
          AppStrings.brandSubtitle,
          style: AppTextStyles.brandSubtitle.copyWith(
            color: palette.brandSubtitle,
          ),
        ),
      ],
    );
  }
}

class _LivePill extends StatelessWidget {
  const _LivePill();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppDimensions.pillCompact,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: AppColors.liveBadgeBg,
        borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
        border: Border.all(color: AppColors.liveBadgeBorder, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: const [
          _PulseDot(),
          SizedBox(width: 4),
          Text(AppStrings.live, style: AppTextStyles.livePill),
        ],
      ),
    );
  }
}

class _PulseDot extends StatelessWidget {
  const _PulseDot();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 6,
      height: 6,
      decoration: const BoxDecoration(
        color: AppColors.liveDot,
        shape: BoxShape.circle,
      ),
    );
  }
}

class _StreakPill extends StatelessWidget {
  final int count;
  const _StreakPill({required this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppDimensions.pillCompact,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: AppColors.streakBg,
        borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
        border: Border.all(color: AppColors.streakBorder, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('🌱', style: TextStyle(fontSize: 12)),
          const SizedBox(width: 4),
          Text('$count', style: AppTextStyles.streakNumber),
        ],
      ),
    );
  }
}

class _EarnPill extends StatelessWidget {
  final VoidCallback? onTap;
  const _EarnPill({this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.earnPill,
      borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
        child: Container(
          height: AppDimensions.pillCompact,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          alignment: Alignment.center,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Text('💰', style: TextStyle(fontSize: 12)),
              SizedBox(width: 4),
              Text(AppStrings.earn, style: AppTextStyles.earnPillText),
            ],
          ),
        ),
      ),
    );
  }
}

class _CircleChip extends StatelessWidget {
  final IconData icon;
  final Color bg;
  final Color iconColor;
  final bool showDot;
  final VoidCallback? onTap;

  const _CircleChip({
    required this.icon,
    required this.bg,
    required this.iconColor,
    this.showDot = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: bg,
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: AppDimensions.circleCompact,
          height: AppDimensions.circleCompact,
          child: Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none,
            children: [
              Icon(icon, size: 16, color: iconColor),
              if (showDot)
                Positioned(
                  right: 4,
                  top: 4,
                  child: Container(
                    width: 7,
                    height: 7,
                    decoration: BoxDecoration(
                      color: AppColors.breaking,
                      shape: BoxShape.circle,
                      border: Border.all(color: bg, width: 1.2),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
