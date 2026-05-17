import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/register_page.dart';
import '../../features/auth/presentation/providers/auth_provider.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/insights/presentation/pages/insights_page.dart';
import '../../features/add_expense/presentation/pages/add_expense_page.dart';
import '../../features/categories/presentation/pages/new_category_page.dart';
import '../../features/currency/presentation/pages/currency_converter_page.dart';
import '../../features/transactions/presentation/pages/all_transactions_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../widgets/app_bottom_nav.dart';
import '../constants/app_colors.dart';
import '../constants/app_values.dart';

/// GoRouter configuration with Firebase Auth guard.
/// Redirects unauthenticated users to /login and authenticated users away from auth pages.
GoRouter appRouter(WidgetRef ref) {
  return GoRouter(
    initialLocation: '/login',
    redirect: (context, state) {
      final authState = ref.read(authStateProvider);
      final isLoggedIn = authState.valueOrNull != null;
      final isAuthRoute = state.matchedLocation == '/login' ||
          state.matchedLocation == '/register';

      // If not logged in and not on auth page → redirect to login
      if (!isLoggedIn && !isAuthRoute) return '/login';

      // If logged in and on auth page → redirect to home
      if (isLoggedIn && isAuthRoute) return '/home';

      return null; // No redirect needed
    },
    routes: [
      // ─── Auth Routes ───────────────────────────────────────
      GoRoute(
        path: '/login',
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const LoginPage(),
          transitionsBuilder: _fadeTransition,
        ),
      ),
      GoRoute(
        path: '/register',
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const RegisterPage(),
          transitionsBuilder: _fadeTransition,
        ),
      ),

      // ─── Main App (Bottom Nav + FAB) ────────────────────────
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return _ScaffoldWithNav(navigationShell: navigationShell);
        },
        branches: [
          // ─── Home Tab ────────────────────────────────────────
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                pageBuilder: (context, state) => CustomTransitionPage(
                  key: state.pageKey,
                  child: const HomePage(),
                  transitionsBuilder: _fadeTransition,
                ),
                routes: [
                  GoRoute(
                    path: 'transactions',
                    pageBuilder: (context, state) => CustomTransitionPage(
                      key: state.pageKey,
                      child: const AllTransactionsPage(),
                      transitionsBuilder: _slideUpTransition,
                    ),
                  ),
                ],
              ),
            ],
          ),

          // ─── Insights Tab ────────────────────────────────────
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/insights',
                pageBuilder: (context, state) => CustomTransitionPage(
                  key: state.pageKey,
                  child: const InsightsPage(),
                  transitionsBuilder: _fadeTransition,
                ),
              ),
            ],
          ),

          // ─── Currency Converter Tab ──────────────────────────
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/currency',
                pageBuilder: (context, state) => CustomTransitionPage(
                  key: state.pageKey,
                  child: const CurrencyConverterPage(),
                  transitionsBuilder: _fadeTransition,
                ),
              ),
            ],
          ),

          // ─── Profile Tab ────────────────────────────────────
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                pageBuilder: (context, state) => CustomTransitionPage(
                  key: state.pageKey,
                  child: const ProfilePage(),
                  transitionsBuilder: _fadeTransition,
                ),
              ),
            ],
          ),
        ],
      ),

      // ─── Standalone Routes ─────────────────────────────────────
      GoRoute(
        path: '/add',
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const AddExpensePage(),
          transitionsBuilder: _slideUpTransition,
        ),
      ),
      GoRoute(
        path: '/new-category',
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const NewCategoryPage(),
          transitionsBuilder: _slideUpTransition,
        ),
      ),
    ],
  );
}

/// Fade transition for tab switches.
Widget _fadeTransition(
  BuildContext context,
  Animation<double> animation,
  Animation<double> secondaryAnimation,
  Widget child,
) {
  return FadeTransition(opacity: animation, child: child);
}

/// Slide-up transition for modal-style routes.
Widget _slideUpTransition(
  BuildContext context,
  Animation<double> animation,
  Animation<double> secondaryAnimation,
  Widget child,
) {
  final offsetAnimation = Tween<Offset>(
    begin: const Offset(0, 1),
    end: Offset.zero,
  ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOut));

  return SlideTransition(position: offsetAnimation, child: child);
}

/// Root scaffold with persistent bottom navigation and center FAB.
class _ScaffoldWithNav extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const _ScaffoldWithNav({required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: navigationShell,

      // ─── Floating Action Button (Add) ──────────────────────
      floatingActionButton: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors: [AppColors.primary, AppColors.primaryDark],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.4),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: FloatingActionButton(
          onPressed: () => context.push('/add'),
          backgroundColor: Colors.transparent,
          elevation: 0,
          shape: const CircleBorder(),
          child: const Icon(
            Icons.add_rounded,
            color: Colors.white,
            size: AppValues.iconXL,
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      // ─── Bottom Navigation ─────────────────────────────────
      bottomNavigationBar: AppBottomNav(
        currentIndex: navigationShell.currentIndex,
        onTap: (index) => navigationShell.goBranch(
          index,
          initialLocation: index == navigationShell.currentIndex,
        ),
      ),
    );
  }
}
