import 'package:flutter/material.dart';

import '../../../../shared/enums/transaction_type.dart';
import '../../../../shared/utils/icon_helper.dart';

/// Domain entity representing a financial transaction.
/// Supports Firestore serialization via toMap/fromMap.
class TransactionEntity {
  final String id;
  final String title;
  final double amount;
  final TransactionType type;
  final String categoryId;
  final String categoryName;
  final IconData categoryIcon;
  final Color categoryColor;
  final DateTime createdAt;
  final String? note;

  const TransactionEntity({
    required this.id,
    required this.title,
    required this.amount,
    required this.type,
    required this.categoryId,
    required this.categoryName,
    required this.categoryIcon,
    required this.categoryColor,
    required this.createdAt,
    this.note,
  });

  /// Serialize to Firestore-compatible map.
  /// IconData → codePoint (int), Color → value (int).
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'amount': amount,
      'type': type.name,
      'categoryId': categoryId,
      'categoryName': categoryName,
      'categoryIconCode': categoryIcon.codePoint,
      'categoryColorValue': categoryColor.toARGB32(),
      'createdAt': createdAt.toIso8601String(),
      'note': note,
    };
  }

  /// Deserialize from Firestore document.
  factory TransactionEntity.fromMap(String id, Map<String, dynamic> map) {
    return TransactionEntity(
      id: id,
      title: map['title'] as String? ?? '',
      amount: (map['amount'] as num?)?.toDouble() ?? 0,
      type: TransactionType.values.firstWhere(
        (e) => e.name == (map['type'] as String?),
        orElse: () => TransactionType.expense,
      ),
      categoryId: map['categoryId'] as String? ?? '',
      categoryName: map['categoryName'] as String? ?? '',
      categoryIcon: iconDataFromCodePoint(
        map['categoryIconCode'] as int? ?? Icons.category.codePoint,
      ),
      categoryColor: Color(map['categoryColorValue'] as int? ?? 0xFF9E9E9E),
      createdAt: DateTime.tryParse(map['createdAt'] as String? ?? '') ?? DateTime.now(),
      note: map['note'] as String?,
    );
  }
}
