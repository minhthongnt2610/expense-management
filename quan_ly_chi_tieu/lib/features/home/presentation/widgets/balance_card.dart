import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_values.dart';
import '../../../../core/extensions/number_extensions.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Dark balance card showing total wallet balance.
/// Includes quick action chips for recording income/expense.
class BalanceCard extends StatelessWidget {
  final double totalBalance;

  const BalanceCard({super.key, required this.totalBalance});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppValues.spaceXL),
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(AppValues.radiusXXL),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ─── Label ─────────────────────────────────────────
          Row(
            children: [
              Text(
                AppStrings.totalBalance,
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.darkCardText.withValues(alpha: 0.7),
                ),
              ),
              const SizedBox(width: AppValues.spaceXS),
              Icon(
                Icons.remove_red_eye_outlined,
                size: AppValues.iconSM,
                color: AppColors.darkCardText.withValues(alpha: 0.5),
              ),
            ],
          ),
          const SizedBox(height: AppValues.spaceSM),

          // ─── Amount ────────────────────────────────────────
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                totalBalance.toVND(),
                style: AppTextStyles.balanceAmount,
              ),
              const SizedBox(width: AppValues.spaceSM),
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text(
                  AppStrings.currency,
                  style: AppTextStyles.titleSmall.copyWith(
                    color: AppColors.darkCardText.withValues(alpha: 0.7),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppValues.spaceLG),

          // ─── Action Chips ──────────────────────────────────
          Row(
            children: [
              _ActionChip(
                label: AppStrings.record,
                icon: Icons.arrow_downward,
                color: AppColors.primary,
              ),
              const SizedBox(width: AppValues.spaceSM),
              _ActionChip(
                label: AppStrings.recordExpense,
                icon: Icons.arrow_upward,
                color: AppColors.darkCardText.withValues(alpha: 0.3),
                textColor: AppColors.darkCardText,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Small chip button inside the balance card.
class _ActionChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final Color? textColor;

  const _ActionChip({
    required this.label,
    required this.icon,
    required this.color,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppValues.spaceMD,
        vertical: AppValues.spaceSM,
      ),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(AppValues.radiusFull),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: AppValues.iconSM,
            color: textColor ?? AppColors.textPrimary,
          ),
          const SizedBox(width: AppValues.spaceXS),
          Text(
            label,
            style: AppTextStyles.labelMedium.copyWith(
              color: textColor ?? AppColors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
