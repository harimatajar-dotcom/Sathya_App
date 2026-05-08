import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  static const String _malayalamFamily = 'Noto Sans Malayalam';

  static const TextStyle brand = TextStyle(
    fontFamily: _malayalamFamily,
    fontSize: 20,
    fontWeight: FontWeight.w900,
    color: AppColors.accent,
    height: 1.0,
  );

  static const TextStyle brandSubtitle = TextStyle(
    fontSize: 7,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.4,
  );

  static const TextStyle livePill = TextStyle(
    fontSize: 9,
    fontWeight: FontWeight.w800,
    color: AppColors.white,
  );

  static const TextStyle streakNumber = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w800,
    color: AppColors.white,
  );

  static const TextStyle earnPillText = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w800,
    color: AppColors.black,
  );

  static const TextStyle categoryLabel = TextStyle(
    fontFamily: _malayalamFamily,
    fontSize: 11,
    fontWeight: FontWeight.w500,
    height: 1.25,
  );

  static const TextStyle nudgeTitle = TextStyle(
    fontFamily: _malayalamFamily,
    fontSize: 16,
    fontWeight: FontWeight.w800,
    color: AppColors.accent,
  );

  static const TextStyle nudgeBody = TextStyle(
    fontFamily: _malayalamFamily,
    fontSize: 12,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle scratchPill = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w800,
    color: AppColors.black,
  );

  static const TextStyle statusText = TextStyle(
    fontFamily: _malayalamFamily,
    fontSize: 12,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle refreshPill = TextStyle(
    fontFamily: _malayalamFamily,
    fontSize: 13,
    fontWeight: FontWeight.w700,
    color: AppColors.refreshPillFg,
  );

  static const TextStyle sourcePill = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle timeChip = TextStyle(
    fontFamily: _malayalamFamily,
    fontSize: 12,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle headline = TextStyle(
    fontFamily: _malayalamFamily,
    fontSize: 21,
    fontWeight: FontWeight.w800,
    height: 1.4,
  );

  static const TextStyle body = TextStyle(
    fontFamily: _malayalamFamily,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.55,
  );

  static const TextStyle readMoreLink = TextStyle(
    fontFamily: _malayalamFamily,
    fontSize: 13,
    fontWeight: FontWeight.w700,
    color: AppColors.accent,
  );

  static const TextStyle radioLabel = TextStyle(
    fontFamily: _malayalamFamily,
    fontSize: 16,
    fontWeight: FontWeight.w800,
    color: AppColors.black,
  );

  static const TextStyle liveNow = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w600,
    color: AppColors.black,
  );

  static const TextStyle tuneInPill = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w700,
    color: AppColors.white,
  );

  static const TextStyle todayTitle = TextStyle(
    fontFamily: _malayalamFamily,
    fontSize: 20,
    fontWeight: FontWeight.w800,
  );

  static const TextStyle todaySubtitle = TextStyle(
    fontFamily: _malayalamFamily,
    fontSize: 12,
    fontWeight: FontWeight.w500,
  );
}
