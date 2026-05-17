import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_values.dart';
import '../../../../core/widgets/section_title.dart';
import '../../../../shared/widgets/expense_tile.dart';
import '../../domain/entities/transaction_entity.dart';

/// Recent transactions list with section header.
class RecentTransactions extends StatelessWidget {
  final List<TransactionEntity> transactions;

  const RecentTransactions({super.key, required this.transactions});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(
          title: AppStrings.transactionHistory,
          actionText: AppStrings.viewAll,
          onAction: () => context.push('/home/transactions'),
        ),
        const SizedBox(height: AppValues.spaceSM),
        ...transactions.map(
          (t) => ExpenseTile(
            icon: t.categoryIcon,
            iconColor: t.categoryColor,
            title: t.title,
            subtitle: _formatSubtitle(t),
            amount: t.amount,
            type: t.type,
          ),
        ),
      ],
    );
  }

  String _formatSubtitle(TransactionEntity t) {
    final now = DateTime.now();
    final diff = now.difference(t.createdAt);

    if (diff.inDays == 0) {
      return '${AppStrings.today}, ${t.createdAt.hour.toString().padLeft(2, '0')}:${t.createdAt.minute.toString().padLeft(2, '0')}';
    } else if (diff.inDays == 1) {
      return '${AppStrings.yesterday}, ${t.createdAt.hour.toString().padLeft(2, '0')}:${t.createdAt.minute.toString().padLeft(2, '0')}';
    }
    return '${t.createdAt.day}/${t.createdAt.month}, ${t.createdAt.hour.toString().padLeft(2, '0')}:${t.createdAt.minute.toString().padLeft(2, '0')}';
  }
}
