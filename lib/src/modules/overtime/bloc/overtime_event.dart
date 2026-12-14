import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_mobile/src/modules/overtime/model/overtime_request_create_req.dart';
import 'package:hr_mobile/src/modules/overtime/model/overtime_request_filter_req.dart';

part 'overtime_event.freezed.dart';

@freezed
sealed class OvertimeEvent with _$OvertimeEvent {
  const factory OvertimeEvent.findByFilter({
    required OvertimeRequestFilterReq params,
  }) = _FindByFilter;

  const factory OvertimeEvent.findByID({required String id}) = _FindByID;

  const factory OvertimeEvent.create({required OvertimeRequestCreateReq data}) =
      _Create;

  const factory OvertimeEvent.cancel({required String id}) = _Cancel;
}
