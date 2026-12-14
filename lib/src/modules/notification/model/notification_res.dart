import 'package:faker/faker.dart';
import 'package:hr_mobile/src/core/model/app_common_fields.dart';
import 'package:hr_mobile/src/modules/notification/enum/notification_type.dart';
import 'package:hr_mobile/src/modules/notification/model/notification_data_item.dart';
import 'package:json_annotation/json_annotation.dart';

part 'notification_res.g.dart';

/// One in-app notification (PRD 3.7). `readAt` is null while unread.
@JsonSerializable(explicitToJson: true)
class NotificationRes extends AppCommonFields {
  String type;
  String title;
  String body;
  NotificationDataItem? data;
  DateTime? readAt;

  NotificationRes({
    required this.type,
    required this.title,
    required this.body,
    this.data,
    this.readAt,
    required super.id,
    super.createdAt,
    super.createdBy,
    super.updatedAt,
    super.updatedBy,
    super.deletedAt,
    super.deletedBy,
  });

  bool get isRead => readAt != null;

  NotificationType? get notificationType => NotificationType.fromValue(type);

  factory NotificationRes.fromJson(Map<String, dynamic> json) =>
      _$NotificationResFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$NotificationResToJson(this);

  factory NotificationRes.fake() {
    final faker = Faker();
    return NotificationRes(
      id: faker.guid.guid(),
      type: NotificationType.leaveReviewed.value,
      title: faker.lorem.sentence(),
      body: faker.lorem.sentence(),
      data: NotificationDataItem.fake(),
      createdAt: DateTime.utc(2026, 12, 10, 8),
    );
  }
}
