import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_values.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/widgets/section_title.dart';
import '../providers/category_provider.dart';
import '../widgets/icon_picker_grid.dart';
import '../widgets/category_preview.dart';

/// New category creation page with name input, icon picker, and preview.
class NewCategoryPage extends ConsumerWidget {
  const NewCategoryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(newCategoryProvider);
    final notifier = ref.read(newCategoryProvider.notifier);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(AppStrings.newCategory),
        backgroundColor: AppColors.background,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(
          horizontal: AppValues.spaceLG,
          vertical: AppValues.space,
        ),
        children: [
          // ─── Category Name Input ─────────────────────────
          AppTextField(
            label: AppStrings.categoryName,
            hint: AppStrings.categoryNameHint,
            onChanged: notifier.updateName,
          ),
          const SizedBox(height: AppValues.spaceXL),

          // ─── Icon Picker ─────────────────────────────────
          SectionTitle(title: AppStrings.selectIcon),
          const SizedBox(height: AppValues.spaceSM),
          IconPickerGrid(
            selectedIcon: state.selectedIcon,
            onSelect: notifier.selectIcon,
          ),
          const SizedBox(height: AppValues.spaceXL),

          // ─── Preview ─────────────────────────────────────
          CategoryPreview(
            name: state.name,
            icon: state.selectedIcon,
            color: state.color,
          ),
          const SizedBox(height: AppValues.spaceXL),

          // ─── Error ───────────────────────────────────────
          if (state.error != null) ...[
            Text(
              state.error!,
              style: AppTextStyles.bodySmall.copyWith(color: AppColors.expense),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppValues.spaceSM),
          ],

          // ─── Save Button ─────────────────────────────────
          PrimaryButton(
            text: AppStrings.saveCategory,
            icon: Icons.check,
            isLoading: state.isLoading,
            onPressed: () async {
              final success = await notifier.saveCategory();
              if (success && context.mounted) {
                context.showSnackBar('Danh mục đã được lưu!');
              }
            },
          ),
          const SizedBox(height: AppValues.spaceHuge),
        ],
      ),
    );
  }
}
