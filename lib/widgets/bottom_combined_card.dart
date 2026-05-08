import 'dart:ui';

import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';
import '../core/constants/app_dimensions.dart';
import '../core/constants/app_strings.dart';
import '../core/constants/app_text_styles.dart';
import '../core/theme/app_palette.dart';

class BottomCombinedCard extends StatefulWidget {
  final bool radioLive;
  final VoidCallback? onTuneIn;
  final VoidCallback? onTodayTap;

  const BottomCombinedCard({
    super.key,
    required this.radioLive,
    this.onTuneIn,
    this.onTodayTap,
  });

  @override
  State<BottomCombinedCard> createState() => _BottomCombinedCardState();
}

class _BottomCombinedCardState extends State<BottomCombinedCard>
    with TickerProviderStateMixin {
  static const double _radioRowEstimatedHeight = 56.0;

  late final AnimationController _controller;
  late final Animation<double> _curved;
  late final AnimationController _spinController;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 420),
    );
    _curved = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOutCubic,
      reverseCurve: Curves.easeInOutCubic,
    );
    _spinController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    _spinController.dispose();
    super.dispose();
  }

  bool get _isExpanded => _controller.value > 0.5;

  void _toggle() {
    _isExpanded ? _controller.reverse() : _controller.forward();
  }

  void _handleDragUpdate(DragUpdateDetails details) {
    final dy = details.primaryDelta ?? 0;
    _controller.value -= dy / _radioRowEstimatedHeight;
  }

  void _handleDragEnd(DragEndDetails details) {
    final v = details.primaryVelocity ?? 0;
    if (v < -300) {
      _controller.forward();
    } else if (v > 300) {
      _controller.reverse();
    } else {
      _isExpanded ? _controller.forward() : _controller.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(AppDimensions.radiusCard),
        topRight: Radius.circular(AppDimensions.radiusCard),
      ),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
        child: Container(
          color: palette.todayCardBg.withValues(alpha: 0.55),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizeTransition(
                sizeFactor: _curved,
                axisAlignment: 1.0,
                child: FadeTransition(
                  opacity: _curved,
                  child: _RadioRow(
                    isLive: widget.radioLive,
                    onTuneIn: widget.onTuneIn,
                  ),
                ),
              ),
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: _toggle,
                onVerticalDragUpdate: _handleDragUpdate,
                onVerticalDragEnd: _handleDragEnd,
                child: _TodayRow(
                  palette: palette,
                  rotation: _controller,
                  spin: _spinController,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RadioRow extends StatelessWidget {
  final bool isLive;
  final VoidCallback? onTuneIn;

  const _RadioRow({required this.isLive, this.onTuneIn});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.tuneInCardBg.withValues(alpha: 0.82),
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingDefault,
        vertical: AppDimensions.paddingSmall,
      ),
      child: Row(
        children: [
          const Text('📻', style: TextStyle(fontSize: 22)),
          const SizedBox(width: AppDimensions.paddingMedium),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  AppStrings.radioLabel,
                  style: AppTextStyles.radioLabel,
                ),
                if (isLive)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      _LiveDot(),
                      SizedBox(width: 4),
                      Text(AppStrings.liveNow, style: AppTextStyles.liveNow),
                    ],
                  ),
              ],
            ),
          ),
          _TuneInPill(onTap: onTuneIn),
          const SizedBox(width: AppDimensions.paddingSmall),
          Container(
            width: 30,
            height: 30,
            decoration: const BoxDecoration(
              color: AppColors.accentDark,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: const Icon(Icons.mic, color: AppColors.white, size: 16),
          ),
        ],
      ),
    );
  }
}

class _TodayRow extends StatelessWidget {
  final AppPalette palette;
  final Animation<double> rotation;
  final Animation<double> spin;

  const _TodayRow({
    required this.palette,
    required this.rotation,
    required this.spin,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: palette.todayCardBg.withValues(alpha: 0.35),
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingDefault,
        vertical: AppDimensions.paddingSmall,
      ),
      child: Row(
        children: [
          RotationTransition(
            turns: spin,
            child: const Text('⌛', style: TextStyle(fontSize: 22)),
          ),
          const SizedBox(width: AppDimensions.paddingMedium),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  AppStrings.todayLabel,
                  style: AppTextStyles.todayTitle.copyWith(
                    color: palette.textPrimary,
                    fontSize: 16,
                  ),
                ),
                Text(
                  AppStrings.todaySubtitle,
                  style: AppTextStyles.todaySubtitle.copyWith(
                    color: palette.textMuted,
                  ),
                ),
              ],
            ),
          ),
          _ExpandHandle(rotation: rotation),
        ],
      ),
    );
  }
}

class _ExpandHandle extends StatelessWidget {
  final Animation<double> rotation;
  const _ExpandHandle({required this.rotation});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: rotation,
      builder: (_, __) {
        return Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: AppColors.accent,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppColors.accent.withValues(alpha: 0.35),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: Transform.rotate(
            angle: rotation.value * 3.14159,
            child: const Icon(
              Icons.keyboard_arrow_up,
              color: AppColors.black,
              size: 22,
            ),
          ),
        );
      },
    );
  }
}

class _LiveDot extends StatelessWidget {
  const _LiveDot();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 6,
      height: 6,
      decoration: const BoxDecoration(
        color: AppColors.regular,
        shape: BoxShape.circle,
      ),
    );
  }
}

class _TuneInPill extends StatelessWidget {
  final VoidCallback? onTap;
  const _TuneInPill({this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.tuneInPill,
      borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
        child: Container(
          height: AppDimensions.pillHeight - 4,
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.paddingMedium,
          ),
          alignment: Alignment.center,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Icon(Icons.play_arrow, size: 14, color: AppColors.white),
              SizedBox(width: 2),
              Text(AppStrings.tuneIn, style: AppTextStyles.tuneInPill),
            ],
          ),
        ),
      ),
    );
  }
}
