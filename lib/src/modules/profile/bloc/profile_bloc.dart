import 'package:bloc/bloc.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/modules/profile/bloc/profile_event.dart';
import 'package:hr_mobile/src/modules/profile/model/profile_res.dart';
import 'package:hr_mobile/src/modules/profile/service/profile_service.dart';
import 'package:injectable/injectable.dart';

@injectable
class ProfileBloc extends Bloc<ProfileEvent, BlocState<dynamic, ProfileEvent>> {
  ProfileBloc(this.service) : super(const BlocState.initial()) {
    on<ProfileEvent>((event, emit) async {
      await event.map(
        findByID: (event) async {
          try {
            emit(const BlocState.loading());
            final data = await service.findByID();
            emit(
              BlocState<ProfileRes, ProfileEvent>.success(
                data: data,
                event: event,
              ),
            );
          } catch (error) {
            emit.handleError(error, (appError) => BlocState.error(appError));
          }
        },
        update: (event) async {
          try {
            emit(const BlocState.loading());
            final data = await service.update(event.data);
            emit(
              BlocState<ProfileRes, ProfileEvent>.success(
                data: data,
                event: event,
              ),
            );
          } catch (error) {
            emit.handleError(error, (appError) => BlocState.error(appError));
          }
        },
        changePassword: (event) async {
          try {
            emit(const BlocState.loading());
            await service.changePassword(event.data);
            emit(BlocState<void, ProfileEvent>.success(event: event));
          } catch (error) {
            emit.handleError(error, (appError) => BlocState.error(appError));
          }
        },
      );
    });
  }

  final ProfileService service;
}
