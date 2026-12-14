// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_filter_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotificationFilterReq _$NotificationFilterReqFromJson(
  Map<String, dynamic> json,
) => NotificationFilterReq(
  unreadOnly: json['unreadOnly'] as bool?,
  page: (json['page'] as num?)?.toInt(),
  pageSize: (json['pageSize'] as num?)?.toInt(),
);

Map<String, dynamic> _$NotificationFilterReqToJson(
  NotificationFilterReq instance,
) => <String, dynamic>{
  'page': ?instance.page,
  'pageSize': ?instance.pageSize,
  'unreadOnly': ?instance.unreadOnly,
};
