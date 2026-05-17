import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_values.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Settings menu with security, language, and logout options.
class SettingsMenu extends StatelessWidget {
  final Future<void> Function() onLogout;

  const SettingsMenu({
    super.key,
    required this.onLogout,
  });

  Future<void> _confirmLogout(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text(AppStrings.logoutConfirmTitle),
        content: const Text(AppStrings.logoutConfirmMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(
              AppStrings.cancel,
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(
              AppStrings.logout,
              style: TextStyle(color: AppColors.expense),
            ),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await onLogout();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _SettingsItem(
          icon: Icons.lock_outline,
          title: AppStrings.security,
          trailing: const Icon(
            Icons.chevron_right,
            color: AppColors.textTertiary,
          ),
        ),
        const Divider(height: 1),
        _SettingsItem(
          icon: Icons.language,
          title: AppStrings.language,
          trailing: const Icon(
            Icons.chevron_right,
            color: AppColors.textTertiary,
          ),
        ),
        const SizedBox(height: AppValues.spaceLG),
        GestureDetector(
          onTap: () => _confirmLogout(context),
          child: Row(
            children: [
              Icon(Icons.logout, color: AppColors.expense, size: AppValues.icon),
              const SizedBox(width: AppValues.spaceMD),
              Text(
                AppStrings.logout,
                style: AppTextStyles.titleSmall.copyWith(
                  color: AppColors.expense,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SettingsItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget trailing;

  const _SettingsItem({
    required this.icon,
    required this.title,
    required this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppValues.spaceMD),
      child: Row(
        children: [
          Icon(icon, color: AppColors.textSecondary, size: AppValues.icon),
          const SizedBox(width: AppValues.spaceMD),
          Expanded(
            child: Text(title, style: AppTextStyles.titleSmall),
          ),
          trailing,
        ],
      ),
    );
  }
}
