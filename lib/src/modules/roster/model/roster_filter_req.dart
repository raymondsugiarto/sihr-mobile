import 'package:hr_mobile/src/core/model/app_filter_dto.dart';
import 'package:json_annotation/json_annotation.dart';

part 'roster_filter_req.g.dart';

/// `GET /me/roster?startDate=&endDate=` (dates `yyyy-MM-dd`).
@JsonSerializable(includeIfNull: false)
class RosterFilterReq extends AppFilterDto {
  String startDate;
  String endDate;

  RosterFilterReq({
    required this.startDate,
    required this.endDate,
    super.page,
    super.pageSize,
  });

  factory RosterFilterReq.fromJson(Map<String, dynamic> json) =>
      _$RosterFilterReqFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$RosterFilterReqToJson(this);

  factory RosterFilterReq.fake() =>
      RosterFilterReq(startDate: '2026-11-30', endDate: '2026-12-06');
}
