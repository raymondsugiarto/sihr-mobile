import 'package:hr_mobile/src/core/model/app_filter_dto.dart';
import 'package:json_annotation/json_annotation.dart';

part 'payslip_filter_req.g.dart';

/// `GET /me/payslips?year=&page=&pageSize=`.
@JsonSerializable(includeIfNull: false)
class PayslipFilterReq extends AppFilterDto {
  int? year;

  PayslipFilterReq({this.year, super.page, super.pageSize});

  factory PayslipFilterReq.fromJson(Map<String, dynamic> json) =>
      _$PayslipFilterReqFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$PayslipFilterReqToJson(this);

  factory PayslipFilterReq.fake() =>
      PayslipFilterReq(year: 2026, page: 1, pageSize: 20);
}
