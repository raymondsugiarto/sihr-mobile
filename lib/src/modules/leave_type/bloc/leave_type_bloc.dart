import 'package:bloc/bloc.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/leave_type/bloc/leave_type_event.dart';
import 'package:hr_mobile/src/modules/leave_type/model/leave_type_res.dart';
import 'package:hr_mobile/src/modules/leave_type/service/leave_type_service.dart';
import 'package:injectable/injectable.dart';

@injectable
class LeaveTypeBloc
    extends Bloc<LeaveTypeEvent, BlocState<dynamic, LeaveTypeEvent>> {
  LeaveTypeBloc(this.service) : super(const BlocState.initial()) {
    on<LeaveTypeEvent>((event, emit) async {
      await event.map(
        findByFilter: (event) async {
          try {
            emit(const BlocState.loading());
            final data = await service.findByFilter(event.params);
            emit(
              BlocState<PaginationResult<LeaveTypeRes>, LeaveTypeEvent>.success(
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

  final LeaveTypeService service;
}
