import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_values.dart';
import '../../../../shared/widgets/category_chip.dart';

/// Category data for the grid selector.
class CategoryItem {
  final String id;
  final String name;
  final IconData icon;
  final Color color;

  const CategoryItem({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
  });
}

/// Grid of selectable categories for expense tagging.
class CategoryGrid extends StatelessWidget {
  final String? selectedCategoryId;
  final ValueChanged<CategoryItem> onSelect;

  const CategoryGrid({
    super.key,
    this.selectedCategoryId,
    required this.onSelect,
  });

  /// Default expense categories matching the UI reference.
  static const List<CategoryItem> defaultCategories = [
    CategoryItem(id: 'food', name: 'Ăn uống', icon: Icons.restaurant, color: AppColors.categoryFood),
    CategoryItem(id: 'services', name: 'Dịch vụ', icon: Icons.electrical_services, color: AppColors.categoryServices),
    CategoryItem(id: 'transport', name: 'Di chuyển', icon: Icons.directions_car, color: AppColors.categoryTransport),
    CategoryItem(id: 'rent', name: 'Nhà ở', icon: Icons.home, color: AppColors.categoryRent),
    CategoryItem(id: 'shopping', name: 'Mua sắm', icon: Icons.shopping_bag, color: AppColors.categoryShopping),
    CategoryItem(id: 'health', name: 'Sức khỏe', icon: Icons.local_hospital, color: AppColors.categoryHealth),
    CategoryItem(id: 'fun', name: 'Giải trí', icon: Icons.movie, color: AppColors.categoryFun),
    CategoryItem(id: 'other', name: 'Khác', icon: Icons.more_horiz, color: AppColors.categoryOther),
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: AppValues.crossAxisCountGrid,
        crossAxisSpacing: AppValues.spaceSM,
        mainAxisSpacing: AppValues.spaceSM,
        childAspectRatio: 0.85,
      ),
      itemCount: defaultCategories.length,
      itemBuilder: (context, index) {
        final cat = defaultCategories[index];
        return CategoryChip(
          icon: cat.icon,
          label: cat.name,
          color: cat.color,
          isSelected: selectedCategoryId == cat.id,
          onTap: () => onSelect(cat),
        );
      },
    );
  }
}
