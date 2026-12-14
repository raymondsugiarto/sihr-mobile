import 'package:bloc/bloc.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/modules/leave_balance/bloc/leave_balance_event.dart';
import 'package:hr_mobile/src/modules/leave_balance/model/leave_balance_res.dart';
import 'package:hr_mobile/src/modules/leave_balance/service/leave_balance_service.dart';
import 'package:injectable/injectable.dart';

@injectable
class LeaveBalanceBloc
    extends Bloc<LeaveBalanceEvent, BlocState<dynamic, LeaveBalanceEvent>> {
  LeaveBalanceBloc(this.service) : super(const BlocState.initial()) {
    on<LeaveBalanceEvent>((event, emit) async {
      await event.map(
        findByFilter: (event) async {
          try {
            emit(const BlocState.loading());
            final data = await service.findByFilter(event.params);
            emit(
              BlocState<List<LeaveBalanceRes>, LeaveBalanceEvent>.success(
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

  final LeaveBalanceService service;
}
