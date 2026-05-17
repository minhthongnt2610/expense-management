import 'package:flutter/material.dart';

import '../../../../shared/utils/icon_helper.dart';

/// Domain entity representing an expense category.
/// Supports Firestore serialization via toMap/fromMap.
class CategoryEntity {
  final String id;
  final String name;
  final IconData icon;
  final Color color;
  final DateTime createdAt;

  const CategoryEntity({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
    required this.createdAt,
  });

  /// Serialize to Firestore-compatible map.
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'iconCode': icon.codePoint,
      'colorValue': color.toARGB32(),
      'createdAt': createdAt.toIso8601String(),
    };
  }

  /// Deserialize from Firestore document.
  factory CategoryEntity.fromMap(String id, Map<String, dynamic> map) {
    return CategoryEntity(
      id: id,
      name: map['name'] as String? ?? '',
      icon: iconDataFromCodePoint(
        map['iconCode'] as int? ?? Icons.category.codePoint,
      ),
      color: Color(map['colorValue'] as int? ?? 0xFF9E9E9E),
      createdAt: DateTime.tryParse(map['createdAt'] as String? ?? '') ?? DateTime.now(),
    );
  }
}
