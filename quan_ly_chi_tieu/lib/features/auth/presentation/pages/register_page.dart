import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_values.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_logo.dart';
import '../../../../core/widgets/primary_button.dart';
import '../providers/auth_provider.dart';
import '../widgets/auth_form.dart';

/// Register page with email, password, and name fields.
class RegisterPage extends ConsumerWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(authNotifierProvider);
    final notifier = ref.read(authNotifierProvider.notifier);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: AppValues.spaceXL),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const AppLogo.large(),
                const SizedBox(height: AppValues.spaceLG),

                // ─── Title ────────────────────────────────────
                Text(AppStrings.appName, style: AppTextStyles.headlineLarge),
                const SizedBox(height: AppValues.spaceXS),
                Text(
                  'Tạo tài khoản mới',
                  style: AppTextStyles.bodyMedium,
                ),
                const SizedBox(height: AppValues.spaceXXL),

                // ─── Form ─────────────────────────────────────
                AuthForm(
                  isRegister: true,
                  onEmailChanged: notifier.updateEmail,
                  onPasswordChanged: notifier.updatePassword,
                  onNameChanged: notifier.updateName,
                  error: state.error,
                ),
                const SizedBox(height: AppValues.spaceXL),

                // ─── Register Button ──────────────────────────
                PrimaryButton(
                  text: 'Đăng ký',
                  isLoading: state.isLoading,
                  onPressed: () async {
                    await notifier.register();
                  },
                ),
                const SizedBox(height: AppValues.spaceLG),

                // ─── Login Link ───────────────────────────────
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Đã có tài khoản? ',
                      style: AppTextStyles.bodyMedium,
                    ),
                    GestureDetector(
                      onTap: () => context.go('/login'),
                      child: Text(
                        'Đăng nhập',
                        style: AppTextStyles.titleSmall.copyWith(
                          color: AppColors.primaryDark,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
