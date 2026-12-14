import 'package:bloc/bloc.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/modules/leave_calendar/bloc/leave_calendar_event.dart';
import 'package:hr_mobile/src/modules/leave_calendar/model/leave_calendar_res.dart';
import 'package:hr_mobile/src/modules/leave_calendar/service/leave_calendar_service.dart';
import 'package:injectable/injectable.dart';

@injectable
class LeaveCalendarBloc
    extends Bloc<LeaveCalendarEvent, BlocState<dynamic, LeaveCalendarEvent>> {
  LeaveCalendarBloc(this.service) : super(const BlocState.initial()) {
    on<LeaveCalendarEvent>((event, emit) async {
      await event.map(
        findByFilter: (event) async {
          try {
            emit(const BlocState.loading());
            final data = await service.findByFilter(event.params);
            emit(
              BlocState<LeaveCalendarRes, LeaveCalendarEvent>.success(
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

  final LeaveCalendarService service;
}
