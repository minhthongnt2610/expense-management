import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_values.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Real-time preview of category being created.
class CategoryPreview extends StatelessWidget {
  final String name;
  final IconData? icon;
  final Color color;

  const CategoryPreview({
    super.key,
    required this.name,
    this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppValues.spaceLG),
      decoration: BoxDecoration(
        color: AppColors.primarySurface,
        borderRadius: BorderRadius.circular(AppValues.radiusXL),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          // ─── Icon Preview ──────────────────────────────────
          AnimatedContainer(
            duration: const Duration(milliseconds: AppValues.animFast),
            width: AppValues.avatarSizeMD,
            height: AppValues.avatarSizeMD,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(AppValues.radiusMD),
            ),
            child: Icon(
              icon ?? Icons.category,
              color: color,
              size: AppValues.iconLG,
            ),
          ),
          const SizedBox(width: AppValues.spaceMD),

          // ─── Text Preview ──────────────────────────────────
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.preview,
                  style: AppTextStyles.titleSmall.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AppValues.spaceXXS),
                Text(
                  name.isEmpty ? AppStrings.previewDescription : name,
                  style: AppTextStyles.bodyMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
