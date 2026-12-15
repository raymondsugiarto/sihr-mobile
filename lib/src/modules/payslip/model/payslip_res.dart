import 'package:hr_mobile/src/core/model/app_common_fields.dart';
import 'package:hr_mobile/src/modules/payslip/enum/payslip_run_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'payslip_res.g.dart';

/// A row of `GET /me/payslips`. `period` is `yyyy-MM`; amounts are whole rupiah.
@JsonSerializable()
class PayslipRes extends AppCommonFields {
  String period;
  int gross;
  int totalDeductions;
  int net;
  String? runStatus;

  PayslipRes({
    required super.id,
    required this.period,
    required this.gross,
    required this.totalDeductions,
    required this.net,
    this.runStatus,
    super.createdAt,
    super.createdBy,
    super.updatedAt,
    super.updatedBy,
    super.deletedAt,
    super.deletedBy,
  });

  PayslipRunStatus? get status => PayslipRunStatus.fromValue(runStatus);

  factory PayslipRes.fromJson(Map<String, dynamic> json) =>
      _$PayslipResFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$PayslipResToJson(this);

  factory PayslipRes.fake({
    String id = 'payslip-1',
    String period = '2026-11',
  }) => PayslipRes(
    id: id,
    period: period,
    gross: 8500000,
    totalDeductions: 1250000,
    net: 7250000,
    runStatus: PayslipRunStatus.approved.value,
  );
}
