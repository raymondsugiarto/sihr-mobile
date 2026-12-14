import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/modules/leave_calendar/model/leave_calendar_filter_req.dart';
import 'package:hr_mobile/src/modules/leave_calendar/model/leave_calendar_res.dart';
import 'package:hr_mobile/src/modules/leave_calendar/repository/leave_calendar_repository.dart';
import 'package:injectable/injectable.dart';

@singleton
class LeaveCalendarService {
  LeaveCalendarService(this.repository);

  final LeaveCalendarRepository repository;

  Future<LeaveCalendarRes> findByFilter(LeaveCalendarFilterReq params) async {
    try {
      return (await repository.findByFilter(params)).data;
    } catch (error) {
      throw AppError(error);
    }
  }
}
