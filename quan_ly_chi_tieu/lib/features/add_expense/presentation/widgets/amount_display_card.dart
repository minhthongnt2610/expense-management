import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_values.dart';
import '../../../../core/extensions/number_extensions.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/enums/currency_type.dart';

/// Amount display card showing current input amount.
class AmountDisplayCard extends StatelessWidget {
  final String amount;
  final CurrencyType currency;

  const AmountDisplayCard({
    super.key,
    required this.amount,
    required this.currency,
  });

  @override
  Widget build(BuildContext context) {
    final displayAmount = double.tryParse(amount) ?? 0;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        vertical: AppValues.spaceXL,
        horizontal: AppValues.spaceLG,
      ),
      decoration: BoxDecoration(
        color: AppColors.primarySurface,
        borderRadius: BorderRadius.circular(AppValues.radiusXL),
      ),
      child: Column(
        children: [
          // ─── Date ──────────────────────────────────────────
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Hôm nay, ${TimeOfDay.now().format(context)}',
                style: AppTextStyles.bodySmall,
              ),
              const SizedBox(width: AppValues.spaceXS),
              Icon(
                Icons.schedule,
                size: AppValues.iconSM,
                color: AppColors.textTertiary,
              ),
            ],
          ),
          const SizedBox(height: AppValues.spaceMD),

          // ─── Amount ────────────────────────────────────────
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                displayAmount.toVND(),
                style: AppTextStyles.amountLarge,
              ),
              const SizedBox(width: AppValues.spaceXS),
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  currency.code == 'VND' ? 'đ' : '\$',
                  style: AppTextStyles.titleMedium.copyWith(
                    color: AppColors.primaryDark,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
