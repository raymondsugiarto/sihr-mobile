import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/modules/overtime_summary/model/overtime_summary_filter_req.dart';
import 'package:hr_mobile/src/modules/overtime_summary/model/overtime_summary_res.dart';
import 'package:hr_mobile/src/modules/overtime_summary/repository/overtime_summary_repository.dart';
import 'package:injectable/injectable.dart';

@singleton
class OvertimeSummaryService {
  OvertimeSummaryService(this.repository);

  final OvertimeSummaryRepository repository;

  Future<OvertimeSummaryRes> findByFilter(
    OvertimeSummaryFilterReq params,
  ) async {
    try {
      return (await repository.findByFilter(params)).data;
    } catch (error) {
      throw AppError(error);
    }
  }
}
