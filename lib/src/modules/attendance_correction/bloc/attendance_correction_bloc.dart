import 'package:bloc/bloc.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/attendance_correction/bloc/attendance_correction_event.dart';
import 'package:hr_mobile/src/modules/attendance_correction/model/attendance_correction_res.dart';
import 'package:hr_mobile/src/modules/attendance_correction/service/attendance_correction_service.dart';
import 'package:injectable/injectable.dart';

@injectable
class AttendanceCorrectionBloc
    extends
        Bloc<
          AttendanceCorrectionEvent,
          BlocState<dynamic, AttendanceCorrectionEvent>
        > {
  AttendanceCorrectionBloc(this.service) : super(const BlocState.initial()) {
    on<AttendanceCorrectionEvent>((event, emit) async {
      await event.map(
        findByFilter: (event) async {
          try {
            emit(const BlocState.loading());
            final data = await service.findByFilter(event.params);
            emit(
              BlocState<
                PaginationResult<AttendanceCorrectionRes>,
                AttendanceCorrectionEvent
              >.success(data: data, event: event),
            );
          } catch (error) {
            emit.handleError(error, (appError) => BlocState.error(appError));
          }
        },
        create: (event) async {
          try {
            emit(const BlocState.loading());
            await service.create(event.data);
            emit(
              BlocState<void, AttendanceCorrectionEvent>.success(event: event),
            );
          } catch (error) {
            emit.handleError(error, (appError) => BlocState.error(appError));
          }
        },
        cancel: (event) async {
          try {
            emit(const BlocState.loading());
            await service.cancel(event.id);
            emit(
              BlocState<void, AttendanceCorrectionEvent>.success(event: event),
            );
          } catch (error) {
            emit.handleError(error, (appError) => BlocState.error(appError));
          }
        },
      );
    });
  }

  final AttendanceCorrectionService service;
}
