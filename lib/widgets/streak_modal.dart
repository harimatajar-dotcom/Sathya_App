import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';
import '../core/constants/app_dimensions.dart';
import '../core/constants/app_strings.dart';
import '../models/streak_model.dart';

class StreakModal extends StatelessWidget {
  final StreakModel streak;
  final VoidCallback? onContinue;

  const StreakModal({super.key, required this.streak, this.onContinue});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingLarge,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.darkCard,
          borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
          border: Border.all(color: AppColors.darkBorder),
        ),
        padding: const EdgeInsets.fromLTRB(24, 28, 24, 22),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('🌱', style: TextStyle(fontSize: 56)),
            const SizedBox(height: AppDimensions.paddingDefault),
            _DaysCount(count: streak.currentDay),
            const SizedBox(height: AppDimensions.paddingSmall),
            const Text(
              '${AppStrings.streakContinues} 🌱',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: AppColors.white,
              ),
            ),
            const SizedBox(height: AppDimensions.paddingMedium),
            Text(
              '${streak.remainingDays} ${AppStrings.streakRemainingPrefix} 🎴',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: AppColors.textMutedDark,
                height: 1.5,
              ),
            ),
            const SizedBox(height: AppDimensions.paddingLarge),
            _StreakLabels(today: streak.currentDay, bonus: streak.bonusDay),
            const SizedBox(height: AppDimensions.paddingSmall),
            _StreakProgressBar(progress: streak.progress),
            const SizedBox(height: AppDimensions.paddingMedium),
            _DayPills(currentDay: streak.currentDay, bonusDay: streak.bonusDay),
            const SizedBox(height: AppDimensions.paddingLarge),
            _ContinueButton(onPressed: onContinue),
            const SizedBox(height: AppDimensions.paddingMedium),
            const Text(
              AppStrings.streakKeepGoing,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: AppColors.textMutedDark,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DaysCount extends StatelessWidget {
  final int count;
  const _DaysCount({required this.count});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          '$count',
          style: const TextStyle(
            fontSize: 56,
            fontWeight: FontWeight.w900,
            color: AppColors.white,
            height: 1.0,
          ),
        ),
        const SizedBox(width: 8),
        const Padding(
          padding: EdgeInsets.only(bottom: 8),
          child: Text(
            AppStrings.streakDays,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: AppColors.white,
            ),
          ),
        ),
      ],
    );
  }
}

class _StreakLabels extends StatelessWidget {
  final int today;
  final int bonus;
  const _StreakLabels({required this.today, required this.bonus});

  @override
  Widget build(BuildContext context) {
    const style = TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w600,
      color: AppColors.textMutedDark,
    );
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          '${AppStrings.streakToday} $today ${AppStrings.streakDays}',
          style: style,
        ),
        Text(
          '${AppStrings.streakBonus} $bonus ${AppStrings.streakDays}',
          style: style,
        ),
      ],
    );
  }
}

class _StreakProgressBar extends StatelessWidget {
  final double progress;
  const _StreakProgressBar({required this.progress});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
      child: LinearProgressIndicator(
        value: progress,
        minHeight: 8,
        backgroundColor: AppColors.darkPillBg,
        valueColor: const AlwaysStoppedAnimation<Color>(AppColors.accent),
      ),
    );
  }
}

class _DayPills extends StatelessWidget {
  final int currentDay;
  final int bonusDay;
  const _DayPills({required this.currentDay, required this.bonusDay});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(bonusDay, (i) {
        final dayNumber = i + 1;
        final isActive = dayNumber <= currentDay;
        return _DayPill(day: dayNumber, isActive: isActive);
      }),
    );
  }
}

class _DayPill extends StatelessWidget {
  final int day;
  final bool isActive;
  const _DayPill({required this.day, required this.isActive});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        color: isActive ? AppColors.accent : AppColors.darkPillBg,
        shape: BoxShape.circle,
        border: Border.all(
          color: isActive ? AppColors.accent : AppColors.darkBorder,
        ),
      ),
      alignment: Alignment.center,
      child: Text(
        '$day',
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w800,
          color: isActive ? AppColors.black : AppColors.textMutedDark,
        ),
      ),
    );
  }
}

class _ContinueButton extends StatelessWidget {
  final VoidCallback? onPressed;
  const _ContinueButton({this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Material(
        color: AppColors.accent,
        borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
          child: const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  AppStrings.streakContinue,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: AppColors.black,
                  ),
                ),
                SizedBox(width: 8),
                Icon(Icons.arrow_forward, size: 18, color: AppColors.black),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
