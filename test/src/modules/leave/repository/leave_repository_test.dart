import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/entity/api_error_response.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_attachment_dto.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_request_create_req.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_request_filter_req.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_request_res.dart';
import 'package:hr_mobile/src/modules/leave/repository/leave_repository.dart';
import 'package:mockito/mockito.dart';

import '../../../../mock_response/mock_raw_response.dart';
import '../../../../mock_response/mocks.mocks.dart';

void main() {
  late MockDio dio;
  late LeaveRepository repository;
  final request = LeaveRequestRes.fake();

  setUp(() {
    dio = MockDio();
    repository = LeaveRepository(dio);
  });

  group('LeaveRepository', () {
    group('findByFilter', () {
      final filter = LeaveRequestFilterReq.fake();
      final page = PaginationResult.fake<LeaveRequestRes>(
        fakeContentGenerator: LeaveRequestRes.fake,
      );

      test(
        'given [LeaveRequestFilterReq], when success [findByFilter], then returns requests',
        () async {
          when(
            dio.get('/me/leave-requests', queryParameters: filter.toJson()),
          ).thenAnswer(
            (_) async =>
                mockRawResponse(data: envelope(page.toJson((r) => r.toJson()))),
          );

          final result = await repository.findByFilter(filter);

          expect(result.data.items.first.id, page.items.first.id);
          expect(result.data.items.first.breakdown, hasLength(2));
          expect(filter.toJson(), {
            'page': 1,
            'pageSize': 100,
            'status': 'pending',
            'startDate': '2026-11-01',
            'endDate': '2026-11-30',
          });
        },
      );

      test(
        'given [LeaveRequestFilterReq], when failed [findByFilter], then throws ApiErrorResponse',
        () async {
          when(
            dio.get(any, queryParameters: anyNamed('queryParameters')),
          ).thenThrow(mockDioError());

          expect(
            () => repository.findByFilter(filter),
            throwsA(isA<ApiErrorResponse>()),
          );
        },
      );
    });

    group('findByID', () {
      test(
        'given [id], when success [findByID], then returns the request',
        () async {
          when(dio.get('/leave-requests/l1')).thenAnswer(
            (_) async => mockRawResponse(data: envelope(request.toJson())),
          );

          final result = await repository.findByID('l1');

          expect(result.data.id, request.id);
          expect(result.data.approvalStatus?.value, 'pending');
        },
      );

      test(
        'given [id], when failed [findByID], then throws ApiErrorResponse',
        () async {
          when(
            dio.get('/leave-requests/l1'),
          ).thenThrow(mockDioError(statusCode: 404));

          expect(
            () => repository.findByID('l1'),
            throwsA(isA<ApiErrorResponse>()),
          );
        },
      );
    });

    group('create', () {
      test(
        'given [LeaveRequestCreateReq without file], when success [create], then posts JSON',
        () async {
          final req = LeaveRequestCreateReq.fake();
          when(dio.post('/leave-requests', data: req.toJson())).thenAnswer(
            (_) async => mockRawResponse(
              statusCode: 201,
              data: envelope(request.toJson()),
            ),
          );

          final result = await repository.create(req);

          expect(result.data.days, 2);
          verify(dio.post('/leave-requests', data: req.toJson())).called(1);
          expect(req.toJson().containsKey('attachment'), isFalse);
        },
      );

      test(
        'given [LeaveRequestCreateReq with file], when success [create], then posts multipart with the file',
        () async {
          final req = LeaveRequestCreateReq.fake()
            ..attachment = LeaveAttachmentDto.fake();
          when(dio.post('/leave-requests', data: anyNamed('data'))).thenAnswer(
            (_) async => mockRawResponse(
              statusCode: 201,
              data: envelope(request.toJson()),
            ),
          );

          await repository.create(req);

          final body =
              verify(
                    dio.post('/leave-requests', data: captureAnyNamed('data')),
                  ).captured.single
                  as FormData;
          expect(body.files.single.key, 'file');
          expect(body.files.single.value.filename, 'certificate.pdf');
          expect(
            body.files.single.value.contentType.toString(),
            'application/pdf',
          );
          expect(
            body.fields.map((e) => e.key),
            containsAll(['leaveTypeId', 'startDate', 'endDate', 'reason']),
          );
        },
      );

      test(
        'given [LeaveRequestCreateReq], when failed [create], then throws ApiErrorResponse',
        () async {
          when(
            dio.post(any, data: anyNamed('data')),
          ).thenThrow(mockDioError(statusCode: 422));

          expect(
            () => repository.create(LeaveRequestCreateReq.fake()),
            throwsA(isA<ApiErrorResponse>()),
          );
        },
      );
    });

    group('cancel', () {
      test(
        'given [id], when success [cancel], then posts to the cancel action',
        () async {
          when(
            dio.post('/leave-requests/l1/cancel'),
          ).thenAnswer((_) async => mockRawResponse());

          await repository.cancel('l1');

          verify(dio.post('/leave-requests/l1/cancel')).called(1);
        },
      );

      test(
        'given [id], when failed [cancel], then throws ApiErrorResponse',
        () async {
          when(
            dio.post('/leave-requests/l1/cancel'),
          ).thenThrow(mockDioError(statusCode: 409));

          expect(
            () => repository.cancel('l1'),
            throwsA(isA<ApiErrorResponse>()),
          );
        },
      );
    });

    group('downloadAttachment', () {
      test(
        'given [id], when success [downloadAttachment], then returns bytes',
        () async {
          when(
            dio.get<List<int>>(any, options: anyNamed('options')),
          ).thenAnswer(
            (_) async => Response<List<int>>(
              requestOptions: RequestOptions(path: '/'),
              statusCode: 200,
              data: [1, 2, 3],
            ),
          );

          final bytes = await repository.downloadAttachment('l1');

          expect(bytes, Uint8List.fromList([1, 2, 3]));
          final options =
              verify(
                    dio.get<List<int>>(
                      '/leave-requests/l1/attachment',
                      options: captureAnyNamed('options'),
                    ),
                  ).captured.single
                  as Options;
          expect(options.responseType, ResponseType.bytes);
        },
      );

      test(
        'given [empty body], when [downloadAttachment], then returns no bytes',
        () async {
          when(
            dio.get<List<int>>(any, options: anyNamed('options')),
          ).thenAnswer(
            (_) async => Response<List<int>>(
              requestOptions: RequestOptions(path: '/'),
              statusCode: 200,
            ),
          );

          expect(await repository.downloadAttachment('l1'), isEmpty);
        },
      );

      test(
        'given [id], when failed [downloadAttachment], then throws ApiErrorResponse',
        () async {
          when(
            dio.get<List<int>>(any, options: anyNamed('options')),
          ).thenThrow(mockDioError(statusCode: 404));

          expect(
            () => repository.downloadAttachment('l1'),
            throwsA(isA<ApiErrorResponse>()),
          );
        },
      );
    });
  });
}
