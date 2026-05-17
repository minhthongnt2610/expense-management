import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_values.dart';

/// Grid of selectable icons for category creation.
class IconPickerGrid extends StatelessWidget {
  final IconData? selectedIcon;
  final ValueChanged<IconData> onSelect;

  const IconPickerGrid({
    super.key,
    this.selectedIcon,
    required this.onSelect,
  });

  /// Available icons for category selection.
  static const List<IconData> availableIcons = [
    Icons.star,
    Icons.favorite,
    Icons.pets,
    Icons.checkroom,
    Icons.shopping_bag,
    Icons.receipt_long,
    Icons.restaurant,
    Icons.coffee,
    Icons.local_hospital,
    Icons.directions_car,
    Icons.flight,
    Icons.home,
    Icons.school,
    Icons.sports_esports,
    Icons.movie,
    Icons.music_note,
    Icons.fitness_center,
    Icons.park,
    Icons.beach_access,
    Icons.cake,
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 5,
        crossAxisSpacing: AppValues.spaceMD,
        mainAxisSpacing: AppValues.spaceMD,
      ),
      itemCount: availableIcons.length,
      itemBuilder: (context, index) {
        final icon = availableIcons[index];
        final isSelected = selectedIcon == icon;

        return GestureDetector(
          onTap: () => onSelect(icon),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: AppValues.animFast),
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColors.primary.withValues(alpha: 0.2)
                  : AppColors.surfaceVariant,
              borderRadius: BorderRadius.circular(AppValues.radiusMD),
              border: Border.all(
                color: isSelected ? AppColors.primary : Colors.transparent,
                width: 2,
              ),
            ),
            child: Icon(
              icon,
              color: isSelected ? AppColors.primaryDark : AppColors.textSecondary,
              size: AppValues.iconLG,
            ),
          ),
        );
      },
    );
  }
}
