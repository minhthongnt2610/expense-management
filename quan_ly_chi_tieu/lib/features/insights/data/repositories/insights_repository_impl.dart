import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/services/firebase_service.dart';
import '../../../../shared/enums/transaction_type.dart';
import '../../../home/domain/entities/transaction_entity.dart';
import '../../domain/entities/category_analytics_entity.dart';
import '../../domain/repositories/insights_repository.dart';

/// Firestore-backed insights repository.
/// Reads transactions from Firestore and computes category analytics.
class InsightsRepositoryImpl implements InsightsRepository {
  final FirebaseFirestore _firestore;
  final String _uid;

  InsightsRepositoryImpl(this._firestore, this._uid);

  @override
  Future<ExpenseAnalyticsEntity> getExpenseAnalytics() async {
    final refs = FirestoreRefs(_firestore, _uid);
    final snapshot = await refs.transactionsCol.get();

    final transactions = snapshot.docs.map((doc) {
      return TransactionEntity.fromMap(
        doc.id,
        doc.data() as Map<String, dynamic>,
      );
    }).toList();

    final expenses = transactions.where((t) => t.type == TransactionType.expense).toList();
    final incomes = transactions.where((t) => t.type == TransactionType.income).toList();

    final totalExpense = expenses.fold<double>(0, (total, t) => total + t.amount);
    final totalIncome = incomes.fold<double>(0, (total, t) => total + t.amount);

    // Group expenses by category
    final Map<String, double> categoryTotals = {};
    final Map<String, dynamic> categoryMeta = {};

    for (final t in expenses) {
      categoryTotals[t.categoryId] = (categoryTotals[t.categoryId] ?? 0) + t.amount;
      categoryMeta[t.categoryId] = {
        'name': t.categoryName,
        'icon': t.categoryIcon,
        'color': t.categoryColor,
      };
    }

    final breakdown = categoryTotals.entries.map((e) {
      final meta = categoryMeta[e.key] as Map<String, dynamic>;
      return CategoryAnalyticsEntity(
        categoryId: e.key,
        categoryName: meta['name'] as String,
        icon: meta['icon'],
        color: meta['color'],
        totalAmount: e.value,
        percentage: totalExpense > 0 ? (e.value / totalExpense * 100) : 0,
      );
    }).toList()
      ..sort((a, b) => b.totalAmount.compareTo(a.totalAmount));

    return ExpenseAnalyticsEntity(
      totalIncome: totalIncome,
      totalExpense: totalExpense,
      categoryBreakdown: breakdown,
    );
  }
}
