import 'package:bloc/bloc.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/leave/bloc/leave_event.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_attachment_dto.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_request_res.dart';
import 'package:hr_mobile/src/modules/leave/service/leave_service.dart';
import 'package:injectable/injectable.dart';

@injectable
class LeaveBloc extends Bloc<LeaveEvent, BlocState<dynamic, LeaveEvent>> {
  LeaveBloc(this.service) : super(const BlocState.initial()) {
    on<LeaveEvent>((event, emit) async {
      await event.map(
        findByFilter: (event) async {
          try {
            emit(const BlocState.loading());
            final data = await service.findByFilter(event.params);
            emit(
              BlocState<PaginationResult<LeaveRequestRes>, LeaveEvent>.success(
                data: data,
                event: event,
              ),
            );
          } catch (error) {
            emit.handleError(error, (appError) => BlocState.error(appError));
          }
        },
        findByID: (event) async {
          try {
            emit(const BlocState.loading());
            final data = await service.findByID(event.id);
            emit(
              BlocState<LeaveRequestRes, LeaveEvent>.success(
                data: data,
                event: event,
              ),
            );
          } catch (error) {
            emit.handleError(error, (appError) => BlocState.error(appError));
          }
        },
        create: (event) async {
          try {
            emit(const BlocState.loading());
            final data = await service.create(event.data);
            emit(
              BlocState<LeaveRequestRes, LeaveEvent>.success(
                data: data,
                event: event,
              ),
            );
          } catch (error) {
            emit.handleError(error, (appError) => BlocState.error(appError));
          }
        },
        cancel: (event) async {
          try {
            emit(const BlocState.loading());
            await service.cancel(event.id);
            emit(BlocState<void, LeaveEvent>.success(event: event));
          } catch (error) {
            emit.handleError(error, (appError) => BlocState.error(appError));
          }
        },
        downloadAttachment: (event) async {
          try {
            emit(const BlocState.loading());
            final bytes = await service.downloadAttachment(event.id);
            emit(
              BlocState<LeaveAttachmentDto, LeaveEvent>.success(
                data: LeaveAttachmentDto(name: event.name, bytes: bytes),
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

  final LeaveService service;
}
