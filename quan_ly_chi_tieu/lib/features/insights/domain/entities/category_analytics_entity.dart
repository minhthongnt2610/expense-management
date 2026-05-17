import 'package:flutter/material.dart';

/// Analytics data for a single spending category.
class CategoryAnalyticsEntity {
  final String categoryId;
  final String categoryName;
  final IconData icon;
  final Color color;
  final double totalAmount;
  final double percentage;

  const CategoryAnalyticsEntity({
    required this.categoryId,
    required this.categoryName,
    required this.icon,
    required this.color,
    required this.totalAmount,
    required this.percentage,
  });
}

/// Aggregated expense analytics for the insights screen.
class ExpenseAnalyticsEntity {
  final double totalIncome;
  final double totalExpense;
  final List<CategoryAnalyticsEntity> categoryBreakdown;

  const ExpenseAnalyticsEntity({
    required this.totalIncome,
    required this.totalExpense,
    required this.categoryBreakdown,
  });
}
