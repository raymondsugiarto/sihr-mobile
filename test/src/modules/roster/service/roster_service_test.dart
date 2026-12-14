import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/entity/api_response.dart';
import 'package:hr_mobile/src/modules/roster/model/roster_filter_req.dart';
import 'package:hr_mobile/src/modules/roster/model/roster_res.dart';
import 'package:hr_mobile/src/modules/roster/service/roster_service.dart';
import 'package:mockito/mockito.dart';

import '../../../../mock_response/mocks.mocks.dart';

void main() {
  late MockRosterRepository repository;
  late RosterService service;
  final filter = RosterFilterReq.fake();

  setUp(() {
    repository = MockRosterRepository();
    service = RosterService(repository);
  });

  group('RosterService', () {
    test(
      'given [filter], when success [findByFilter], then unwraps data',
      () async {
        final roster = RosterRes.fake();
        when(repository.findByFilter(filter)).thenAnswer(
          (_) async => ApiResponse.fake(fakeContentGenerator: () => roster),
        );

        expect(await service.findByFilter(filter), roster);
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
}
