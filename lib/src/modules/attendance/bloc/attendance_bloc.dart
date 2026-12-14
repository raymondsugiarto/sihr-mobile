import 'package:bloc/bloc.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/attendance/bloc/attendance_event.dart';
import 'package:hr_mobile/src/modules/attendance/model/attendance_day_res.dart';
import 'package:hr_mobile/src/modules/attendance/model/attendance_event_res.dart';
import 'package:hr_mobile/src/modules/attendance/service/attendance_service.dart';
import 'package:injectable/injectable.dart';

@injectable
class AttendanceBloc
    extends Bloc<AttendanceEvent, BlocState<dynamic, AttendanceEvent>> {
  AttendanceBloc(this.service) : super(const BlocState.initial()) {
    on<AttendanceEvent>((event, emit) async {
      await event.map(
        clockIn: (event) async {
          try {
            emit(const BlocState.loading());
            final data = await service.clockIn(reason: event.reason);
            emit(
              BlocState<AttendanceEventRes, AttendanceEvent>.success(
                data: data,
                event: event,
              ),
            );
          } catch (error) {
            emit.handleError(error, (appError) => BlocState.error(appError));
          }
        },
        clockOut: (event) async {
          try {
            emit(const BlocState.loading());
            final data = await service.clockOut(reason: event.reason);
            emit(
              BlocState<AttendanceEventRes, AttendanceEvent>.success(
                data: data,
                event: event,
              ),
            );
          } catch (error) {
            emit.handleError(error, (appError) => BlocState.error(appError));
          }
        },
        findByFilter: (event) async {
          try {
            emit(const BlocState.loading());
            final data = await service.findByFilter(event.params);
            emit(
              BlocState<
                PaginationResult<AttendanceDayRes>,
                AttendanceEvent
              >.success(data: data, event: event),
            );
          } catch (error) {
            emit.handleError(error, (appError) => BlocState.error(appError));
          }
        },
      );
    });
  }

  final AttendanceService service;
}
