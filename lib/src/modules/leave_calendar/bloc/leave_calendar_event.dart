import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_mobile/src/modules/leave_calendar/model/leave_calendar_filter_req.dart';

part 'leave_calendar_event.freezed.dart';

@freezed
sealed class LeaveCalendarEvent with _$LeaveCalendarEvent {
  const factory LeaveCalendarEvent.findByFilter({
    required LeaveCalendarFilterReq params,
  }) = _FindByFilter;
}
