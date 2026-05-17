import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_values.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Custom numeric keypad widget for amount input.
/// Separated from page for reusability and SRP.
class NumericKeyboard extends StatelessWidget {
  final ValueChanged<String> onDigit;
  final VoidCallback onDelete;
  final VoidCallback? onDecimal;

  const NumericKeyboard({
    super.key,
    required this.onDigit,
    required this.onDelete,
    this.onDecimal,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 3,
      childAspectRatio: AppValues.keypadAspectRatio,
      crossAxisSpacing: AppValues.spaceSM,
      mainAxisSpacing: AppValues.spaceSM,
      children: [
        _KeypadButton(label: '1', onTap: () => onDigit('1')),
        _KeypadButton(label: '2', onTap: () => onDigit('2')),
        _KeypadButton(label: '3', onTap: () => onDigit('3')),
        _KeypadButton(label: '4', onTap: () => onDigit('4')),
        _KeypadButton(label: '5', onTap: () => onDigit('5')),
        _KeypadButton(label: '6', onTap: () => onDigit('6')),
        _KeypadButton(label: '7', onTap: () => onDigit('7')),
        _KeypadButton(label: '8', onTap: () => onDigit('8')),
        _KeypadButton(label: '9', onTap: () => onDigit('9')),
        _KeypadButton(
          label: '.',
          onTap: onDecimal ?? () {},
          isDisabled: onDecimal == null,
        ),
        _KeypadButton(label: '0', onTap: () => onDigit('0')),
        _KeypadButton(
          icon: Icons.backspace_outlined,
          onTap: onDelete,
          isAccent: true,
        ),
      ],
    );
  }
}

/// Individual keypad button with ripple effect.
class _KeypadButton extends StatelessWidget {
  final String? label;
  final IconData? icon;
  final VoidCallback onTap;
  final bool isAccent;
  final bool isDisabled;

  const _KeypadButton({
    this.label,
    this.icon,
    required this.onTap,
    this.isAccent = false,
    this.isDisabled = false,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isAccent ? AppColors.primaryDark : AppColors.surfaceVariant,
      borderRadius: BorderRadius.circular(AppValues.radiusMD),
      child: InkWell(
        onTap: isDisabled ? null : onTap,
        borderRadius: BorderRadius.circular(AppValues.radiusMD),
        child: Center(
          child: icon != null
              ? Icon(
                  icon,
                  color: isAccent ? AppColors.textOnPrimary : AppColors.textPrimary,
                  size: AppValues.icon,
                )
              : Text(
                  label ?? '',
                  style: AppTextStyles.headlineSmall.copyWith(
                    color: isDisabled
                        ? AppColors.textTertiary
                        : AppColors.textPrimary,
                  ),
                ),
        ),
      ),
    );
  }
}
