import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/services/firebase_service.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../data/datasource/home_firestore_datasource.dart';
import '../../data/repositories/home_repository_impl.dart';
import '../../domain/entities/dashboard_entity.dart';
import '../../domain/repositories/home_repository.dart';
import '../../domain/usecases/get_dashboard_data_usecase.dart';

// ─── Dependency Providers ────────────────────────────────────────

/// Firestore datasource scoped to the current user's UID.
final homeFirestoreDatasourceProvider = Provider<HomeFirestoreDatasource>((ref) {
  final uid = ref.watch(currentUserIdProvider);
  if (uid == null) throw StateError('User not authenticated');
  return HomeFirestoreDatasource(ref.read(firestoreProvider), uid);
});

final homeRepositoryProvider = Provider<HomeRepository>(
  (ref) => HomeRepositoryImpl(ref.read(homeFirestoreDatasourceProvider)),
);

final getDashboardDataUseCaseProvider = Provider<GetDashboardDataUseCase>(
  (ref) => GetDashboardDataUseCase(ref.read(homeRepositoryProvider)),
);

// ─── State Provider ──────────────────────────────────────────────

/// Async provider for dashboard data.
/// Re-fetches when auth state changes (user-scoped).
final dashboardProvider = FutureProvider.autoDispose<DashboardEntity>(
  (ref) async {
    // Ensure we re-fetch when user changes
    ref.watch(currentUserIdProvider);
    final useCase = ref.read(getDashboardDataUseCaseProvider);
    return useCase();
  },
);
