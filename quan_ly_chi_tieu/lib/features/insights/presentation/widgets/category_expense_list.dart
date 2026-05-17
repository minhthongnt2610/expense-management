import 'package:flutter/material.dart';

import '../../../../core/constants/app_values.dart';
import '../../../../core/extensions/number_extensions.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/category_analytics_entity.dart';

/// List of category expenses with icons and amounts.
class CategoryExpenseList extends StatelessWidget {
  final List<CategoryAnalyticsEntity> categories;

  const CategoryExpenseList({super.key, required this.categories});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: categories.map((cat) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: AppValues.spaceSM),
          child: Row(
            children: [
              // ─── Icon ────────────────────────────────────
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: cat.color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppValues.radiusMD),
                ),
                child: Icon(cat.icon, color: cat.color, size: AppValues.iconMD),
              ),
              const SizedBox(width: AppValues.spaceMD),

              // ─── Name ────────────────────────────────────
              Expanded(
                child: Text(
                  cat.categoryName,
                  style: AppTextStyles.titleSmall,
                ),
              ),

              // ─── Amount ──────────────────────────────────
              Text(
                cat.totalAmount.toVND(),
                style: AppTextStyles.titleSmall.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
