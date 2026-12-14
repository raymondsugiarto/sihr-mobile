import 'package:faker/faker.dart';
import 'package:hr_mobile/src/modules/overtime/enum/overtime_source.dart';
import 'package:json_annotation/json_annotation.dart';

part 'overtime_request_create_req.g.dart';

/// `POST /overtime-requests` body. `startTime` / `endTime` are `HH:mm`; an end
/// at or before the start means the next day (cross-midnight).
@JsonSerializable()
class OvertimeRequestCreateReq {
  String source;
  String workDate;
  String startTime;
  String endTime;
  String reason;

  OvertimeRequestCreateReq({
    required this.source,
    required this.workDate,
    required this.startTime,
    required this.endTime,
    required this.reason,
  });

  factory OvertimeRequestCreateReq.fromJson(Map<String, dynamic> json) =>
      _$OvertimeRequestCreateReqFromJson(json);

  Map<String, dynamic> toJson() => _$OvertimeRequestCreateReqToJson(this);

  factory OvertimeRequestCreateReq.fake() => OvertimeRequestCreateReq(
    source: OvertimeSource.request.value,
    workDate: '2026-11-20',
    startTime: '18:00',
    endTime: '20:00',
    reason: Faker().lorem.sentence(),
  );
}
