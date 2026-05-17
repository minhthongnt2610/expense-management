import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_values.dart';
import '../../../../core/extensions/number_extensions.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/budget_entity.dart';

/// Budget progress card showing spending vs budget limit.
class BudgetProgressCard extends StatelessWidget {
  final BudgetEntity budget;

  const BudgetProgressCard({super.key, required this.budget});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppValues.spaceLG),
      decoration: BoxDecoration(
        color: AppColors.primarySurface,
        borderRadius: BorderRadius.circular(AppValues.radiusXL),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ─── Header ────────────────────────────────────────
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(budget.name, style: AppTextStyles.titleSmall),
              Text(
                '${budget.progressText} đã dùng',
                style: AppTextStyles.labelMedium.copyWith(
                  color: AppColors.primaryDark,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppValues.spaceMD),

          // ─── Progress Bar ──────────────────────────────────
          ClipRRect(
            borderRadius: BorderRadius.circular(AppValues.radiusFull),
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: budget.progress),
              duration: const Duration(milliseconds: AppValues.animSlow),
              curve: Curves.easeInOut,
              builder: (context, value, _) {
                return LinearProgressIndicator(
                  value: value,
                  minHeight: 8,
                  backgroundColor: AppColors.surface,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    value > 0.8 ? AppColors.expense : AppColors.primaryDark,
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: AppValues.spaceSM),

          // ─── Description ───────────────────────────────────
          Text(
            'Bạn còn ${budget.remaining.toVND()}đ cho tuần này. Cố lên!',
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
