import 'package:bloc/bloc.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/modules/roster/bloc/roster_event.dart';
import 'package:hr_mobile/src/modules/roster/model/roster_res.dart';
import 'package:hr_mobile/src/modules/roster/service/roster_service.dart';
import 'package:injectable/injectable.dart';

@injectable
class RosterBloc extends Bloc<RosterEvent, BlocState<dynamic, RosterEvent>> {
  RosterBloc(this.service) : super(const BlocState.initial()) {
    on<RosterEvent>((event, emit) async {
      await event.map(
        findByFilter: (event) async {
          try {
            emit(const BlocState.loading());
            final data = await service.findByFilter(event.params);
            emit(
              BlocState<RosterRes, RosterEvent>.success(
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

  final RosterService service;
}
