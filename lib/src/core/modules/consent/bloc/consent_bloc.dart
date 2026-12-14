import 'package:bloc/bloc.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/modules/consent/bloc/consent_event.dart';
import 'package:hr_mobile/src/core/modules/consent/model/consent_res.dart';
import 'package:hr_mobile/src/core/modules/consent/service/consent_service.dart';
import 'package:injectable/injectable.dart';

@injectable
class ConsentBloc extends Bloc<ConsentEvent, BlocState<dynamic, ConsentEvent>> {
  ConsentBloc(this.service) : super(const BlocState.initial()) {
    on<ConsentEvent>((event, emit) async {
      await event.map(
        check: (event) async {
          try {
            emit(const BlocState.loading());
            final data = await service.check();
            emit(
              BlocState<bool, ConsentEvent>.success(data: data, event: event),
            );
          } catch (error) {
            emit.handleError(error, (appError) => BlocState.error(appError));
          }
        },
        accept: (event) async {
          try {
            emit(const BlocState.loading());
            final data = await service.accept();
            emit(
              BlocState<ConsentRes, ConsentEvent>.success(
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

  final ConsentService service;
}
