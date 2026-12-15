import 'package:hr_mobile/src/modules/payslip/enum/payslip_line_kind.dart';
import 'package:hr_mobile/src/modules/payslip/model/payslip_line_item.dart';
import 'package:hr_mobile/src/modules/payslip/model/payslip_res.dart';
import 'package:json_annotation/json_annotation.dart';

part 'payslip_detail_res.g.dart';

/// `GET /me/payslips/{id}`: the summary plus company, pay basis, working facts
/// and the earning and deduction lines.
@JsonSerializable(explicitToJson: true)
class PayslipDetailRes extends PayslipRes {
  String? companyName;
  String? employeeNumber;
  String? employeeName;
  int baseSalary;
  int basePay;
  int overtimePay;
  int employedDays;
  int periodDays;
  int workingDayBasis;
  int overtimeMinutes;
  num unpaidLeaveDays;
  int absentDays;
  List<PayslipLineItem> lines;

  PayslipDetailRes({
    required super.id,
    required super.period,
    required super.gross,
    required super.totalDeductions,
    required super.net,
    super.runStatus,
    this.companyName,
    this.employeeNumber,
    this.employeeName,
    this.baseSalary = 0,
    this.basePay = 0,
    this.overtimePay = 0,
    this.employedDays = 0,
    this.periodDays = 0,
    this.workingDayBasis = 0,
    this.overtimeMinutes = 0,
    this.unpaidLeaveDays = 0,
    this.absentDays = 0,
    this.lines = const [],
  });

  /// Lines that add to the pay.
  List<PayslipLineItem> get earnings =>
      lines.where((l) => l.lineKind == PayslipLineKind.earning).toList();

  /// Lines that are taken off the pay.
  List<PayslipLineItem> get deductions =>
      lines.where((l) => l.lineKind == PayslipLineKind.deduction).toList();

  factory PayslipDetailRes.fromJson(Map<String, dynamic> json) =>
      _$PayslipDetailResFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$PayslipDetailResToJson(this);

  factory PayslipDetailRes.fake({String id = 'payslip-1'}) => PayslipDetailRes(
    id: id,
    period: '2026-11',
    gross: 8500000,
    totalDeductions: 1250000,
    net: 7250000,
    runStatus: 'approved',
    companyName: 'PT Acme Indonesia',
    employeeNumber: 'EMP-001',
    employeeName: 'Budi Santoso',
    baseSalary: 8000000,
    basePay: 8000000,
    overtimePay: 500000,
    employedDays: 30,
    periodDays: 30,
    workingDayBasis: 21,
    overtimeMinutes: 150,
    unpaidLeaveDays: 1.5,
    absentDays: 1,
    lines: [
      PayslipLineItem.fake(amount: 8500000),
      PayslipLineItem.fake(kind: PayslipLineKind.deduction, amount: 1250000),
    ],
  );
}
