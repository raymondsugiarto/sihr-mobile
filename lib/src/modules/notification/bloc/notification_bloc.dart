import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/notification/bloc/notification_event.dart';
import 'package:hr_mobile/src/modules/notification/model/notification_res.dart';
import 'package:hr_mobile/src/modules/notification/service/notification_service.dart';
import 'package:injectable/injectable.dart';

@injectable
class NotificationBloc
    extends Bloc<NotificationEvent, BlocState<dynamic, NotificationEvent>> {
  NotificationBloc(this.service) : super(const BlocState.initial()) {
    on<NotificationEvent>((event, emit) async {
      await event.map(
        findByFilter: (event) async {
          try {
            emit(const BlocState.loading());
            final data = await service.findByFilter(event.params);
            emit(
              BlocState<
                PaginationResult<NotificationRes>,
                NotificationEvent
              >.success(data: data, event: event),
            );
          } catch (error) {
            emit.handleError(error, (appError) => BlocState.error(appError));
          }
        },
        findUnreadCount: (event) async {
          try {
            final data = await service.findUnreadCount();
            emit(
              BlocState<int, NotificationEvent>.success(
                data: data,
                event: event,
              ),
            );
          } catch (error) {
            emit.handleError(error, (appError) => BlocState.error(appError));
          }
        },
        read: (event) async {
          try {
            final data = await service.read(event.id);
            emit(
              BlocState<NotificationRes, NotificationEvent>.success(
                data: data,
                event: event,
              ),
            );
          } catch (error) {
            emit.handleError(error, (appError) => BlocState.error(appError));
          }
        },
        readAll: (event) async {
          try {
            emit(const BlocState.loading());
            final data = await service.readAll();
            emit(
              BlocState<int, NotificationEvent>.success(
                data: data,
                event: event,
              ),
            );
          } catch (error) {
            emit.handleError(error, (appError) => BlocState.error(appError));
          }
        },
      );
    });
  }

  final NotificationService service;

  /// The shared unread count, for the bell badge.
  ValueListenable<int> get unreadCount => service.unreadCount;
}
