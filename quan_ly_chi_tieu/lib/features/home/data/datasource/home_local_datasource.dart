import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../shared/enums/transaction_type.dart';
import '../../domain/entities/transaction_entity.dart';

/// Local mock datasource providing realistic sample data.
/// Simulates what a real database/API would return.
class HomeLocalDatasource {
  /// Mock transactions reflecting Vietnamese spending patterns.
  List<TransactionEntity> getTransactions() {
    final now = DateTime.now();
    return [
      TransactionEntity(
        id: 't1',
        title: 'Mua sắm siêu thị',
        amount: 450000,
        type: TransactionType.expense,
        categoryId: 'food',
        categoryName: 'Ăn uống',
        categoryIcon: Icons.restaurant,
        categoryColor: AppColors.categoryFood,
        createdAt: now.subtract(const Duration(hours: 5)),
        note: 'Đi siêu thị cuối tuần',
      ),
      TransactionEntity(
        id: 't2',
        title: 'Nhận lương tháng 10',
        amount: 15000000,
        type: TransactionType.income,
        categoryId: 'salary',
        categoryName: 'Lương',
        categoryIcon: Icons.account_balance_wallet,
        categoryColor: AppColors.categorySalary,
        createdAt: now.subtract(const Duration(days: 1)),
        note: 'Lương tháng',
      ),
      TransactionEntity(
        id: 't3',
        title: 'Ăn tối Highlands',
        amount: 125000,
        type: TransactionType.expense,
        categoryId: 'food',
        categoryName: 'Ăn uống',
        categoryIcon: Icons.coffee,
        categoryColor: AppColors.categoryFood,
        createdAt: now.subtract(const Duration(days: 2)),
      ),
      TransactionEntity(
        id: 't4',
        title: 'Grab đi làm',
        amount: 85000,
        type: TransactionType.expense,
        categoryId: 'transport',
        categoryName: 'Di chuyển',
        categoryIcon: Icons.directions_car,
        categoryColor: AppColors.categoryTransport,
        createdAt: now.subtract(const Duration(days: 2)),
      ),
      TransactionEntity(
        id: 't5',
        title: 'Mua quần áo Uniqlo',
        amount: 1200000,
        type: TransactionType.expense,
        categoryId: 'shopping',
        categoryName: 'Mua sắm',
        categoryIcon: Icons.shopping_bag,
        categoryColor: AppColors.categoryShopping,
        createdAt: now.subtract(const Duration(days: 3)),
      ),
      TransactionEntity(
        id: 't6',
        title: 'Tiền điện tháng 10',
        amount: 350000,
        type: TransactionType.expense,
        categoryId: 'services',
        categoryName: 'Dịch vụ',
        categoryIcon: Icons.electrical_services,
        categoryColor: AppColors.categoryServices,
        createdAt: now.subtract(const Duration(days: 4)),
      ),
      TransactionEntity(
        id: 't7',
        title: 'Khám sức khỏe',
        amount: 500000,
        type: TransactionType.expense,
        categoryId: 'health',
        categoryName: 'Sức khỏe',
        categoryIcon: Icons.local_hospital,
        categoryColor: AppColors.categoryHealth,
        createdAt: now.subtract(const Duration(days: 5)),
      ),
      TransactionEntity(
        id: 't8',
        title: 'Xem phim CGV',
        amount: 180000,
        type: TransactionType.expense,
        categoryId: 'fun',
        categoryName: 'Giải trí',
        categoryIcon: Icons.movie,
        categoryColor: AppColors.categoryFun,
        createdAt: now.subtract(const Duration(days: 5)),
      ),
      TransactionEntity(
        id: 't9',
        title: 'Tiền nhà tháng 10',
        amount: 5000000,
        type: TransactionType.expense,
        categoryId: 'rent',
        categoryName: 'Nhà ở',
        categoryIcon: Icons.home,
        categoryColor: AppColors.categoryRent,
        createdAt: now.subtract(const Duration(days: 6)),
      ),
      TransactionEntity(
        id: 't10',
        title: 'Freelance dự án web',
        amount: 8000000,
        type: TransactionType.income,
        categoryId: 'salary',
        categoryName: 'Lương',
        categoryIcon: Icons.work,
        categoryColor: AppColors.categorySalary,
        createdAt: now.subtract(const Duration(days: 7)),
      ),
    ];
  }
}
