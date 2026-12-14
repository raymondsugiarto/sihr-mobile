import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/attendance_correction/model/attendance_correction_create_req.dart';
import 'package:hr_mobile/src/modules/attendance_correction/model/attendance_correction_filter_req.dart';
import 'package:hr_mobile/src/modules/attendance_correction/model/attendance_correction_res.dart';
import 'package:hr_mobile/src/modules/attendance_correction/repository/attendance_correction_repository.dart';
import 'package:injectable/injectable.dart';

@singleton
class AttendanceCorrectionService {
  AttendanceCorrectionService(this.repository);

  final AttendanceCorrectionRepository repository;

  Future<PaginationResult<AttendanceCorrectionRes>> findByFilter(
    AttendanceCorrectionFilterReq params,
  ) async {
    try {
      return (await repository.findByFilter(params)).data;
    } catch (error) {
      throw AppError(error);
    }
  }

  Future<void> create(AttendanceCorrectionCreateReq data) async {
    try {
      await repository.create(data);
    } catch (error) {
      throw AppError(error);
    }
  }

  Future<void> cancel(String id) async {
    try {
      await repository.cancel(id);
    } catch (error) {
      throw AppError(error);
    }
  }
}
