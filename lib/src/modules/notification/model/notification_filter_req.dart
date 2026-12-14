import 'package:hr_mobile/src/core/model/app_filter_dto.dart';
import 'package:json_annotation/json_annotation.dart';

part 'notification_filter_req.g.dart';

/// `GET /notifications?unreadOnly=true&page=&pageSize=`.
@JsonSerializable(includeIfNull: false)
class NotificationFilterReq extends AppFilterDto {
  bool? unreadOnly;

  NotificationFilterReq({this.unreadOnly, super.page, super.pageSize});

  factory NotificationFilterReq.fromJson(Map<String, dynamic> json) =>
      _$NotificationFilterReqFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$NotificationFilterReqToJson(this);

  factory NotificationFilterReq.fake() =>
      NotificationFilterReq(unreadOnly: true, page: 1, pageSize: 20);
}
