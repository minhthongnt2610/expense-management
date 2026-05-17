import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_values.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/extensions/number_extensions.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../../core/widgets/empty_widget.dart';
import '../../../home/domain/entities/transaction_entity.dart';
import '../providers/transactions_provider.dart';

/// Full transactions list page with search, filter, multi-select and delete.
class AllTransactionsPage extends ConsumerWidget {
  const AllTransactionsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(transactionsProvider);
    final notifier = ref.read(transactionsProvider.notifier);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          state.isMultiSelectMode
              ? 'Đã chọn ${state.selectedIds.length}'
              : 'Tất Cả Giao Dịch',
        ),
        backgroundColor: AppColors.background,
        leading: state.isMultiSelectMode
            ? IconButton(
                icon: const Icon(Icons.close),
                onPressed: notifier.toggleMultiSelect,
              )
            : null,
        actions: [
          if (state.isMultiSelectMode) ...[
            // Select all / deselect all
            IconButton(
              icon: Icon(
                state.selectedIds.length == state.filteredTransactions.length
                    ? Icons.deselect
                    : Icons.select_all,
              ),
              onPressed: state.selectedIds.length == state.filteredTransactions.length
                  ? notifier.deselectAll
                  : notifier.selectAll,
              tooltip: state.selectedIds.length == state.filteredTransactions.length
                  ? 'Bỏ chọn tất cả'
                  : 'Chọn tất cả',
            ),
            // Delete selected
            IconButton(
              icon: const Icon(Icons.delete_outline, color: AppColors.expense),
              onPressed: state.selectedIds.isEmpty
                  ? null
                  : () => _confirmDeleteMultiple(context, notifier, state.selectedIds.length),
              tooltip: 'Xóa đã chọn',
            ),
          ] else ...[
            IconButton(
              icon: const Icon(Icons.checklist),
              onPressed: notifier.toggleMultiSelect,
              tooltip: 'Chọn nhiều',
            ),
          ],
        ],
      ),
      body: Column(
        children: [
          // ─── Search Bar ─────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppValues.spaceLG),
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppValues.radiusLG),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.shadow.withValues(alpha: 0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: TextField(
                onChanged: notifier.setSearchQuery,
                style: AppTextStyles.bodyLarge,
                decoration: InputDecoration(
                  hintText: 'Tìm kiếm giao dịch...',
                  hintStyle: AppTextStyles.bodyMedium,
                  prefixIcon: const Icon(Icons.search, color: AppColors.textTertiary),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: AppValues.spaceMD,
                    horizontal: AppValues.spaceMD,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: AppValues.spaceMD),

          // ─── Filter Chips ───────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppValues.spaceLG),
            child: Row(
              children: TransactionFilter.values.map((filter) {
                final isSelected = state.filter == filter;
                return Padding(
                  padding: const EdgeInsets.only(right: AppValues.spaceSM),
                  child: FilterChip(
                    label: Text(_filterLabel(filter)),
                    selected: isSelected,
                    onSelected: (_) => notifier.setFilter(filter),
                    backgroundColor: AppColors.surface,
                    selectedColor: AppColors.primary.withValues(alpha: 0.2),
                    checkmarkColor: AppColors.primaryDark,
                    labelStyle: AppTextStyles.labelMedium.copyWith(
                      color: isSelected ? AppColors.primaryDark : AppColors.textSecondary,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppValues.radiusFull),
                      side: BorderSide(
                        color: isSelected ? AppColors.primary : AppColors.border,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: AppValues.spaceSM),

          // ─── Transaction Count ──────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppValues.spaceLG),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${state.filteredTransactions.length} giao dịch',
                  style: AppTextStyles.bodySmall,
                ),
                if (!state.isLoading)
                  Text(
                    'Tổng: ${_totalForFilter(state)}',
                    style: AppTextStyles.bodySmall.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: AppValues.spaceSM),

          // ─── Transaction List ───────────────────────────────
          Expanded(
            child: _buildBody(context, ref, state, notifier),
          ),
        ],
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    WidgetRef ref,
    TransactionsState state,
    TransactionsNotifier notifier,
  ) {
    if (state.isLoading) {
      return const LoadingWidget(message: 'Đang tải giao dịch...');
    }

    if (state.filteredTransactions.isEmpty) {
      return EmptyWidget(
        icon: Icons.receipt_long_outlined,
        title: 'Chưa có giao dịch',
        subtitle: state.searchQuery.isNotEmpty
            ? 'Không tìm thấy kết quả cho "${state.searchQuery}"'
            : 'Bắt đầu ghi lại chi tiêu của bạn',
      );
    }

    // Grouped by date
    final grouped = state.groupedTransactions;

    return RefreshIndicator(
      color: AppColors.primary,
      onRefresh: notifier.refresh,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: AppValues.spaceLG),
        itemCount: grouped.length,
        itemBuilder: (context, index) {
          final dateKey = grouped.keys.elementAt(index);
          final transactions = grouped[dateKey]!;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Date header
              Padding(
                padding: const EdgeInsets.only(
                  top: AppValues.spaceMD,
                  bottom: AppValues.spaceSM,
                ),
                child: Text(
                  dateKey,
                  style: AppTextStyles.labelMedium.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
              // Transactions for this date
              ...transactions.map((t) => _TransactionItem(
                    transaction: t,
                    isSelected: state.selectedIds.contains(t.id),
                    isMultiSelectMode: state.isMultiSelectMode,
                    onTap: () {
                      if (state.isMultiSelectMode) {
                        notifier.toggleSelection(t.id);
                      }
                    },
                    onLongPress: () {
                      if (!state.isMultiSelectMode) {
                        notifier.toggleMultiSelect();
                        notifier.toggleSelection(t.id);
                      }
                    },
                    onDismissed: () => _deleteSingle(context, notifier, t),
                  )),
            ],
          );
        },
      ),
    );
  }

  String _filterLabel(TransactionFilter filter) {
    return switch (filter) {
      TransactionFilter.all => 'Tất cả',
      TransactionFilter.income => 'Thu nhập',
      TransactionFilter.expense => 'Chi tiêu',
    };
  }

  String _totalForFilter(TransactionsState state) {
    final total = state.filteredTransactions
        .fold<double>(0, (sum, t) => sum + t.amount);
    return '${total.toVND()}đ';
  }

  Future<void> _deleteSingle(
    BuildContext context,
    TransactionsNotifier notifier,
    TransactionEntity transaction,
  ) async {
    final success = await notifier.deleteTransaction(transaction.id);
    if (context.mounted) {
      if (success) {
        context.showSnackBar('Đã xóa "${transaction.title}"');
      } else {
        context.showSnackBar('Không thể xóa giao dịch');
      }
    }
  }

  Future<void> _confirmDeleteMultiple(
    BuildContext context,
    TransactionsNotifier notifier,
    int count,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppValues.radiusXL),
        ),
        title: const Text('Xác nhận xóa'),
        content: Text('Bạn có chắc muốn xóa $count giao dịch đã chọn?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(
              'Hủy',
              style: AppTextStyles.titleSmall.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(
              'Xóa',
              style: AppTextStyles.titleSmall.copyWith(
                color: AppColors.expense,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      final success = await notifier.deleteSelected();
      if (context.mounted) {
        if (success) {
          context.showSnackBar('Đã xóa $count giao dịch');
        } else {
          context.showSnackBar('Không thể xóa giao dịch');
        }
      }
    }
  }
}

// ─── Transaction Item ────────────────────────────────────────────

class _TransactionItem extends StatelessWidget {
  final TransactionEntity transaction;
  final bool isSelected;
  final bool isMultiSelectMode;
  final VoidCallback onTap;
  final VoidCallback onLongPress;
  final VoidCallback onDismissed;

  const _TransactionItem({
    required this.transaction,
    required this.isSelected,
    required this.isMultiSelectMode,
    required this.onTap,
    required this.onLongPress,
    required this.onDismissed,
  });

  @override
  Widget build(BuildContext context) {
    final tile = GestureDetector(
      onTap: onTap,
      onLongPress: onLongPress,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: AppValues.spaceXS),
        padding: const EdgeInsets.symmetric(
          vertical: AppValues.spaceMD,
          horizontal: AppValues.spaceMD,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primary.withValues(alpha: 0.1)
              : AppColors.surface,
          borderRadius: BorderRadius.circular(AppValues.radiusLG),
          border: isSelected
              ? Border.all(color: AppColors.primary, width: 1.5)
              : null,
          boxShadow: [
            BoxShadow(
              color: AppColors.shadow.withValues(alpha: 0.03),
              blurRadius: 4,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Row(
          children: [
            // Checkbox (multi-select mode)
            if (isMultiSelectMode) ...[
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : Colors.transparent,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(
                    color: isSelected ? AppColors.primary : AppColors.border,
                    width: 2,
                  ),
                ),
                child: isSelected
                    ? const Icon(Icons.check, size: 16, color: Colors.white)
                    : null,
              ),
              const SizedBox(width: AppValues.spaceMD),
            ],

            // Icon
            Container(
              width: AppValues.avatarSizeMD,
              height: AppValues.avatarSizeMD,
              decoration: BoxDecoration(
                color: transaction.categoryColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(AppValues.radiusMD),
              ),
              child: Icon(
                transaction.categoryIcon,
                color: transaction.categoryColor,
                size: AppValues.icon,
              ),
            ),
            const SizedBox(width: AppValues.spaceMD),

            // Title & Category & Note
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    transaction.title,
                    style: AppTextStyles.titleSmall,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppValues.spaceXXS),
                  Text(
                    _formatDateTime(transaction.createdAt),
                    style: AppTextStyles.bodySmall,
                  ),
                  if (transaction.note != null && transaction.note!.isNotEmpty) ...[
                    const SizedBox(height: AppValues.spaceXXS),
                    Text(
                      transaction.note!,
                      style: AppTextStyles.bodySmall.copyWith(
                        fontStyle: FontStyle.italic,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),

            // Amount
            Text(
              '${transaction.type.isIncome ? '+' : '-'}${transaction.amount.toVND()}đ',
              style: AppTextStyles.titleSmall.copyWith(
                color: transaction.type.isIncome ? AppColors.income : AppColors.expense,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );

    // Wrap with Dismissible for swipe-to-delete (only in normal mode)
    if (isMultiSelectMode) return tile;

    return Dismissible(
      key: ValueKey(transaction.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onDismissed(),
      confirmDismiss: (_) async {
        return await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            backgroundColor: AppColors.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppValues.radiusXL),
            ),
            title: const Text('Xóa giao dịch'),
            content: Text('Xóa "${transaction.title}"?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: Text(
                  'Hủy',
                  style: AppTextStyles.titleSmall.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context, true),
                child: Text(
                  'Xóa',
                  style: AppTextStyles.titleSmall.copyWith(
                    color: AppColors.expense,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        );
      },
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: AppValues.spaceLG),
        decoration: BoxDecoration(
          color: AppColors.expense.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(AppValues.radiusLG),
        ),
        child: const Icon(Icons.delete_outline, color: AppColors.expense),
      ),
      child: tile,
    );
  }

  String _formatDateTime(DateTime dt) {
    return '${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')} - ${dt.day}/${dt.month}/${dt.year}';
  }
}
