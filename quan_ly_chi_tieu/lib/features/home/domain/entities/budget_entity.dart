/// Domain entity representing a budget with progress tracking.
class BudgetEntity {
  final String id;
  final String name;
  final double totalAmount;
  final double spentAmount;
  final DateTime startDate;
  final DateTime endDate;

  const BudgetEntity({
    required this.id,
    required this.name,
    required this.totalAmount,
    required this.spentAmount,
    required this.startDate,
    required this.endDate,
  });

  /// Percentage of budget used (0.0 to 1.0).
  double get progress => (spentAmount / totalAmount).clamp(0.0, 1.0);

  /// Remaining amount.
  double get remaining => totalAmount - spentAmount;

  /// Percentage as display string.
  String get progressText => '${(progress * 100).toStringAsFixed(0)}%';

  /// Serialize to Firestore-compatible map.
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'totalAmount': totalAmount,
      'spentAmount': spentAmount,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate.toIso8601String(),
    };
  }

  /// Deserialize from Firestore document.
  factory BudgetEntity.fromMap(String id, Map<String, dynamic> map) {
    return BudgetEntity(
      id: id,
      name: map['name'] as String? ?? '',
      totalAmount: (map['totalAmount'] as num?)?.toDouble() ?? 0,
      spentAmount: (map['spentAmount'] as num?)?.toDouble() ?? 0,
      startDate: DateTime.tryParse(map['startDate'] as String? ?? '') ?? DateTime.now(),
      endDate: DateTime.tryParse(map['endDate'] as String? ?? '') ?? DateTime.now(),
    );
  }
}
