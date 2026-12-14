import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/modules/overtime/enum/overtime_source.dart';

void main() {
  group('OvertimeSource', () {
    test(
      'given [api value], when [fromValue], then maps it or returns null',
      () {
        expect(OvertimeSource.fromValue('request'), OvertimeSource.request);
        expect(OvertimeSource.fromValue('claim'), OvertimeSource.claim);
        expect(OvertimeSource.fromValue('other'), isNull);
        expect(OvertimeSource.fromValue(null), isNull);
      },
    );
  });
}
