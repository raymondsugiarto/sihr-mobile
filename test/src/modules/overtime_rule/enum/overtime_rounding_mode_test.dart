import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/modules/overtime_rule/enum/overtime_rounding_mode.dart';

void main() {
  group('OvertimeRoundingMode', () {
    test(
      'given [api value], when [fromValue], then maps it or returns null',
      () {
        expect(
          OvertimeRoundingMode.fromValue('down'),
          OvertimeRoundingMode.down,
        );
        expect(
          OvertimeRoundingMode.fromValue('nearest'),
          OvertimeRoundingMode.nearest,
        );
        expect(OvertimeRoundingMode.fromValue('up'), isNull);
      },
    );
  });
}
