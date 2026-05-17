import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_values.dart';
import '../../../../core/extensions/number_extensions.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Header showing total income, expenses and balance in clear cards.
class IncomeExpenseHeader extends StatelessWidget {
  final double totalIncome;
  final double totalExpense;

  const IncomeExpenseHeader({
    super.key,
    required this.totalIncome,
    required this.totalExpense,
  });

  @override
  Widget build(BuildContext context) {
    final balance = totalIncome - totalExpense;

    return Column(
      children: [
        // ─── Balance Card ──────────────────────────────────
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppValues.spaceLG),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                balance >= 0
                    ? AppColors.income.withValues(alpha: 0.15)
                    : AppColors.expense.withValues(alpha: 0.15),
                balance >= 0
                    ? AppColors.income.withValues(alpha: 0.05)
                    : AppColors.expense.withValues(alpha: 0.05),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(AppValues.radiusXL),
            border: Border.all(
              color: balance >= 0
                  ? AppColors.income.withValues(alpha: 0.3)
                  : AppColors.expense.withValues(alpha: 0.3),
            ),
          ),
          child: Column(
            children: [
              Text(
                'Số dư tháng này',
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: AppValues.spaceXS),
              Text(
                '${balance >= 0 ? '+' : ''}${balance.toVND()}đ',
                style: AppTextStyles.headlineMedium.copyWith(
                  color: balance >= 0 ? AppColors.income : AppColors.expense,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppValues.spaceMD),

        // ─── Income / Expense Row ──────────────────────────
        Row(
          children: [
            Expanded(
              child: _StatCard(
                icon: Icons.arrow_downward_rounded,
                iconColor: AppColors.income,
                label: 'Thu nhập',
                amount: '${totalIncome.toVND()}đ',
                bgColor: AppColors.income.withValues(alpha: 0.1),
              ),
            ),
            const SizedBox(width: AppValues.spaceMD),
            Expanded(
              child: _StatCard(
                icon: Icons.arrow_upward_rounded,
                iconColor: AppColors.expense,
                label: 'Chi tiêu',
                amount: '${totalExpense.toVND()}đ',
                bgColor: AppColors.expense.withValues(alpha: 0.1),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final String amount;
  final Color bgColor;

  const _StatCard({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.amount,
    required this.bgColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppValues.spaceMD),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppValues.radiusLG),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular(AppValues.radiusMD),
                ),
                child: Icon(icon, color: iconColor, size: AppValues.iconMD),
              ),
              const SizedBox(width: AppValues.spaceSM),
              Text(
                label,
                style: AppTextStyles.labelMedium.copyWith(
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppValues.spaceSM),
          Text(
            amount,
            style: AppTextStyles.titleMedium.copyWith(
              fontWeight: FontWeight.w700,
              color: iconColor,
            ),
          ),
        ],
      ),
    );
  }
}
