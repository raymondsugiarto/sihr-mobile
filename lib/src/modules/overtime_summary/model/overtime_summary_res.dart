import 'package:json_annotation/json_annotation.dart';

part 'overtime_summary_res.g.dart';

/// Approved overtime of the caller in one month (PRD FR-6.4).
/// `paidMinutes` is the sum of the rounded minutes (the payroll input),
/// `computedMinutes` the unrounded sum.
@JsonSerializable()
class OvertimeSummaryRes {
  String month;
  int requestCount;
  int computedMinutes;
  int paidMinutes;
  double paidHours;

  OvertimeSummaryRes({
    required this.month,
    required this.requestCount,
    required this.computedMinutes,
    required this.paidMinutes,
    required this.paidHours,
  });

  factory OvertimeSummaryRes.fromJson(Map<String, dynamic> json) =>
      _$OvertimeSummaryResFromJson(json);

  Map<String, dynamic> toJson() => _$OvertimeSummaryResToJson(this);

  factory OvertimeSummaryRes.fake() => OvertimeSummaryRes(
    month: '2026-11',
    requestCount: 3,
    computedMinutes: 380,
    paidMinutes: 375,
    paidHours: 6.25,
  );
}
