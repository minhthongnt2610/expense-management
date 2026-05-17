import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_values.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../../core/widgets/empty_widget.dart';
import '../../../../shared/widgets/finance_card.dart';
import '../providers/insights_provider.dart';
import '../widgets/spending_donut_chart.dart';
import '../widgets/income_expense_header.dart';
import '../widgets/category_expense_list.dart';

/// Insights/Statistics page showing spending analytics.
class InsightsPage extends ConsumerWidget {
  const InsightsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final analyticsAsync = ref.watch(expenseAnalyticsProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(AppStrings.monthlyInsights),
        backgroundColor: AppColors.background,
      ),
      body: analyticsAsync.when(
        loading: () => const LoadingWidget(),
        error: (error, _) => EmptyWidget(
          icon: Icons.error_outline,
          title: AppStrings.error,
          subtitle: error.toString(),
          actionLabel: AppStrings.retry,
          onAction: () => ref.invalidate(expenseAnalyticsProvider),
        ),
        data: (analytics) => ListView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppValues.spaceLG,
            vertical: AppValues.space,
          ),
          children: [
            // ─── Income / Expense Header ───────────────────
            IncomeExpenseHeader(
              totalIncome: analytics.totalIncome,
              totalExpense: analytics.totalExpense,
            ),
            const SizedBox(height: AppValues.spaceXL),

            // ─── Spending Mix Card ─────────────────────────
            FinanceCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppStrings.spendingMix,
                    style: AppTextStyles.titleLarge,
                  ),
                  const SizedBox(height: AppValues.spaceLG),

                  // ─── Donut Chart ─────────────────────────
                  SpendingDonutChart(
                    categories: analytics.categoryBreakdown,
                    totalExpense: analytics.totalExpense,
                  ),
                  const SizedBox(height: AppValues.spaceXL),

                  // ─── Category Breakdown List ─────────────
                  CategoryExpenseList(
                    categories: analytics.categoryBreakdown,
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppValues.spaceHuge),
          ],
        ),
      ),
    );
  }
}
