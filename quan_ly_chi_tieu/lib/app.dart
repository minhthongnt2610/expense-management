import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'core/constants/app_strings.dart';
import 'core/routes/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/presentation/providers/auth_provider.dart';

/// Root application widget.
/// Configures Material 3 theme, GoRouter with auth guard, and app metadata.
class PennyPalApp extends ConsumerWidget {
  const PennyPalApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch auth state to trigger router rebuild on login/logout
    ref.watch(authStateProvider);

    final router = appRouter(ref);

    return MaterialApp.router(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,

      // ─── Theme ─────────────────────────────────────────────
      theme: AppTheme.light,

      // ─── Router ────────────────────────────────────────────
      routerConfig: router,
    );
  }
}
