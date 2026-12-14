import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_mobile/src/modules/attendance_correction/model/attendance_correction_create_req.dart';
import 'package:hr_mobile/src/modules/attendance_correction/model/attendance_correction_filter_req.dart';

part 'attendance_correction_event.freezed.dart';

@freezed
sealed class AttendanceCorrectionEvent with _$AttendanceCorrectionEvent {
  const factory AttendanceCorrectionEvent.findByFilter({
    required AttendanceCorrectionFilterReq params,
  }) = _FindByFilter;

  const factory AttendanceCorrectionEvent.create({
    required AttendanceCorrectionCreateReq data,
  }) = _Create;

  const factory AttendanceCorrectionEvent.cancel({required String id}) =
      _Cancel;
}
