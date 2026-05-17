import '../entities/dashboard_entity.dart';
import '../repositories/home_repository.dart';

/// Use case: Fetch dashboard data for the home screen.
/// Single responsibility - only orchestrates dashboard data retrieval.
class GetDashboardDataUseCase {
  final HomeRepository _repository;

  const GetDashboardDataUseCase(this._repository);

  Future<DashboardEntity> call() {
    return _repository.getDashboardData();
  }
}
