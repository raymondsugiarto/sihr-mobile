import 'package:bloc/bloc.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/modules/session/bloc/session_event.dart';
import 'package:hr_mobile/src/core/modules/session/model/session_res.dart';
import 'package:hr_mobile/src/core/modules/session/service/session_service.dart';
import 'package:injectable/injectable.dart';

@injectable
class SessionBloc extends Bloc<SessionEvent, BlocState<dynamic, SessionEvent>> {
  SessionBloc(this.service) : super(const BlocState.initial()) {
    on<SessionEvent>((event, emit) async {
      await event.map(
        create: (event) async {
          try {
            emit(const BlocState.loading());
            final data = await service.create(event.data);
            emit(
              BlocState<SessionRes, SessionEvent>.success(
                data: data,
                event: event,
              ),
            );
          } catch (error) {
            emit.handleError(error, (appError) => BlocState.error(appError));
          }
        },
        delete: (event) async {
          try {
            emit(const BlocState.loading());
            await service.delete();
            emit(BlocState<void, SessionEvent>.success(event: event));
          } catch (error) {
            emit.handleError(error, (appError) => BlocState.error(appError));
          }
        },
        findCompanyCode: (event) async {
          try {
            final data = service.findCompanyCode();
            emit(
              BlocState<String?, SessionEvent>.success(
                data: data,
                event: event,
              ),
            );
          } catch (error) {
            emit.handleError(error, (appError) => BlocState.error(appError));
          }
        },
        forgotPassword: (event) async {
          try {
            emit(const BlocState.loading());
            await service.forgotPassword(event.data);
            emit(BlocState<void, SessionEvent>.success(event: event));
          } catch (error) {
            emit.handleError(error, (appError) => BlocState.error(appError));
          }
        },
      );
    });
  }

  final SessionService service;
}
