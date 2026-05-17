import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_values.dart';
import '../../core/extensions/number_extensions.dart';
import '../../core/theme/app_text_styles.dart';
import '../enums/transaction_type.dart';

/// Transaction list tile matching the UI reference.
/// Shows icon, title, subtitle, and amount with color coding.
class ExpenseTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final double amount;
  final TransactionType type;
  final VoidCallback? onTap;

  const ExpenseTile({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.type,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppValues.radiusLG),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: AppValues.spaceMD,
          horizontal: AppValues.spaceXS,
        ),
        child: Row(
          children: [
            // ─── Icon ──────────────────────────────────────────
            Container(
              width: AppValues.avatarSizeMD,
              height: AppValues.avatarSizeMD,
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(AppValues.radiusMD),
              ),
              child: Icon(icon, color: iconColor, size: AppValues.icon),
            ),
            const SizedBox(width: AppValues.spaceMD),

            // ─── Text ──────────────────────────────────────────
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppTextStyles.titleSmall),
                  const SizedBox(height: AppValues.spaceXXS),
                  Text(subtitle, style: AppTextStyles.bodySmall),
                ],
              ),
            ),

            // ─── Amount ────────────────────────────────────────
            Text(
              '${type.isIncome ? '+' : '-'}${amount.toVND()}đ',
              style: AppTextStyles.titleSmall.copyWith(
                color: type.isIncome ? AppColors.income : AppColors.expense,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
