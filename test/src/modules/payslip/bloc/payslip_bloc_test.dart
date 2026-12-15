import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/payslip/bloc/payslip_bloc.dart';
import 'package:hr_mobile/src/modules/payslip/bloc/payslip_event.dart';
import 'package:hr_mobile/src/modules/payslip/model/payslip_detail_res.dart';
import 'package:hr_mobile/src/modules/payslip/model/payslip_download_dto.dart';
import 'package:hr_mobile/src/modules/payslip/model/payslip_filter_req.dart';
import 'package:hr_mobile/src/modules/payslip/model/payslip_res.dart';
import 'package:mockito/mockito.dart';

import '../../../../mock_response/mocks.mocks.dart';

typedef _State = BlocState<dynamic, PayslipEvent>;

void main() {
  late MockPayslipService service;
  final filter = PayslipFilterReq.fake();
  final detail = PayslipDetailRes.fake();
  final page = PaginationResult.fake<PayslipRes>(
    fakeContentGenerator: PayslipRes.fake,
  );
  final download = PayslipEvent.download(
    id: 'p1',
    data: PayslipDownloadDto.fake(),
  );
  const appError = AppError('some_exception');

  setUp(() => service = MockPayslipService());

  group('PayslipBloc', () {
    blocTest<PayslipBloc, _State>(
      'given [nothing], when [bloc] is called, then emits [nothing]',
      build: () => PayslipBloc(service),
      expect: () => [],
    );

    blocTest<PayslipBloc, _State>(
      'given [filter], when success [findByFilter], then emits [success state]',
      build: () => PayslipBloc(service),
      act: (bloc) {
        when(service.findByFilter(any)).thenAnswer((_) async => page);
        bloc.add(PayslipEvent.findByFilter(params: filter));
      },
      expect: () => [
        const _State.loading(),
        BlocState<PaginationResult<PayslipRes>, PayslipEvent>.success(
          data: page,
          event: PayslipEvent.findByFilter(params: filter),
        ),
      ],
    );

    blocTest<PayslipBloc, _State>(
      'given [filter], when failed [findByFilter], then emits [error state]',
      build: () => PayslipBloc(service),
      act: (bloc) {
        when(service.findByFilter(any)).thenThrow(appError);
        bloc.add(PayslipEvent.findByFilter(params: filter));
      },
      expect: () => [const _State.loading(), const _State.error(appError)],
    );

    blocTest<PayslipBloc, _State>(
      'given [id], when success [findByID], then emits [success state]',
      build: () => PayslipBloc(service),
      act: (bloc) {
        when(service.findByID('p1')).thenAnswer((_) async => detail);
        bloc.add(const PayslipEvent.findByID(id: 'p1'));
      },
      expect: () => [
        const _State.loading(),
        BlocState<PayslipDetailRes, PayslipEvent>.success(
          data: detail,
          event: const PayslipEvent.findByID(id: 'p1'),
        ),
      ],
    );

    blocTest<PayslipBloc, _State>(
      'given [id], when failed [findByID], then emits [error state]',
      build: () => PayslipBloc(service),
      act: (bloc) {
        when(service.findByID('p1')).thenThrow(appError);
        bloc.add(const PayslipEvent.findByID(id: 'p1'));
      },
      expect: () => [const _State.loading(), const _State.error(appError)],
    );

    blocTest<PayslipBloc, _State>(
      'given [id], when success [download], then emits [loading, success]',
      build: () => PayslipBloc(service),
      act: (bloc) {
        when(service.download(any, any)).thenAnswer((_) async {});
        bloc.add(download);
      },
      expect: () => [
        const _State.loading(),
        BlocState<void, PayslipEvent>.success(event: download),
      ],
      verify: (_) => verify(service.download('p1', any)).called(1),
    );

    blocTest<PayslipBloc, _State>(
      'given [id], when failed [download], then emits [error state]',
      build: () => PayslipBloc(service),
      act: (bloc) {
        when(service.download(any, any)).thenThrow(appError);
        bloc.add(download);
      },
      expect: () => [const _State.loading(), const _State.error(appError)],
    );

    blocTest<PayslipBloc, _State>(
      'given [a raw error], when failed [findByID], then wraps it as AppError',
      build: () => PayslipBloc(service),
      act: (bloc) {
        when(service.findByID('p1')).thenThrow(Exception('boom'));
        bloc.add(const PayslipEvent.findByID(id: 'p1'));
      },
      expect: () => [
        const _State.loading(),
        isA<BlocState<dynamic, PayslipEvent>>().having(
          (s) => s.maybeWhen(error: (e) => e, orElse: () => null),
          'error',
          isA<AppError>(),
        ),
      ],
    );
  });
}
