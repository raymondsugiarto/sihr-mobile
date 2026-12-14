import 'package:json_annotation/json_annotation.dart';

part 'notification_read_all_res.g.dart';

/// `POST /notifications/read-all`: how many notifications were marked read.
@JsonSerializable()
class NotificationReadAllRes {
  int updated;

  NotificationReadAllRes({required this.updated});

  factory NotificationReadAllRes.fromJson(Map<String, dynamic> json) =>
      _$NotificationReadAllResFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationReadAllResToJson(this);

  factory NotificationReadAllRes.fake() => NotificationReadAllRes(updated: 3);
}
