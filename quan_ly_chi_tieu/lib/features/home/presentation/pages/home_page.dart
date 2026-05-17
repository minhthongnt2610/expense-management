import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_values.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../../core/widgets/empty_widget.dart';
import '../providers/home_provider.dart';
import '../widgets/greeting_section.dart';
import '../widgets/balance_card.dart';
import '../widgets/income_expense_row.dart';
import '../widgets/recent_transactions.dart';

/// Home screen - main dashboard showing financial overview.
/// Uses Riverpod ConsumerWidget for reactive state management.
class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dashboardAsync = ref.watch(dashboardProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: dashboardAsync.when(
          loading: () => const LoadingWidget(message: AppStrings.loading),
          error: (error, _) => EmptyWidget(
            icon: Icons.error_outline,
            title: AppStrings.error,
            subtitle: error.toString(),
            actionLabel: AppStrings.retry,
            onAction: () => ref.invalidate(dashboardProvider),
          ),
          data: (dashboard) => RefreshIndicator(
            color: AppColors.primary,
            onRefresh: () async => ref.invalidate(dashboardProvider),
            child: ListView(
              padding: const EdgeInsets.symmetric(
                horizontal: AppValues.spaceLG,
                vertical: AppValues.space,
              ),
              children: [
                // ─── Greeting ──────────────────────────────
                const GreetingSection(),
                const SizedBox(height: AppValues.spaceLG),

                // ─── Greeting Text ─────────────────────────
                Text(AppStrings.greeting, style: AppTextStyles.bodyMedium),
                const SizedBox(height: AppValues.spaceXS),
                Text(
                  AppStrings.greetingQuestion,
                  style: AppTextStyles.headlineSmall,
                ),
                const SizedBox(height: AppValues.spaceXS),
                Row(
                  children: [
                    Icon(
                      Icons.info_outline,
                      size: AppValues.iconSM,
                      color: AppColors.textTertiary,
                    ),
                    const SizedBox(width: AppValues.spaceXS),
                    Text(
                      AppStrings.dataEntryReminder,
                      style: AppTextStyles.bodySmall,
                    ),
                  ],
                ),
                const SizedBox(height: AppValues.spaceLG),

                // ─── Balance Card ──────────────────────────
                BalanceCard(totalBalance: dashboard.totalBalance),
                const SizedBox(height: AppValues.spaceLG),

                // ─── Income / Expense Row ──────────────────
                IncomeExpenseRow(
                  income: dashboard.totalIncome,
                  expense: dashboard.totalExpense,
                ),
                const SizedBox(height: AppValues.spaceXL),

                // ─── Recent Transactions ───────────────────
                RecentTransactions(
                  transactions: dashboard.recentTransactions,
                ),

                // Extra bottom padding for bottom nav
                const SizedBox(height: AppValues.spaceHuge),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
