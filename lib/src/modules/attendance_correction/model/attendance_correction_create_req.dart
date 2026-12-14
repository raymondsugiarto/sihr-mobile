import 'package:faker/faker.dart';
import 'package:json_annotation/json_annotation.dart';

part 'attendance_correction_create_req.g.dart';

/// `POST /attendance-corrections` body.
@JsonSerializable()
class AttendanceCorrectionCreateReq {
  String workDate;
  String eventType;
  @JsonKey(toJson: _utc)
  DateTime requestedAt;
  String reason;

  AttendanceCorrectionCreateReq({
    required this.workDate,
    required this.eventType,
    required this.requestedAt,
    required this.reason,
  });

  factory AttendanceCorrectionCreateReq.fromJson(Map<String, dynamic> json) =>
      _$AttendanceCorrectionCreateReqFromJson(json);

  Map<String, dynamic> toJson() => _$AttendanceCorrectionCreateReqToJson(this);

  factory AttendanceCorrectionCreateReq.fake() => AttendanceCorrectionCreateReq(
    workDate: '2026-11-27',
    eventType: 'clock_out',
    requestedAt: DateTime.utc(2026, 11, 27, 10, 5),
    reason: Faker().lorem.sentence(),
  );
}

String _utc(DateTime value) => value.toUtc().toIso8601String();
