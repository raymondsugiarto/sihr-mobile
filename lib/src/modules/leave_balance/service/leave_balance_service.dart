import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/modules/leave_balance/model/leave_balance_filter_req.dart';
import 'package:hr_mobile/src/modules/leave_balance/model/leave_balance_res.dart';
import 'package:hr_mobile/src/modules/leave_balance/repository/leave_balance_repository.dart';
import 'package:injectable/injectable.dart';

@singleton
class LeaveBalanceService {
  LeaveBalanceService(this.repository);

  final LeaveBalanceRepository repository;

  Future<List<LeaveBalanceRes>> findByFilter(
    LeaveBalanceFilterReq params,
  ) async {
    try {
      return (await repository.findByFilter(params)).data;
    } catch (error) {
      throw AppError(error);
    }
  }
}
