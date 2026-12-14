import 'package:json_annotation/json_annotation.dart';

part 'overtime_summary_filter_req.g.dart';

/// `GET /me/overtime-summary?month=yyyy-MM` (not paged).
@JsonSerializable(includeIfNull: false)
class OvertimeSummaryFilterReq {
  String? month;

  OvertimeSummaryFilterReq({this.month});

  factory OvertimeSummaryFilterReq.fromJson(Map<String, dynamic> json) =>
      _$OvertimeSummaryFilterReqFromJson(json);

  Map<String, dynamic> toJson() => _$OvertimeSummaryFilterReqToJson(this);

  factory OvertimeSummaryFilterReq.fake() =>
      OvertimeSummaryFilterReq(month: '2026-11');
}
