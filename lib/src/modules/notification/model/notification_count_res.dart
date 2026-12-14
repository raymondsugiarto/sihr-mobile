import 'package:json_annotation/json_annotation.dart';

part 'notification_count_res.g.dart';

/// `GET /notifications/unread-count`.
@JsonSerializable()
class NotificationCountRes {
  int count;

  NotificationCountRes({required this.count});

  factory NotificationCountRes.fromJson(Map<String, dynamic> json) =>
      _$NotificationCountResFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationCountResToJson(this);

  factory NotificationCountRes.fake() => NotificationCountRes(count: 3);
}
