import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_values.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_text_field.dart';

/// Shared authentication form used by both login and register pages.
class AuthForm extends StatelessWidget {
  final bool isRegister;
  final ValueChanged<String> onEmailChanged;
  final ValueChanged<String> onPasswordChanged;
  final ValueChanged<String>? onNameChanged;
  final String? error;

  const AuthForm({
    super.key,
    this.isRegister = false,
    required this.onEmailChanged,
    required this.onPasswordChanged,
    this.onNameChanged,
    this.error,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ─── Name (register only) ──────────────────────────
        if (isRegister) ...[
          AppTextField(
            label: 'Họ và tên',
            hint: 'Nhập họ và tên...',
            prefixIcon: const Icon(Icons.person_outline),
            onChanged: onNameChanged ?? (_) {},
          ),
          const SizedBox(height: AppValues.spaceLG),
        ],

        // ─── Email ─────────────────────────────────────────
        AppTextField(
          label: 'Email',
          hint: 'email@example.com',
          keyboardType: TextInputType.emailAddress,
          prefixIcon: const Icon(Icons.email_outlined),
          onChanged: onEmailChanged,
        ),
        const SizedBox(height: AppValues.spaceLG),

        // ─── Password ──────────────────────────────────────
        AppTextField(
          label: 'Mật khẩu',
          hint: 'Nhập mật khẩu...',
          obscureText: true,
          prefixIcon: const Icon(Icons.lock_outline),
          onChanged: onPasswordChanged,
        ),

        // ─── Error ─────────────────────────────────────────
        if (error != null) ...[
          const SizedBox(height: AppValues.spaceMD),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppValues.spaceMD),
            decoration: BoxDecoration(
              color: AppColors.expense.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(AppValues.radiusMD),
            ),
            child: Row(
              children: [
                const Icon(Icons.error_outline, color: AppColors.expense, size: 18),
                const SizedBox(width: AppValues.spaceSM),
                Expanded(
                  child: Text(
                    error!,
                    style: AppTextStyles.bodySmall.copyWith(color: AppColors.expense),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
