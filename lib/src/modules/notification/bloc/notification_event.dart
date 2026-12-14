import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_mobile/src/modules/notification/model/notification_filter_req.dart';

part 'notification_event.freezed.dart';

@freezed
sealed class NotificationEvent with _$NotificationEvent {
  const factory NotificationEvent.findByFilter({
    required NotificationFilterReq params,
  }) = _FindByFilter;

  const factory NotificationEvent.findUnreadCount() = _FindUnreadCount;

  const factory NotificationEvent.read({required String id}) = _Read;

  const factory NotificationEvent.readAll() = _ReadAll;
}
