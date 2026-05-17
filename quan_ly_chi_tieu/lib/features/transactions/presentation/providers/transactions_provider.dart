import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../shared/enums/transaction_type.dart';
import '../../../home/domain/entities/transaction_entity.dart';
import '../../../home/presentation/providers/home_provider.dart';

// ─── Filter Enum ─────────────────────────────────────────────────

enum TransactionFilter { all, income, expense }

// ─── State ───────────────────────────────────────────────────────

class TransactionsState {
  final List<TransactionEntity> allTransactions;
  final TransactionFilter filter;
  final String searchQuery;
  final Set<String> selectedIds;
  final bool isMultiSelectMode;
  final bool isLoading;
  final bool isDeleting;
  final String? error;

  const TransactionsState({
    this.allTransactions = const [],
    this.filter = TransactionFilter.all,
    this.searchQuery = '',
    this.selectedIds = const {},
    this.isMultiSelectMode = false,
    this.isLoading = false,
    this.isDeleting = false,
    this.error,
  });

  TransactionsState copyWith({
    List<TransactionEntity>? allTransactions,
    TransactionFilter? filter,
    String? searchQuery,
    Set<String>? selectedIds,
    bool? isMultiSelectMode,
    bool? isLoading,
    bool? isDeleting,
    String? error,
  }) {
    return TransactionsState(
      allTransactions: allTransactions ?? this.allTransactions,
      filter: filter ?? this.filter,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedIds: selectedIds ?? this.selectedIds,
      isMultiSelectMode: isMultiSelectMode ?? this.isMultiSelectMode,
      isLoading: isLoading ?? this.isLoading,
      isDeleting: isDeleting ?? this.isDeleting,
      error: error,
    );
  }

  /// Filtered & searched transactions.
  List<TransactionEntity> get filteredTransactions {
    var result = allTransactions;

    // Apply filter
    if (filter == TransactionFilter.income) {
      result = result.where((t) => t.type == TransactionType.income).toList();
    } else if (filter == TransactionFilter.expense) {
      result = result.where((t) => t.type == TransactionType.expense).toList();
    }

    // Apply search
    if (searchQuery.isNotEmpty) {
      final query = searchQuery.toLowerCase();
      result = result.where((t) {
        return t.title.toLowerCase().contains(query) ||
            t.categoryName.toLowerCase().contains(query) ||
            (t.note?.toLowerCase().contains(query) ?? false);
      }).toList();
    }

    return result;
  }

  /// Group transactions by date.
  Map<String, List<TransactionEntity>> get groupedTransactions {
    final grouped = <String, List<TransactionEntity>>{};
    for (final t in filteredTransactions) {
      final key = _dateKey(t.createdAt);
      grouped.putIfAbsent(key, () => []).add(t);
    }
    return grouped;
  }

  String _dateKey(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final transDate = DateTime(date.year, date.month, date.day);

    if (transDate == today) return 'Hôm nay';
    if (transDate == today.subtract(const Duration(days: 1))) return 'Hôm qua';
    return '${date.day}/${date.month}/${date.year}';
  }
}

// ─── Notifier ────────────────────────────────────────────────────

class TransactionsNotifier extends StateNotifier<TransactionsState> {
  final Ref _ref;

  TransactionsNotifier(this._ref) : super(const TransactionsState(isLoading: true)) {
    _loadTransactions();
  }

  Future<void> _loadTransactions() async {
    try {
      final repo = _ref.read(homeRepositoryProvider);
      final transactions = await repo.getTransactions();
      state = state.copyWith(
        allTransactions: transactions,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  /// Refresh transactions from Firestore.
  Future<void> refresh() async {
    state = state.copyWith(isLoading: true, error: null);
    await _loadTransactions();
  }

  void setFilter(TransactionFilter filter) {
    state = state.copyWith(filter: filter);
  }

  void setSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }

  // ─── Multi-Select ────────────────────────────────────────────

  void toggleMultiSelect() {
    if (state.isMultiSelectMode) {
      // Exit multi-select mode
      state = state.copyWith(isMultiSelectMode: false, selectedIds: {});
    } else {
      state = state.copyWith(isMultiSelectMode: true);
    }
  }

  void toggleSelection(String id) {
    final selected = Set<String>.from(state.selectedIds);
    if (selected.contains(id)) {
      selected.remove(id);
    } else {
      selected.add(id);
    }

    // Auto-exit multi-select if nothing selected
    state = state.copyWith(
      selectedIds: selected,
      isMultiSelectMode: selected.isNotEmpty,
    );
  }

  void selectAll() {
    final allIds = state.filteredTransactions.map((t) => t.id).toSet();
    state = state.copyWith(selectedIds: allIds);
  }

  void deselectAll() {
    state = state.copyWith(selectedIds: {});
  }

  // ─── Delete ──────────────────────────────────────────────────

  /// Delete a single transaction.
  Future<bool> deleteTransaction(String id) async {
    state = state.copyWith(isDeleting: true, error: null);
    try {
      final datasource = _ref.read(homeFirestoreDatasourceProvider);
      await datasource.deleteTransaction(id);

      final updated = state.allTransactions.where((t) => t.id != id).toList();
      state = state.copyWith(
        allTransactions: updated,
        isDeleting: false,
      );

      // Refresh dashboard
      _ref.invalidate(dashboardProvider);
      return true;
    } catch (e) {
      state = state.copyWith(isDeleting: false, error: e.toString());
      return false;
    }
  }

  /// Delete multiple selected transactions.
  Future<bool> deleteSelected() async {
    if (state.selectedIds.isEmpty) return false;

    state = state.copyWith(isDeleting: true, error: null);
    try {
      final datasource = _ref.read(homeFirestoreDatasourceProvider);
      await datasource.deleteTransactions(state.selectedIds.toList());

      final updated = state.allTransactions
          .where((t) => !state.selectedIds.contains(t.id))
          .toList();
      state = state.copyWith(
        allTransactions: updated,
        selectedIds: {},
        isMultiSelectMode: false,
        isDeleting: false,
      );

      // Refresh dashboard
      _ref.invalidate(dashboardProvider);
      return true;
    } catch (e) {
      state = state.copyWith(isDeleting: false, error: e.toString());
      return false;
    }
  }
}

final transactionsProvider =
    StateNotifierProvider.autoDispose<TransactionsNotifier, TransactionsState>(
  (ref) => TransactionsNotifier(ref),
);
