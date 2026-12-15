import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/core/error/app_error_type.dart';
import 'package:hr_mobile/src/entity/api_response.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/payslip/model/payslip_detail_res.dart';
import 'package:hr_mobile/src/modules/payslip/model/payslip_download_dto.dart';
import 'package:hr_mobile/src/modules/payslip/model/payslip_filter_req.dart';
import 'package:hr_mobile/src/modules/payslip/model/payslip_res.dart';
import 'package:hr_mobile/src/modules/payslip/service/payslip_service.dart';
import 'package:mockito/mockito.dart';

import '../../../../mock_response/mocks.mocks.dart';

void main() {
  late MockPayslipRepository repository;
  late MockDocumentSharer sharer;
  late PayslipService service;
  final filter = PayslipFilterReq.fake();
  final pdf = Uint8List.fromList([1, 2, 3]);

  setUp(() {
    repository = MockPayslipRepository();
    sharer = MockDocumentSharer();
    service = PayslipService(repository, sharer);
  });

  group('PayslipService', () {
    group('fileNameFor', () {
      test('given [period], when [fileNameFor], then names the PDF', () {
        expect(PayslipService.fileNameFor('2026-11'), 'payslip-2026-11.pdf');
      });

      test('given [malformed period], when [fileNameFor], then generic', () {
        expect(PayslipService.fileNameFor('../../x'), 'payslip.pdf');
        expect(PayslipService.fileNameFor(''), 'payslip.pdf');
      });
    });

    group('findByFilter', () {
      test(
        'given [filter], when success [findByFilter], then unwraps data',
        () async {
          final page = PaginationResult.fake<PayslipRes>(
            fakeContentGenerator: PayslipRes.fake,
          );
          when(repository.findByFilter(filter)).thenAnswer(
            (_) async => ApiResponse.fake(fakeContentGenerator: () => page),
          );

          expect(await service.findByFilter(filter), page);
        },
      );

      test(
        'given [filter], when failed [findByFilter], then throws AppError',
        () async {
          when(repository.findByFilter(filter)).thenThrow(Exception('500'));

          expect(() => service.findByFilter(filter), throwsA(isA<AppError>()));
        },
      );
    });

    group('findByID', () {
      test('given [id], when success [findByID], then unwraps data', () async {
        final detail = PayslipDetailRes.fake();
        when(repository.findByID('p1')).thenAnswer(
          (_) async => ApiResponse.fake(fakeContentGenerator: () => detail),
        );

        expect(await service.findByID('p1'), detail);
      });

      test(
        'given [id], when failed [findByID], then throws AppError',
        () async {
          when(repository.findByID('p1')).thenThrow(Exception('404'));

          expect(() => service.findByID('p1'), throwsA(isA<AppError>()));
        },
      );
    });

    group('download', () {
      test(
        'given [id], when success [download], then shares the PDF named by the period',
        () async {
          when(repository.download('p1')).thenAnswer((_) async => pdf);
          when(
            sharer.share(
              bytes: anyNamed('bytes'),
              fileName: anyNamed('fileName'),
              mimeType: anyNamed('mimeType'),
              origin: anyNamed('origin'),
            ),
          ).thenAnswer((_) async {});

          await service.download('p1', PayslipDownloadDto.fake());

          verify(
            sharer.share(
              bytes: pdf,
              fileName: 'payslip-2026-11.pdf',
              mimeType: 'application/pdf',
            ),
          ).called(1);
        },
      );

      test(
        'given [id], when the fetch fails [download], then throws AppError and shares nothing',
        () async {
          when(repository.download('p1')).thenThrow(Exception('404'));

          await expectLater(
            service.download('p1', PayslipDownloadDto.fake()),
            throwsA(isA<AppError>()),
          );
          verifyZeroInteractions(sharer);
        },
      );

      test(
        'given [empty PDF], when [download], then throws AppError and shares nothing',
        () async {
          when(repository.download('p1')).thenAnswer((_) async => Uint8List(0));

          await expectLater(
            service.download('p1', PayslipDownloadDto.fake()),
            throwsA(
              isA<AppError>().having(
                (e) => e.type,
                'type',
                AppErrorType.unknown,
              ),
            ),
          );
          verifyZeroInteractions(sharer);
        },
      );

      test(
        'given [id], when the share fails [download], then throws AppError',
        () async {
          when(repository.download('p1')).thenAnswer((_) async => pdf);
          when(
            sharer.share(
              bytes: anyNamed('bytes'),
              fileName: anyNamed('fileName'),
              mimeType: anyNamed('mimeType'),
              origin: anyNamed('origin'),
            ),
          ).thenThrow(Exception('no share target'));

          expect(
            () => service.download('p1', PayslipDownloadDto.fake()),
            throwsA(isA<AppError>()),
          );
        },
      );
    });
  });
}
