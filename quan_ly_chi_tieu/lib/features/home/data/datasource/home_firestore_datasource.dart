import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/services/firebase_service.dart';
import '../../domain/entities/budget_entity.dart';
import '../../domain/entities/transaction_entity.dart';

/// Firestore datasource for home feature data.
/// All queries are scoped to the authenticated user's UID.
class HomeFirestoreDatasource {
  final FirebaseFirestore _firestore;
  final String _uid;

  HomeFirestoreDatasource(this._firestore, this._uid);

  FirestoreRefs get _refs => FirestoreRefs(_firestore, _uid);

  /// Fetch all transactions ordered by creation date (newest first).
  Future<List<TransactionEntity>> getTransactions() async {
    final snapshot = await _refs.transactionsCol
        .orderBy('createdAt', descending: true)
        .get();

    return snapshot.docs.map((doc) {
      return TransactionEntity.fromMap(
        doc.id,
        doc.data() as Map<String, dynamic>,
      );
    }).toList();
  }

  /// Add a new transaction to Firestore.
  Future<void> addTransaction(TransactionEntity transaction) async {
    await _refs.transactionsCol.doc(transaction.id).set(transaction.toMap());
  }

  /// Fetch the active budget (first budget doc).
  Future<BudgetEntity?> getActiveBudget() async {
    final snapshot = await _refs.budgetsCol.limit(1).get();
    if (snapshot.docs.isEmpty) return null;

    final doc = snapshot.docs.first;
    return BudgetEntity.fromMap(doc.id, doc.data() as Map<String, dynamic>);
  }

  /// Update spent amount on active budget.
  Future<void> updateBudgetSpent(String budgetId, double spentAmount) async {
    await _refs.budgetsCol.doc(budgetId).update({'spentAmount': spentAmount});
  }

  /// Delete a single transaction by ID.
  Future<void> deleteTransaction(String id) async {
    await _refs.transactionsCol.doc(id).delete();
  }

  /// Delete multiple transactions by IDs (batch operation).
  Future<void> deleteTransactions(List<String> ids) async {
    final batch = _firestore.batch();
    for (final id in ids) {
      batch.delete(_refs.transactionsCol.doc(id));
    }
    await batch.commit();
  }
}
