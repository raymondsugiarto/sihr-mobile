import 'package:faker/faker.dart';
import 'package:hr_mobile/src/core/model/app_common_fields.dart';
import 'package:json_annotation/json_annotation.dart';

part 'leave_type_res.g.dart';

/// A leave type of the tenant (PRD FR-5.1).
@JsonSerializable()
class LeaveTypeRes extends AppCommonFields {
  String code;
  String name;
  String description;
  bool isPaid;
  double defaultAnnualQuota;
  bool tracksBalance;
  bool requiresAttachment;
  bool allowHalfDay;
  bool isActive;

  LeaveTypeRes({
    required this.code,
    required this.name,
    required this.description,
    required this.isPaid,
    required this.defaultAnnualQuota,
    required this.tracksBalance,
    required this.requiresAttachment,
    required this.allowHalfDay,
    required this.isActive,
    required super.id,
    super.createdAt,
    super.createdBy,
    super.updatedAt,
    super.updatedBy,
    super.deletedAt,
    super.deletedBy,
  });

  factory LeaveTypeRes.fromJson(Map<String, dynamic> json) =>
      _$LeaveTypeResFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$LeaveTypeResToJson(this);

  factory LeaveTypeRes.fake() {
    final faker = Faker();
    return LeaveTypeRes(
      id: faker.guid.guid(),
      code: 'ANNUAL',
      name: 'Annual leave',
      description: faker.lorem.sentence(),
      isPaid: true,
      defaultAnnualQuota: 12,
      tracksBalance: true,
      requiresAttachment: false,
      allowHalfDay: true,
      isActive: true,
      createdAt: DateTime.utc(2026, 1, 1),
      updatedAt: DateTime.utc(2026, 1, 2),
    );
  }
}
