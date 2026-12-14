import 'package:faker/faker.dart';
import 'package:hr_mobile/src/modules/attendance/enum/attendance_day_status.dart';
import 'package:hr_mobile/src/modules/attendance/model/attendance_event_res.dart';
import 'package:json_annotation/json_annotation.dart';

part 'attendance_day_res.g.dart';

/// One computed work day (`GET /me/attendance-days`). Not a stored entity, so
/// it carries no audit fields.
@JsonSerializable(explicitToJson: true)
class AttendanceDayRes {
  String date;
  String status;
  String? shiftName;
  DateTime? scheduledStart;
  DateTime? scheduledEnd;
  AttendanceEventRes? clockIn;
  AttendanceEventRes? clockOut;
  bool isLate;
  int lateMinutes;
  bool isEarlyLeave;
  int earlyLeaveMinutes;
  bool isAbsent;
  bool missingClockOut;
  int workedMinutes;
  int pendingCount;
  String? holidayName;

  AttendanceDayRes({
    required this.date,
    required this.status,
    this.shiftName,
    this.scheduledStart,
    this.scheduledEnd,
    this.clockIn,
    this.clockOut,
    required this.isLate,
    required this.lateMinutes,
    required this.isEarlyLeave,
    required this.earlyLeaveMinutes,
    required this.isAbsent,
    required this.missingClockOut,
    required this.workedMinutes,
    required this.pendingCount,
    this.holidayName,
  });

  AttendanceDayStatus? get dayStatus => AttendanceDayStatus.fromValue(status);

  factory AttendanceDayRes.fromJson(Map<String, dynamic> json) =>
      _$AttendanceDayResFromJson(json);

  Map<String, dynamic> toJson() => _$AttendanceDayResToJson(this);

  factory AttendanceDayRes.fake() {
    final faker = Faker();
    return AttendanceDayRes(
      date: '2026-11-30',
      status: AttendanceDayStatus.present.value,
      shiftName: faker.lorem.word(),
      scheduledStart: DateTime.utc(2026, 11, 30, 1),
      scheduledEnd: DateTime.utc(2026, 11, 30, 10),
      clockIn: AttendanceEventRes.fake(),
      isLate: false,
      lateMinutes: 0,
      isEarlyLeave: false,
      earlyLeaveMinutes: 0,
      isAbsent: false,
      missingClockOut: true,
      workedMinutes: 0,
      pendingCount: 0,
    );
  }
}
