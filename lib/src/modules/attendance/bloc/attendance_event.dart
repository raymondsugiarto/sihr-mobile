import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_mobile/src/modules/attendance/model/attendance_day_filter_req.dart';

part 'attendance_event.freezed.dart';

@freezed
sealed class AttendanceEvent with _$AttendanceEvent {
  const factory AttendanceEvent.clockIn({String? reason}) = _ClockIn;

  const factory AttendanceEvent.clockOut({String? reason}) = _ClockOut;

  const factory AttendanceEvent.findByFilter({
    required AttendanceDayFilterReq params,
  }) = _FindByFilter;
}
