import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  final Color scaffoldBg;
  final Color cardBg;
  final Color cardBorder;
  final Color surfacePill;
  final Color textPrimary;
  final Color textMuted;
  final Color brandSubtitle;
  final Color sourcePillBg;
  final Color sourcePillFg;
  final Color todayCardBg;

  const AppPalette({
    required this.scaffoldBg,
    required this.cardBg,
    required this.cardBorder,
    required this.surfacePill,
    required this.textPrimary,
    required this.textMuted,
    required this.brandSubtitle,
    required this.sourcePillBg,
    required this.sourcePillFg,
    required this.todayCardBg,
  });

  static const AppPalette dark = AppPalette(
    scaffoldBg: AppColors.darkBg,
    cardBg: AppColors.darkCard,
    cardBorder: AppColors.darkBorder,
    surfacePill: AppColors.darkPillBg,
    textPrimary: AppColors.textOnDark,
    textMuted: AppColors.textMutedDark,
    brandSubtitle: AppColors.textMutedDark,
    sourcePillBg: AppColors.darkPillBg,
    sourcePillFg: AppColors.textOnDark,
    todayCardBg: AppColors.todayCardDarkBg,
  );

  static const AppPalette light = AppPalette(
    scaffoldBg: AppColors.lightBg,
    cardBg: AppColors.lightCard,
    cardBorder: AppColors.lightBorder,
    surfacePill: AppColors.lightPillBg,
    textPrimary: AppColors.textOnLight,
    textMuted: AppColors.textMutedLight,
    brandSubtitle: AppColors.textMutedLight,
    sourcePillBg: AppColors.lightPillBg,
    sourcePillFg: AppColors.textOnLight,
    todayCardBg: AppColors.todayCardLightBg,
  );

  @override
  AppPalette copyWith({
    Color? scaffoldBg,
    Color? cardBg,
    Color? cardBorder,
    Color? surfacePill,
    Color? textPrimary,
    Color? textMuted,
    Color? brandSubtitle,
    Color? sourcePillBg,
    Color? sourcePillFg,
    Color? todayCardBg,
  }) {
    return AppPalette(
      scaffoldBg: scaffoldBg ?? this.scaffoldBg,
      cardBg: cardBg ?? this.cardBg,
      cardBorder: cardBorder ?? this.cardBorder,
      surfacePill: surfacePill ?? this.surfacePill,
      textPrimary: textPrimary ?? this.textPrimary,
      textMuted: textMuted ?? this.textMuted,
      brandSubtitle: brandSubtitle ?? this.brandSubtitle,
      sourcePillBg: sourcePillBg ?? this.sourcePillBg,
      sourcePillFg: sourcePillFg ?? this.sourcePillFg,
      todayCardBg: todayCardBg ?? this.todayCardBg,
    );
  }

  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) return this;
    return AppPalette(
      scaffoldBg: Color.lerp(scaffoldBg, other.scaffoldBg, t)!,
      cardBg: Color.lerp(cardBg, other.cardBg, t)!,
      cardBorder: Color.lerp(cardBorder, other.cardBorder, t)!,
      surfacePill: Color.lerp(surfacePill, other.surfacePill, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      brandSubtitle: Color.lerp(brandSubtitle, other.brandSubtitle, t)!,
      sourcePillBg: Color.lerp(sourcePillBg, other.sourcePillBg, t)!,
      sourcePillFg: Color.lerp(sourcePillFg, other.sourcePillFg, t)!,
      todayCardBg: Color.lerp(todayCardBg, other.todayCardBg, t)!,
    );
  }
}

extension AppPaletteX on BuildContext {
  AppPalette get palette => Theme.of(this).extension<AppPalette>()!;
}
