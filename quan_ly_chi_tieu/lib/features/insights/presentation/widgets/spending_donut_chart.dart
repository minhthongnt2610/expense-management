import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_values.dart';
import '../../../../core/extensions/number_extensions.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/category_analytics_entity.dart';

/// Animated donut chart with legend showing spending breakdown by category.
class SpendingDonutChart extends StatelessWidget {
  final List<CategoryAnalyticsEntity> categories;
  final double totalExpense;

  const SpendingDonutChart({
    super.key,
    required this.categories,
    required this.totalExpense,
  });

  @override
  Widget build(BuildContext context) {
    if (categories.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(AppValues.spaceXL),
          child: Text(
            'Chưa có dữ liệu chi tiêu',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textTertiary,
            ),
          ),
        ),
      );
    }

    return Column(
      children: [
        // ─── Donut Chart ──────────────────────────────────────
        SizedBox(
          height: AppValues.chartSize,
          child: Stack(
            alignment: Alignment.center,
            children: [
              PieChart(
                PieChartData(
                  sectionsSpace: 3,
                  centerSpaceRadius: 55,
                  startDegreeOffset: -90,
                  sections: _buildSections(),
                  pieTouchData: PieTouchData(enabled: true),
                ),
                duration: const Duration(milliseconds: AppValues.animSlow),
                curve: Curves.easeInOut,
              ),
              // Center label
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '${totalExpense.toVND()}đ',
                    style: AppTextStyles.titleMedium.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Tổng chi tiêu',
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.textTertiary,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: AppValues.spaceLG),

        // ─── Legend ───────────────────────────────────────────
        Wrap(
          spacing: AppValues.spaceMD,
          runSpacing: AppValues.spaceSM,
          children: categories.map((cat) {
            return _LegendItem(
              color: cat.color,
              label: cat.categoryName,
              percentage: cat.percentage,
            );
          }).toList(),
        ),
      ],
    );
  }

  List<PieChartSectionData> _buildSections() {
    return categories.map((cat) {
      return PieChartSectionData(
        color: cat.color,
        value: cat.totalAmount,
        radius: 30,
        showTitle: cat.percentage >= 10,
        title: '${cat.percentage.toStringAsFixed(0)}%',
        titleStyle: AppTextStyles.labelSmall.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.w700,
          fontSize: 11,
        ),
        titlePositionPercentageOffset: 0.55,
      );
    }).toList();
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;
  final double percentage;

  const _LegendItem({
    required this.color,
    required this.label,
    required this.percentage,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: AppValues.spaceXS),
        Text(
          '$label ${percentage.toStringAsFixed(1)}%',
          style: AppTextStyles.bodySmall.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
