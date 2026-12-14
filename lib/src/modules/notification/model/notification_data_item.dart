import 'package:json_annotation/json_annotation.dart';

part 'notification_data_item.g.dart';

/// The `data` object of a notification: the entity it is about.
@JsonSerializable(includeIfNull: false)
class NotificationDataItem {
  String? id;
  String? employeeId;

  NotificationDataItem({this.id, this.employeeId});

  factory NotificationDataItem.fromJson(Map<String, dynamic> json) =>
      _$NotificationDataItemFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationDataItemToJson(this);

  factory NotificationDataItem.fake() =>
      NotificationDataItem(id: 'entity-1', employeeId: 'employee-1');
}
