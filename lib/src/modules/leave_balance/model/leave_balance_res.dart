import 'package:faker/faker.dart';
import 'package:hr_mobile/src/core/model/app_common_fields.dart';
import 'package:json_annotation/json_annotation.dart';

part 'leave_balance_res.g.dart';

/// The employee's balance of one leave type for one year (PRD FR-5.2).
@JsonSerializable()
class LeaveBalanceRes extends AppCommonFields {
  String leaveTypeId;
  String leaveTypeCode;
  String leaveTypeName;
  int year;
  double entitlement;
  double used;
  double pending;
  double remaining;
  String note;

  LeaveBalanceRes({
    required this.leaveTypeId,
    required this.leaveTypeCode,
    required this.leaveTypeName,
    required this.year,
    required this.entitlement,
    required this.used,
    required this.pending,
    required this.remaining,
    required this.note,
    required super.id,
    super.createdAt,
    super.createdBy,
    super.updatedAt,
    super.updatedBy,
    super.deletedAt,
    super.deletedBy,
  });

  factory LeaveBalanceRes.fromJson(Map<String, dynamic> json) =>
      _$LeaveBalanceResFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$LeaveBalanceResToJson(this);

  factory LeaveBalanceRes.fake() {
    final faker = Faker();
    return LeaveBalanceRes(
      id: faker.guid.guid(),
      leaveTypeId: faker.guid.guid(),
      leaveTypeCode: 'ANNUAL',
      leaveTypeName: 'Annual leave',
      year: 2026,
      entitlement: 12,
      used: 3,
      pending: 1.5,
      remaining: 7.5,
      note: '',
      updatedAt: DateTime.utc(2026, 11, 1),
    );
  }
}
