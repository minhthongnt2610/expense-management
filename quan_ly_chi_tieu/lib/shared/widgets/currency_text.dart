import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/extensions/number_extensions.dart';
import '../../core/theme/app_text_styles.dart';
import '../enums/currency_type.dart';

/// Formatted currency display widget.
/// Handles VND and USD formatting automatically.
class CurrencyText extends StatelessWidget {
  final double amount;
  final CurrencyType currency;
  final TextStyle? style;
  final bool showSign;
  final bool compact;

  const CurrencyText({
    super.key,
    required this.amount,
    this.currency = CurrencyType.vnd,
    this.style,
    this.showSign = false,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final sign = showSign ? (amount >= 0 ? '+' : '') : '';
    final formattedAmount = _formatAmount();

    return Text(
      '$sign$formattedAmount',
      style: style ?? AppTextStyles.titleMedium.copyWith(
        color: showSign
            ? (amount >= 0 ? AppColors.income : AppColors.expense)
            : null,
      ),
    );
  }

  String _formatAmount() {
    if (compact) return amount.toCompactVND();

    return switch (currency) {
      CurrencyType.vnd => '${amount.toVND()}đ',
      _ => amount.toUSD(),
    };
  }
}
