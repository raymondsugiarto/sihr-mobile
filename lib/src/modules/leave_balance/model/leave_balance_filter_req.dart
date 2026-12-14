import 'package:json_annotation/json_annotation.dart';

part 'leave_balance_filter_req.g.dart';

/// `GET /me/leave-balances?year=` (not paged).
@JsonSerializable(includeIfNull: false)
class LeaveBalanceFilterReq {
  int? year;

  LeaveBalanceFilterReq({this.year});

  factory LeaveBalanceFilterReq.fromJson(Map<String, dynamic> json) =>
      _$LeaveBalanceFilterReqFromJson(json);

  Map<String, dynamic> toJson() => _$LeaveBalanceFilterReqToJson(this);

  factory LeaveBalanceFilterReq.fake() => LeaveBalanceFilterReq(year: 2026);
}
