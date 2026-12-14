import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/leave_type/model/leave_type_filter_req.dart';
import 'package:hr_mobile/src/modules/leave_type/model/leave_type_res.dart';
import 'package:hr_mobile/src/modules/leave_type/repository/leave_type_repository.dart';
import 'package:injectable/injectable.dart';

@singleton
class LeaveTypeService {
  LeaveTypeService(this.repository);

  final LeaveTypeRepository repository;

  Future<PaginationResult<LeaveTypeRes>> findByFilter(
    LeaveTypeFilterReq params,
  ) async {
    try {
      return (await repository.findByFilter(params)).data;
    } catch (error) {
      throw AppError(error);
    }
  }
}
