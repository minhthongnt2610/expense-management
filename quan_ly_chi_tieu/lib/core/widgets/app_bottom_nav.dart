import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_values.dart';
import '../theme/app_text_styles.dart';
import '../constants/app_strings.dart';

/// Persistent bottom navigation bar with 3 tabs + center FAB placeholder.
/// The FAB is handled by the parent scaffold, not by this widget.
class AppBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const AppBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.navBackground,
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 16,
            offset: Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: AppValues.bottomNavHeight,
          child: Row(
            children: [
              // ─── Home ─────────────────────────────────────
              _NavItem(
                icon: Icons.grid_view_rounded,
                label: AppStrings.navHome,
                isSelected: currentIndex == 0,
                onTap: () => onTap(0),
              ),
              // ─── Insights ─────────────────────────────────
              _NavItem(
                icon: Icons.insert_chart_outlined,
                label: AppStrings.navInsights,
                isSelected: currentIndex == 1,
                onTap: () => onTap(1),
              ),
              // ─── Center spacer for FAB ────────────────────
              const SizedBox(width: 72),
              // ─── Currency ─────────────────────────────────
              _NavItem(
                icon: Icons.currency_exchange,
                label: 'Tỷ giá',
                isSelected: currentIndex == 2,
                onTap: () => onTap(2),
              ),
              // ─── Profile ─────────────────────────────────
              _NavItem(
                icon: Icons.person_outline,
                label: AppStrings.navProfile,
                isSelected: currentIndex == 3,
                onTap: () => onTap(3),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: SizedBox(
          width: 64,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: AppValues.animFast),
                padding: const EdgeInsets.symmetric(
                  horizontal: AppValues.spaceMD,
                  vertical: AppValues.spaceXS,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.primary.withValues(alpha: 0.15)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(AppValues.radiusFull),
                ),
                child: Icon(
                  icon,
                  color: isSelected ? AppColors.navActive : AppColors.navInactive,
                  size: AppValues.icon,
                ),
              ),
              const SizedBox(height: AppValues.spaceXXS),
              Text(
                label,
                style: AppTextStyles.labelSmall.copyWith(
                  color: isSelected ? AppColors.navActive : AppColors.navInactive,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  fontSize: 10,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
