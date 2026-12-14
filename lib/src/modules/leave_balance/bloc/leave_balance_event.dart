import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_mobile/src/modules/leave_balance/model/leave_balance_filter_req.dart';

part 'leave_balance_event.freezed.dart';

@freezed
sealed class LeaveBalanceEvent with _$LeaveBalanceEvent {
  const factory LeaveBalanceEvent.findByFilter({
    required LeaveBalanceFilterReq params,
  }) = _FindByFilter;
}
