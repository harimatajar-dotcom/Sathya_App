import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../core/constants/app_colors.dart';
import '../core/constants/app_dimensions.dart';

class WhatsappShareButton extends StatelessWidget {
  final VoidCallback? onPressed;

  const WhatsappShareButton({super.key, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.whatsapp,
      shape: const CircleBorder(),
      elevation: 4,
      shadowColor: AppColors.whatsapp.withValues(alpha: 0.4),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onPressed,
        child: const SizedBox(
          width: AppDimensions.whatsappFabSize,
          height: AppDimensions.whatsappFabSize,
          child: Center(
            child: FaIcon(
              FontAwesomeIcons.whatsapp,
              color: AppColors.white,
              size: 22,
            ),
          ),
        ),
      ),
    );
  }
}
