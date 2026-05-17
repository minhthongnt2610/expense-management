import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_values.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/extensions/number_extensions.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../home/presentation/providers/home_provider.dart';
import '../providers/profile_provider.dart';
import '../widgets/profile_header.dart';
import '../widgets/profile_form.dart';
import '../widgets/settings_menu.dart';

/// Profile page showing user info, stats, editable fields, settings, and logout.
class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(profileProvider);
    final notifier = ref.read(profileProvider.notifier);
    final dashboardAsync = ref.watch(dashboardProvider);

    if (state.isLoading || state.user == null) {
      return const Scaffold(
        backgroundColor: AppColors.background,
        body: LoadingWidget(),
      );
    }

    final user = state.user!;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(AppStrings.profile),
        backgroundColor: AppColors.background,
        actions: [
          // ─── Avatar in App Bar ──────────────────────────
          Padding(
            padding: const EdgeInsets.only(right: AppValues.space),
            child: CircleAvatar(
              radius: 18,
              backgroundColor: AppColors.primarySurface,
              backgroundImage: user.avatarUrl != null && user.avatarUrl!.isNotEmpty
                  ? NetworkImage(user.avatarUrl!)
                  : null,
              child: user.avatarUrl == null || user.avatarUrl!.isEmpty
                  ? const Icon(
                      Icons.person,
                      color: AppColors.primaryDark,
                      size: AppValues.iconMD,
                    )
                  : null,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(
          horizontal: AppValues.spaceLG,
          vertical: AppValues.space,
        ),
        children: [
          // ─── Profile Header (with avatar upload) ─────────
          ProfileHeader(
            user: user,
            isUploadingAvatar: state.isUploadingAvatar,
            onAvatarPicked: (file) => notifier.uploadAvatar(file),
          ),
          const SizedBox(height: AppValues.spaceXL),

          // ─── Profile Info Cards ──────────────────────────
          _ProfileInfoSection(user: user),
          const SizedBox(height: AppValues.spaceXL),

          // ─── Financial Stats ─────────────────────────────
          dashboardAsync.when(
            data: (dashboard) => _FinancialStatsSection(
              totalIncome: dashboard.totalIncome,
              totalExpense: dashboard.totalExpense,
              totalBalance: dashboard.totalBalance,
              transactionCount: dashboard.recentTransactions.length,
            ),
            loading: () => const SizedBox.shrink(),
            error: (_, __) => const SizedBox.shrink(),
          ),
          const SizedBox(height: AppValues.spaceXL),

          // ─── Quick Actions ───────────────────────────────
          _QuickActionsSection(),
          const SizedBox(height: AppValues.spaceXL),

          // ─── Profile Form ────────────────────────────────
          ProfileForm(
            user: user,
            onNameChanged: notifier.updateName,
            onBirthYearChanged: notifier.updateBirthYear,
          ),
          const SizedBox(height: AppValues.spaceXXL),

          // ─── Settings Menu ───────────────────────────────
          SettingsMenu(
            onLogout: () async {
              await notifier.logout();
              if (context.mounted) {
                context.showSnackBar(AppStrings.logoutSuccess);
                context.go('/login');
              }
            },
          ),
          const SizedBox(height: AppValues.spaceXXL),

          // ─── Save Button ─────────────────────────────────
          PrimaryButton(
            text: AppStrings.saveChanges,
            isLoading: state.isSaving,
            onPressed: () async {
              final success = await notifier.saveProfile();
              if (success && context.mounted) {
                context.showSnackBar('Đã lưu thay đổi!');
              }
            },
          ),
          const SizedBox(height: AppValues.spaceHuge),
        ],
      ),
    );
  }
}

// ─── Profile Info Cards ──────────────────────────────────────────

class _ProfileInfoSection extends StatelessWidget {
  final dynamic user;

  const _ProfileInfoSection({required this.user});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppValues.spaceLG),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppValues.radiusXL),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          _InfoRow(
            icon: Icons.email_outlined,
            label: 'Email',
            value: user.email,
            color: AppColors.info,
          ),
          const Divider(height: AppValues.spaceXL),
          _InfoRow(
            icon: Icons.cake_outlined,
            label: AppStrings.birthYear,
            value: user.birthYear.toString(),
            color: AppColors.warning,
          ),
          const Divider(height: AppValues.spaceXL),
          _InfoRow(
            icon: Icons.calendar_today_outlined,
            label: AppStrings.memberSince,
            value: user.memberSince,
            color: AppColors.income,
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(AppValues.radiusMD),
          ),
          child: Icon(icon, color: color, size: AppValues.iconMD),
        ),
        const SizedBox(width: AppValues.spaceMD),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: AppTextStyles.bodySmall.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: AppValues.spaceXXS),
              Text(
                value,
                style: AppTextStyles.titleSmall,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ─── Financial Stats ─────────────────────────────────────────────

class _FinancialStatsSection extends StatelessWidget {
  final double totalIncome;
  final double totalExpense;
  final double totalBalance;
  final int transactionCount;

  const _FinancialStatsSection({
    required this.totalIncome,
    required this.totalExpense,
    required this.totalBalance,
    required this.transactionCount,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Thống Kê Tài Chính',
          style: AppTextStyles.titleLarge,
        ),
        const SizedBox(height: AppValues.spaceMD),
        Row(
          children: [
            Expanded(
              child: _StatCard(
                icon: Icons.arrow_downward,
                label: AppStrings.income,
                value: '${totalIncome.toVND()}đ',
                color: AppColors.income,
              ),
            ),
            const SizedBox(width: AppValues.spaceMD),
            Expanded(
              child: _StatCard(
                icon: Icons.arrow_upward,
                label: AppStrings.expense,
                value: '${totalExpense.toVND()}đ',
                color: AppColors.expense,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppValues.spaceMD),
        Row(
          children: [
            Expanded(
              child: _StatCard(
                icon: Icons.account_balance_wallet,
                label: 'Số dư',
                value: '${totalBalance.toVND()}đ',
                color: AppColors.primary,
              ),
            ),
            const SizedBox(width: AppValues.spaceMD),
            Expanded(
              child: _StatCard(
                icon: Icons.receipt_long,
                label: 'Giao dịch',
                value: '$transactionCount',
                color: AppColors.info,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppValues.spaceLG),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppValues.radiusXL),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(AppValues.radiusSM),
            ),
            child: Icon(icon, color: color, size: AppValues.iconMD),
          ),
          const SizedBox(height: AppValues.spaceSM),
          Text(
            label,
            style: AppTextStyles.bodySmall.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: AppValues.spaceXXS),
          Text(
            value,
            style: AppTextStyles.titleSmall.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

// ─── Quick Actions ───────────────────────────────────────────────

class _QuickActionsSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Truy Cập Nhanh', style: AppTextStyles.titleLarge),
        const SizedBox(height: AppValues.spaceMD),
        Row(
          children: [
            Expanded(
              child: _QuickActionCard(
                icon: Icons.currency_exchange_rounded,
                label: 'Đổi Ngoại Tệ',
                color: AppColors.categoryTransport,
                onTap: () => context.push('/currency'),
              ),
            ),
            const SizedBox(width: AppValues.spaceMD),
            Expanded(
              child: _QuickActionCard(
                icon: Icons.receipt_long_outlined,
                label: 'Tất Cả\nGiao Dịch',
                color: AppColors.categorySalary,
                onTap: () => context.push('/home/transactions'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _QuickActionCard({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppValues.spaceLG),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              color.withValues(alpha: 0.15),
              color.withValues(alpha: 0.05),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(AppValues.radiusXL),
          border: Border.all(color: color.withValues(alpha: 0.2)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: AppValues.iconXL),
            const SizedBox(height: AppValues.spaceMD),
            Text(
              label,
              style: AppTextStyles.titleSmall.copyWith(
                color: color,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
