import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/modules/profile/bloc/profile_bloc.dart';
import 'package:hr_mobile/src/modules/profile/bloc/profile_event.dart';
import 'package:hr_mobile/src/modules/profile/model/password_change_req.dart';
import 'package:hr_mobile/src/modules/profile/model/profile_res.dart';
import 'package:hr_mobile/src/modules/profile/model/profile_update_req.dart';
import 'package:mockito/mockito.dart';

import '../../../../mock_response/mocks.mocks.dart';

typedef _State = BlocState<dynamic, ProfileEvent>;

void main() {
  late MockProfileService service;
  final profile = ProfileRes.fake();
  final updateReq = ProfileUpdateReq.fake();
  final passwordReq = PasswordChangeReq.fake();
  const appError = AppError('some_exception');

  setUp(() => service = MockProfileService());

  group('ProfileBloc', () {
    blocTest<ProfileBloc, _State>(
      'given [nothing], when [bloc] is called, then emits [nothing]',
      build: () => ProfileBloc(service),
      expect: () => [],
    );

    blocTest<ProfileBloc, _State>(
      'given [token], when success [findByID], then emits [success state]',
      build: () => ProfileBloc(service),
      act: (bloc) {
        when(service.findByID()).thenAnswer((_) async => profile);
        bloc.add(const ProfileEvent.findByID());
      },
      expect: () => [
        const _State.loading(),
        BlocState<ProfileRes, ProfileEvent>.success(
          data: profile,
          event: const ProfileEvent.findByID(),
        ),
      ],
    );

    blocTest<ProfileBloc, _State>(
      'given [token], when failed [findByID], then emits [error state]',
      build: () => ProfileBloc(service),
      act: (bloc) {
        when(service.findByID()).thenThrow(appError);
        bloc.add(const ProfileEvent.findByID());
      },
      expect: () => [const _State.loading(), const _State.error(appError)],
    );

    blocTest<ProfileBloc, _State>(
      'given [ProfileUpdateReq], when success [update], then emits [success state]',
      build: () => ProfileBloc(service),
      act: (bloc) {
        when(service.update(any)).thenAnswer((_) async => profile);
        bloc.add(ProfileEvent.update(data: updateReq));
      },
      expect: () => [
        const _State.loading(),
        BlocState<ProfileRes, ProfileEvent>.success(
          data: profile,
          event: ProfileEvent.update(data: updateReq),
        ),
      ],
    );

    blocTest<ProfileBloc, _State>(
      'given [ProfileUpdateReq], when failed [update], then emits [error state]',
      build: () => ProfileBloc(service),
      act: (bloc) {
        when(service.update(any)).thenThrow(appError);
        bloc.add(ProfileEvent.update(data: updateReq));
      },
      expect: () => [const _State.loading(), const _State.error(appError)],
    );

    blocTest<ProfileBloc, _State>(
      'given [PasswordChangeReq], when success [changePassword], then emits [success state]',
      build: () => ProfileBloc(service),
      act: (bloc) {
        when(service.changePassword(any)).thenAnswer((_) async {});
        bloc.add(ProfileEvent.changePassword(data: passwordReq));
      },
      expect: () => [
        const _State.loading(),
        BlocState<void, ProfileEvent>.success(
          event: ProfileEvent.changePassword(data: passwordReq),
        ),
      ],
    );

    blocTest<ProfileBloc, _State>(
      'given [PasswordChangeReq], when failed [changePassword], then emits [error state]',
      build: () => ProfileBloc(service),
      act: (bloc) {
        when(service.changePassword(any)).thenThrow(appError);
        bloc.add(ProfileEvent.changePassword(data: passwordReq));
      },
      expect: () => [const _State.loading(), const _State.error(appError)],
    );
  });
}
