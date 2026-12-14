import 'package:flutter/foundation.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/notification/model/notification_filter_req.dart';
import 'package:hr_mobile/src/modules/notification/model/notification_res.dart';
import 'package:hr_mobile/src/modules/notification/repository/notification_repository.dart';
import 'package:injectable/injectable.dart';

@singleton
class NotificationService {
  NotificationService(this.repository);

  final NotificationRepository repository;

  final ValueNotifier<int> _unreadCount = ValueNotifier<int>(0);

  /// The last known unread count, shared by every bell badge and the list.
  ValueListenable<int> get unreadCount => _unreadCount;

  Future<PaginationResult<NotificationRes>> findByFilter(
    NotificationFilterReq params,
  ) async {
    try {
      return (await repository.findByFilter(params)).data;
    } catch (error) {
      throw AppError(error);
    }
  }

  Future<int> findUnreadCount() async {
    try {
      final count = (await repository.findUnreadCount()).data.count;
      _unreadCount.value = count;
      return count;
    } catch (error) {
      throw AppError(error);
    }
  }

  /// Marks one notification read, then refreshes the badge (best effort).
  Future<NotificationRes> read(String id) async {
    final NotificationRes notification;
    try {
      notification = (await repository.read(id)).data;
    } catch (error) {
      throw AppError(error);
    }
    try {
      await findUnreadCount();
    } on AppError {
      // The badge catches up on the next refresh.
    }
    return notification;
  }

  /// Marks everything read and returns how many were updated.
  Future<int> readAll() async {
    try {
      final updated = (await repository.readAll()).data.updated;
      _unreadCount.value = 0;
      return updated;
    } catch (error) {
      throw AppError(error);
    }
  }
}
