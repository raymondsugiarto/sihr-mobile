import 'package:bloc/bloc.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/overtime/bloc/overtime_event.dart';
import 'package:hr_mobile/src/modules/overtime/model/overtime_request_res.dart';
import 'package:hr_mobile/src/modules/overtime/service/overtime_service.dart';
import 'package:injectable/injectable.dart';

@injectable
class OvertimeBloc
    extends Bloc<OvertimeEvent, BlocState<dynamic, OvertimeEvent>> {
  OvertimeBloc(this.service) : super(const BlocState.initial()) {
    on<OvertimeEvent>((event, emit) async {
      await event.map(
        findByFilter: (event) async {
          try {
            emit(const BlocState.loading());
            final data = await service.findByFilter(event.params);
            emit(
              BlocState<
                PaginationResult<OvertimeRequestRes>,
                OvertimeEvent
              >.success(data: data, event: event),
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
              BlocState<OvertimeRequestRes, OvertimeEvent>.success(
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
              BlocState<OvertimeRequestRes, OvertimeEvent>.success(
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
            emit(BlocState<void, OvertimeEvent>.success(event: event));
          } catch (error) {
            emit.handleError(error, (appError) => BlocState.error(appError));
          }
        },
      );
    });
  }

  final OvertimeService service;
}
