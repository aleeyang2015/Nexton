import '../../../../core/utils/base_usecase.dart';
import '../../../../core/utils/result.dart';
import '../entities/public_holidays.dart';
import '../repositories/leave_repository.dart';

/// Loads the company's public holidays (`GET /core_hr/holidays`, #130),
/// which the leave form leaves out of a range on a type that does not count
/// them, and skips for the return date on every type.
class GetPublicHolidaysUseCase implements NoParamsUseCase<PublicHolidays> {
  final LeaveRepository _repository;

  GetPublicHolidaysUseCase(this._repository);

  @override
  FutureResult<PublicHolidays> call() => _repository.publicHolidays();
}
