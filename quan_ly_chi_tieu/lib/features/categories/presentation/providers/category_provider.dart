import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/services/firebase_service.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../data/datasource/category_firestore_datasource.dart';
import '../../data/repositories/category_repository_impl.dart';
import '../../domain/entities/category_entity.dart';
import '../../domain/repositories/category_repository.dart';
import '../../domain/usecases/save_category_usecase.dart';

// ─── Dependency Providers ────────────────────────────────────────

final categoryFirestoreDatasourceProvider = Provider<CategoryFirestoreDatasource>((ref) {
  final uid = ref.watch(currentUserIdProvider);
  if (uid == null) throw StateError('User not authenticated');
  return CategoryFirestoreDatasource(ref.read(firestoreProvider), uid);
});

final categoryRepositoryProvider = Provider<CategoryRepository>(
  (ref) => CategoryRepositoryImpl(ref.read(categoryFirestoreDatasourceProvider)),
);

final saveCategoryUseCaseProvider = Provider<SaveCategoryUseCase>(
  (ref) => SaveCategoryUseCase(ref.read(categoryRepositoryProvider)),
);

// ─── State ───────────────────────────────────────────────────────

class NewCategoryState {
  final String name;
  final IconData? selectedIcon;
  final Color color;
  final bool isLoading;
  final String? error;

  const NewCategoryState({
    this.name = '',
    this.selectedIcon,
    this.color = AppColors.primary,
    this.isLoading = false,
    this.error,
  });

  NewCategoryState copyWith({
    String? name,
    IconData? selectedIcon,
    Color? color,
    bool? isLoading,
    String? error,
  }) {
    return NewCategoryState(
      name: name ?? this.name,
      selectedIcon: selectedIcon ?? this.selectedIcon,
      color: color ?? this.color,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }

  bool get isValid => name.isNotEmpty && selectedIcon != null;
}

// ─── State Notifier ──────────────────────────────────────────────

class NewCategoryNotifier extends StateNotifier<NewCategoryState> {
  final SaveCategoryUseCase _saveCategoryUseCase;

  NewCategoryNotifier(this._saveCategoryUseCase)
      : super(const NewCategoryState());

  void updateName(String name) {
    state = state.copyWith(name: name);
  }

  void selectIcon(IconData icon) {
    state = state.copyWith(selectedIcon: icon);
  }

  void selectColor(Color color) {
    state = state.copyWith(color: color);
  }

  Future<bool> saveCategory() async {
    if (!state.isValid) {
      state = state.copyWith(error: 'Vui lòng nhập tên và chọn biểu tượng');
      return false;
    }

    state = state.copyWith(isLoading: true, error: null);

    try {
      final category = CategoryEntity(
        id: 'cat_${DateTime.now().millisecondsSinceEpoch}',
        name: state.name,
        icon: state.selectedIcon!,
        color: state.color,
        createdAt: DateTime.now(),
      );

      await _saveCategoryUseCase(category);
      state = const NewCategoryState(); // Reset
      return true;
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
      return false;
    }
  }
}

final newCategoryProvider =
    StateNotifierProvider.autoDispose<NewCategoryNotifier, NewCategoryState>(
  (ref) => NewCategoryNotifier(ref.read(saveCategoryUseCaseProvider)),
);
