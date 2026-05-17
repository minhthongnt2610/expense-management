import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_values.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/enums/currency_type.dart';

/// Currency toggle switch between VND and USD.
class CurrencySwitch extends StatelessWidget {
  final CurrencyType currentCurrency;
  final double convertedAmount;
  final VoidCallback onToggle;

  const CurrencySwitch({
    super.key,
    required this.currentCurrency,
    required this.convertedAmount,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // ─── Label ───────────────────────────────────────────
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Chuyển đổi tiền tệ', style: AppTextStyles.bodyMedium),
            Switch(
              value: currentCurrency == CurrencyType.usd,
              activeColor: AppColors.primary,
              onChanged: (_) => onToggle(),
            ),
          ],
        ),
        const SizedBox(height: AppValues.spaceSM),

        // ─── Currency Chips ──────────────────────────────────
        Row(
          children: [
            _CurrencyChip(
              label: 'VND',
              isSelected: currentCurrency == CurrencyType.vnd,
            ),
            const SizedBox(width: AppValues.spaceSM),
            Icon(Icons.currency_exchange, size: AppValues.iconMD,
              color: AppColors.textTertiary),
            const SizedBox(width: AppValues.spaceSM),
            _CurrencyChip(
              label: 'USD',
              isSelected: currentCurrency == CurrencyType.usd,
            ),
          ],
        ),
        const SizedBox(height: AppValues.spaceMD),

        // ─── Swap Button ─────────────────────────────────────
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: onToggle,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.darkCard,
              foregroundColor: AppColors.darkCardText,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppValues.radiusMD),
              ),
              minimumSize: const Size.fromHeight(40),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.swap_horiz, size: AppValues.iconMD),
                const SizedBox(width: AppValues.spaceSM),
                const Text('Đổi'),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppValues.spaceSM),

        // ─── Converted Amount ─────────────────────────────────
        Row(
          children: [
            Text('QUY ĐỔI', style: AppTextStyles.labelSmall),
            const SizedBox(width: AppValues.spaceSM),
            Text(
              convertedAmount.toStringAsFixed(2),
              style: AppTextStyles.titleMedium.copyWith(
                color: AppColors.primaryDark,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _CurrencyChip extends StatelessWidget {
  final String label;
  final bool isSelected;

  const _CurrencyChip({
    required this.label,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppValues.spaceMD,
        vertical: AppValues.spaceXS,
      ),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primary : AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(AppValues.radiusSM),
        border: Border.all(
          color: isSelected ? AppColors.primaryDark : AppColors.border,
        ),
      ),
      child: Text(
        '$label ▾',
        style: AppTextStyles.labelMedium.copyWith(
          color: isSelected ? AppColors.textPrimary : AppColors.textSecondary,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
