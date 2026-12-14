import 'dart:typed_data';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/leave/bloc/leave_bloc.dart';
import 'package:hr_mobile/src/modules/leave/bloc/leave_event.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_attachment_dto.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_request_create_req.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_request_filter_req.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_request_res.dart';
import 'package:mockito/mockito.dart';

import '../../../../mock_response/mocks.mocks.dart';

typedef _State = BlocState<dynamic, LeaveEvent>;

void main() {
  late MockLeaveService service;
  final filter = LeaveRequestFilterReq.fake();
  final req = LeaveRequestCreateReq.fake();
  final request = LeaveRequestRes.fake();
  final page = PaginationResult.fake<LeaveRequestRes>(
    fakeContentGenerator: LeaveRequestRes.fake,
  );
  const appError = AppError('some_exception');
  final bytes = Uint8List.fromList([1, 2, 3]);

  setUp(() => service = MockLeaveService());

  group('LeaveBloc', () {
    blocTest<LeaveBloc, _State>(
      'given [nothing], when [bloc] is called, then emits [nothing]',
      build: () => LeaveBloc(service),
      expect: () => [],
    );

    blocTest<LeaveBloc, _State>(
      'given [filter], when success [findByFilter], then emits [success state]',
      build: () => LeaveBloc(service),
      act: (bloc) {
        when(service.findByFilter(any)).thenAnswer((_) async => page);
        bloc.add(LeaveEvent.findByFilter(params: filter));
      },
      expect: () => [
        const _State.loading(),
        BlocState<PaginationResult<LeaveRequestRes>, LeaveEvent>.success(
          data: page,
          event: LeaveEvent.findByFilter(params: filter),
        ),
      ],
    );

    blocTest<LeaveBloc, _State>(
      'given [filter], when failed [findByFilter], then emits [error state]',
      build: () => LeaveBloc(service),
      act: (bloc) {
        when(service.findByFilter(any)).thenThrow(appError);
        bloc.add(LeaveEvent.findByFilter(params: filter));
      },
      expect: () => [const _State.loading(), const _State.error(appError)],
    );

    blocTest<LeaveBloc, _State>(
      'given [id], when success [findByID], then emits [success state]',
      build: () => LeaveBloc(service),
      act: (bloc) {
        when(service.findByID(any)).thenAnswer((_) async => request);
        bloc.add(const LeaveEvent.findByID(id: 'l1'));
      },
      expect: () => [
        const _State.loading(),
        BlocState<LeaveRequestRes, LeaveEvent>.success(
          data: request,
          event: const LeaveEvent.findByID(id: 'l1'),
        ),
      ],
    );

    blocTest<LeaveBloc, _State>(
      'given [id], when failed [findByID], then emits [error state]',
      build: () => LeaveBloc(service),
      act: (bloc) {
        when(service.findByID(any)).thenThrow(appError);
        bloc.add(const LeaveEvent.findByID(id: 'l1'));
      },
      expect: () => [const _State.loading(), const _State.error(appError)],
    );

    blocTest<LeaveBloc, _State>(
      'given [req], when success [create], then emits [success state with request]',
      build: () => LeaveBloc(service),
      act: (bloc) {
        when(service.create(any)).thenAnswer((_) async => request);
        bloc.add(LeaveEvent.create(data: req));
      },
      expect: () => [
        const _State.loading(),
        BlocState<LeaveRequestRes, LeaveEvent>.success(
          data: request,
          event: LeaveEvent.create(data: req),
        ),
      ],
    );

    blocTest<LeaveBloc, _State>(
      'given [req], when failed [create], then emits [error state]',
      build: () => LeaveBloc(service),
      act: (bloc) {
        when(service.create(any)).thenThrow(appError);
        bloc.add(LeaveEvent.create(data: req));
      },
      expect: () => [const _State.loading(), const _State.error(appError)],
    );

    blocTest<LeaveBloc, _State>(
      'given [id], when success [cancel], then emits [success state]',
      build: () => LeaveBloc(service),
      act: (bloc) {
        when(service.cancel(any)).thenAnswer((_) async {});
        bloc.add(const LeaveEvent.cancel(id: 'l1'));
      },
      expect: () => [
        const _State.loading(),
        const BlocState<void, LeaveEvent>.success(
          event: LeaveEvent.cancel(id: 'l1'),
        ),
      ],
    );

    blocTest<LeaveBloc, _State>(
      'given [id], when failed [cancel], then emits [error state]',
      build: () => LeaveBloc(service),
      act: (bloc) {
        when(service.cancel(any)).thenThrow(appError);
        bloc.add(const LeaveEvent.cancel(id: 'l1'));
      },
      expect: () => [const _State.loading(), const _State.error(appError)],
    );

    blocTest<LeaveBloc, _State>(
      'given [id], when success [downloadAttachment], then emits [success state with file]',
      build: () => LeaveBloc(service),
      act: (bloc) {
        when(service.downloadAttachment(any)).thenAnswer((_) async => bytes);
        bloc.add(const LeaveEvent.downloadAttachment(id: 'l1', name: 'a.pdf'));
      },
      verify: (_) => verify(service.downloadAttachment('l1')).called(1),
      expect: () => [
        const _State.loading(),
        isA<BlocState<dynamic, LeaveEvent>>().having(
          (s) => s.whenOrNull(success: (data, _) => data),
          'data',
          isA<LeaveAttachmentDto>()
              .having((a) => a.name, 'name', 'a.pdf')
              .having((a) => a.bytes, 'bytes', bytes),
        ),
      ],
    );

    blocTest<LeaveBloc, _State>(
      'given [id], when failed [downloadAttachment], then emits [error state]',
      build: () => LeaveBloc(service),
      act: (bloc) {
        when(service.downloadAttachment(any)).thenThrow(appError);
        bloc.add(const LeaveEvent.downloadAttachment(id: 'l1', name: 'a.pdf'));
      },
      expect: () => [const _State.loading(), const _State.error(appError)],
    );
  });
}
