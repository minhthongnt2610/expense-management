import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/services/firebase_service.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../data/repositories/insights_repository_impl.dart';
import '../../domain/entities/category_analytics_entity.dart';
import '../../domain/repositories/insights_repository.dart';
import '../../domain/usecases/get_expense_analytics_usecase.dart';

// ─── Dependency Providers ────────────────────────────────────────

final insightsRepositoryProvider = Provider<InsightsRepository>((ref) {
  final uid = ref.watch(currentUserIdProvider);
  if (uid == null) throw StateError('User not authenticated');
  return InsightsRepositoryImpl(ref.read(firestoreProvider), uid);
});

final getExpenseAnalyticsUseCaseProvider = Provider<GetExpenseAnalyticsUseCase>(
  (ref) => GetExpenseAnalyticsUseCase(ref.read(insightsRepositoryProvider)),
);

// ─── State Provider ──────────────────────────────────────────────

final expenseAnalyticsProvider = FutureProvider.autoDispose<ExpenseAnalyticsEntity>(
  (ref) async {
    ref.watch(currentUserIdProvider);
    final useCase = ref.read(getExpenseAnalyticsUseCaseProvider);
    return useCase();
  },
);
