import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_values.dart';
import '../../../../core/extensions/number_extensions.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/enums/transaction_type.dart';

/// Row showing income and expense summary with icons.
class IncomeExpenseRow extends StatelessWidget {
  final double income;
  final double expense;

  const IncomeExpenseRow({
    super.key,
    required this.income,
    required this.expense,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _SummaryItem(
            icon: Icons.south_west,
            iconColor: AppColors.income,
            label: AppStrings.income.toUpperCase(),
            amount: income,
            type: TransactionType.income,
          ),
        ),
        const SizedBox(width: AppValues.space),
        Expanded(
          child: _SummaryItem(
            icon: Icons.north_east,
            iconColor: AppColors.expense,
            label: AppStrings.expense.toUpperCase(),
            amount: expense,
            type: TransactionType.expense,
          ),
        ),
      ],
    );
  }
}

class _SummaryItem extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final double amount;
  final TransactionType type;

  const _SummaryItem({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.amount,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppValues.space),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppValues.radiusXL),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(AppValues.radiusMD),
            ),
            child: Icon(icon, color: iconColor, size: AppValues.iconMD),
          ),
          const SizedBox(width: AppValues.spaceMD),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: AppTextStyles.labelSmall),
                const SizedBox(height: AppValues.spaceXXS),
                Text(
                  type.isIncome ? '+${amount.toCompactVND()}' : '-${amount.toCompactVND()}',
                  style: AppTextStyles.titleMedium.copyWith(
                    color: type.isIncome ? AppColors.income : AppColors.expense,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
