import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_mobile/src/modules/leave_type/model/leave_type_filter_req.dart';

part 'leave_type_event.freezed.dart';

@freezed
sealed class LeaveTypeEvent with _$LeaveTypeEvent {
  const factory LeaveTypeEvent.findByFilter({
    required LeaveTypeFilterReq params,
  }) = _FindByFilter;
}
