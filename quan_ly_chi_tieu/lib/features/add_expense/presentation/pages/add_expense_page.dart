import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_values.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/widgets/section_title.dart';
import '../../../../shared/enums/transaction_type.dart';
import '../providers/add_expense_provider.dart';
import '../widgets/amount_display_card.dart';
import '../widgets/category_grid.dart';
import '../widgets/numeric_keyboard.dart';

/// Add transaction page with income/expense toggle, custom keypad,
/// category selection, and real-time currency conversion display.
class AddExpensePage extends ConsumerWidget {
  const AddExpensePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(addExpenseProvider);
    final notifier = ref.read(addExpenseProvider.notifier);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(state.isIncome ? 'Thêm Thu Nhập' : 'Thêm Chi Tiêu'),
        backgroundColor: AppColors.background,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(
          horizontal: AppValues.spaceLG,
        ),
        children: [
          // ─── Income / Expense Toggle ─────────────────────
          _TransactionTypeToggle(
            currentType: state.transactionType,
            onChanged: notifier.setTransactionType,
          ),
          const SizedBox(height: AppValues.spaceLG),

          // ─── Amount Display ──────────────────────────────
          AmountDisplayCard(
            amount: state.amount,
            currency: state.currency,
          ),
          const SizedBox(height: AppValues.spaceMD),

          // ─── Live Exchange Rate Display ──────────────────
          _ExchangeRatePreview(
            convertedAmounts: state.convertedAmounts,
            isLoading: state.isLoadingRates,
            amountValue: state.amountValue,
          ),
          const SizedBox(height: AppValues.spaceLG),

          // ─── Category Selector ───────────────────────────
          SectionTitle(title: AppStrings.selectCategory),
          const SizedBox(height: AppValues.spaceSM),
          CategoryGrid(
            selectedCategoryId: state.selectedCategoryId,
            onSelect: (cat) => notifier.selectCategory(
              id: cat.id,
              name: cat.name,
              icon: cat.icon,
              color: cat.color,
            ),
          ),
          const SizedBox(height: AppValues.spaceLG),

          // ─── Numeric Keypad ──────────────────────────────
          NumericKeyboard(
            onDigit: notifier.appendDigit,
            onDelete: notifier.deleteLast,
          ),
          const SizedBox(height: AppValues.spaceLG),

          // ─── Error Message ───────────────────────────────
          if (state.error != null) ...[
            Text(
              state.error!,
              style: AppTextStyles.bodySmall.copyWith(color: AppColors.expense),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppValues.spaceSM),
          ],

          // ─── Save Button ─────────────────────────────────
          PrimaryButton(
            text: state.isIncome ? 'Lưu thu nhập' : 'Lưu chi tiêu',
            isLoading: state.isLoading,
            onPressed: () async {
              final success = await notifier.saveExpense();
              if (success && context.mounted) {
                final msg = state.isIncome
                    ? 'Thu nhập đã được lưu!'
                    : 'Chi tiêu đã được lưu!';
                context.showSnackBar(msg);
              }
            },
          ),
          const SizedBox(height: AppValues.spaceHuge),
        ],
      ),
    );
  }
}

// ─── Income / Expense Toggle ─────────────────────────────────────

class _TransactionTypeToggle extends StatelessWidget {
  final TransactionType currentType;
  final ValueChanged<TransactionType> onChanged;

  const _TransactionTypeToggle({
    required this.currentType,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(AppValues.radiusLG),
      ),
      child: Row(
        children: [
          _ToggleTab(
            label: 'Chi tiêu',
            icon: Icons.arrow_upward,
            isSelected: currentType == TransactionType.expense,
            color: AppColors.expense,
            onTap: () => onChanged(TransactionType.expense),
          ),
          _ToggleTab(
            label: 'Thu nhập',
            icon: Icons.arrow_downward,
            isSelected: currentType == TransactionType.income,
            color: AppColors.income,
            onTap: () => onChanged(TransactionType.income),
          ),
        ],
      ),
    );
  }
}

class _ToggleTab extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final Color color;
  final VoidCallback onTap;

  const _ToggleTab({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: AppValues.spaceMD),
          decoration: BoxDecoration(
            color: isSelected ? color.withValues(alpha: 0.15) : Colors.transparent,
            borderRadius: BorderRadius.circular(AppValues.radiusMD),
            border: isSelected
                ? Border.all(color: color.withValues(alpha: 0.4))
                : null,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: AppValues.iconMD,
                color: isSelected ? color : AppColors.textTertiary,
              ),
              const SizedBox(width: AppValues.spaceSM),
              Text(
                label,
                style: AppTextStyles.titleSmall.copyWith(
                  color: isSelected ? color : AppColors.textTertiary,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Exchange Rate Preview ───────────────────────────────────────

class _ExchangeRatePreview extends StatelessWidget {
  final Map<String, double> convertedAmounts;
  final bool isLoading;
  final double amountValue;

  const _ExchangeRatePreview({
    required this.convertedAmounts,
    required this.isLoading,
    required this.amountValue,
  });

  static const _displayCurrencies = [
    {'code': 'USD', 'flag': '🇺🇸'},
    {'code': 'EUR', 'flag': '🇪🇺'},
    {'code': 'JPY', 'flag': '🇯🇵'},
    {'code': 'KRW', 'flag': '🇰🇷'},
  ];

  @override
  Widget build(BuildContext context) {
    if (amountValue <= 0 && convertedAmounts.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      padding: const EdgeInsets.all(AppValues.spaceMD),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppValues.radiusLG),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.currency_exchange,
                size: AppValues.iconSM,
                color: AppColors.primaryDark,
              ),
              const SizedBox(width: AppValues.spaceSM),
              Text(
                'Quy đổi ngoại tệ (API)',
                style: AppTextStyles.labelMedium.copyWith(
                  color: AppColors.primaryDark,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              if (isLoading)
                const SizedBox(
                  width: 14,
                  height: 14,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
            ],
          ),
          const SizedBox(height: AppValues.spaceSM),
          if (amountValue <= 0)
            Text(
              'Nhập số tiền VND để xem quy đổi',
              style: AppTextStyles.bodySmall,
            )
          else
            Wrap(
              spacing: AppValues.spaceSM,
              runSpacing: AppValues.spaceSM,
              children: _displayCurrencies.map((c) {
                final code = c['code']!;
                final flag = c['flag']!;
                final converted = convertedAmounts[code];
                return _ConvertedChip(
                  flag: flag,
                  code: code,
                  amount: converted,
                );
              }).toList(),
            ),
        ],
      ),
    );
  }
}

class _ConvertedChip extends StatelessWidget {
  final String flag;
  final String code;
  final double? amount;

  const _ConvertedChip({
    required this.flag,
    required this.code,
    this.amount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppValues.spaceMD,
        vertical: AppValues.spaceSM,
      ),
      decoration: BoxDecoration(
        color: AppColors.primarySurface,
        borderRadius: BorderRadius.circular(AppValues.radiusMD),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(flag, style: const TextStyle(fontSize: 16)),
          const SizedBox(width: AppValues.spaceXS),
          Text(
            amount != null ? _format(amount!, code) : '—',
            style: AppTextStyles.labelMedium.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColors.primaryDark,
            ),
          ),
          const SizedBox(width: 2),
          Text(
            code,
            style: AppTextStyles.bodySmall.copyWith(
              fontSize: 10,
              color: AppColors.textTertiary,
            ),
          ),
        ],
      ),
    );
  }

  String _format(double value, String code) {
    if (code == 'JPY' || code == 'KRW') {
      return NumberFormat('#,##0', 'en_US').format(value);
    }
    if (value >= 1) {
      return NumberFormat('#,##0.00', 'en_US').format(value);
    }
    return NumberFormat('0.000000', 'en_US').format(value);
  }
}
