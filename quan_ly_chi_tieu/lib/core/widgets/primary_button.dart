import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_values.dart';
import '../theme/app_text_styles.dart';

/// Reusable primary CTA button with lime-green style.
/// Supports loading state and full-width layout.
class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isExpanded;
  final IconData? icon;

  const PrimaryButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.isExpanded = true,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final button = ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.textPrimary,
        disabledBackgroundColor: AppColors.disabled,
        minimumSize: isExpanded
            ? const Size.fromHeight(AppValues.buttonHeight)
            : const Size(0, AppValues.buttonHeight),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppValues.radiusRound),
        ),
        elevation: AppValues.elevationNone,
        padding: const EdgeInsets.symmetric(horizontal: AppValues.spaceXL),
      ),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: AppValues.animFast),
        child: isLoading
            ? const SizedBox(
                width: AppValues.iconMD,
                height: AppValues.iconMD,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.textPrimary,
                ),
              )
            : Row(
                mainAxisSize: isExpanded ? MainAxisSize.max : MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null) ...[
                    Icon(icon, size: AppValues.iconMD),
                    const SizedBox(width: AppValues.spaceSM),
                  ],
                  Text(text, style: AppTextStyles.buttonText.copyWith(
                    color: AppColors.textPrimary,
                  )),
                ],
              ),
      ),
    );

    return button;
  }
}
