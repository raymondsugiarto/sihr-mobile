import 'package:bloc/bloc.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/modules/overtime_summary/bloc/overtime_summary_event.dart';
import 'package:hr_mobile/src/modules/overtime_summary/model/overtime_summary_res.dart';
import 'package:hr_mobile/src/modules/overtime_summary/service/overtime_summary_service.dart';
import 'package:injectable/injectable.dart';

@injectable
class OvertimeSummaryBloc
    extends
        Bloc<OvertimeSummaryEvent, BlocState<dynamic, OvertimeSummaryEvent>> {
  OvertimeSummaryBloc(this.service) : super(const BlocState.initial()) {
    on<OvertimeSummaryEvent>((event, emit) async {
      await event.map(
        findByFilter: (event) async {
          try {
            emit(const BlocState.loading());
            final data = await service.findByFilter(event.params);
            emit(
              BlocState<OvertimeSummaryRes, OvertimeSummaryEvent>.success(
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

  final OvertimeSummaryService service;
}
