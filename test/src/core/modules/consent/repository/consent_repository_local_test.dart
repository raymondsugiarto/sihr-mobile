import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/modules/consent/repository/consent_repository_local.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late ConsentRepositoryLocal repository;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    repository = ConsentRepositoryLocal(await SharedPreferences.getInstance());
  });

  group('ConsentRepositoryLocal', () {
    test('given [nothing stored], when [findLocation], then returns null', () {
      expect(repository.findLocation('u1'), isNull);
    });

    test(
      'given [version stored for u1], when [findLocation], then is per user',
      () async {
        await repository.updateLocation('u1', '2026-12');

        expect(repository.findLocation('u1'), '2026-12');
        expect(repository.findLocation('u2'), isNull);
      },
    );
  });
}
