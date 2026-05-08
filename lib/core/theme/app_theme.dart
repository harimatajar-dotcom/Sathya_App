import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../constants/app_colors.dart';
import 'app_palette.dart';

class AppTheme {
  AppTheme._();

  static const SystemUiOverlayStyle darkSystemBar = SystemUiOverlayStyle(
    statusBarColor: AppColors.accent,
    statusBarIconBrightness: Brightness.dark,
    statusBarBrightness: Brightness.light,
    systemNavigationBarColor: AppColors.darkBg,
    systemNavigationBarIconBrightness: Brightness.light,
  );

  static const SystemUiOverlayStyle lightSystemBar = SystemUiOverlayStyle(
    statusBarColor: AppColors.accent,
    statusBarIconBrightness: Brightness.dark,
    statusBarBrightness: Brightness.light,
    systemNavigationBarColor: AppColors.lightBg,
    systemNavigationBarIconBrightness: Brightness.dark,
  );

  static ThemeData get dark {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primarySeed,
        brightness: Brightness.dark,
      ).copyWith(
        primary: AppColors.accent,
        secondary: AppColors.accentDark,
        surface: AppColors.darkCard,
      ),
      scaffoldBackgroundColor: AppColors.darkBg,
      extensions: const [AppPalette.dark],
    );
    return base.copyWith(
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.darkBg,
        foregroundColor: AppColors.textOnDark,
        elevation: 0,
        scrolledUnderElevation: 0,
        systemOverlayStyle: darkSystemBar,
        centerTitle: false,
      ),
      splashFactory: InkSparkle.splashFactory,
    );
  }

  static ThemeData get light {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primarySeed,
        brightness: Brightness.light,
      ).copyWith(
        primary: AppColors.accent,
        secondary: AppColors.accentDark,
        surface: AppColors.lightCard,
      ),
      scaffoldBackgroundColor: AppColors.lightBg,
      extensions: const [AppPalette.light],
    );
    return base.copyWith(
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.lightBg,
        foregroundColor: AppColors.textOnLight,
        elevation: 0,
        scrolledUnderElevation: 0,
        systemOverlayStyle: lightSystemBar,
        centerTitle: false,
      ),
      splashFactory: InkSparkle.splashFactory,
    );
  }
}
