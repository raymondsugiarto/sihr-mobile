import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_request_create_req.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_request_filter_req.dart';

part 'leave_event.freezed.dart';

@freezed
sealed class LeaveEvent with _$LeaveEvent {
  const factory LeaveEvent.findByFilter({
    required LeaveRequestFilterReq params,
  }) = _FindByFilter;

  const factory LeaveEvent.findByID({required String id}) = _FindByID;

  const factory LeaveEvent.create({required LeaveRequestCreateReq data}) =
      _Create;

  const factory LeaveEvent.cancel({required String id}) = _Cancel;

  const factory LeaveEvent.downloadAttachment({
    required String id,
    required String name,
  }) = _DownloadAttachment;
}
