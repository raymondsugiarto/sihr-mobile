import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/modules/consent/enum/consent_kind.dart';

void main() {
  group('ConsentKind', () {
    test('given [location], when [fromValue], then maps it', () {
      expect(ConsentKind.fromValue('location'), ConsentKind.location);
    });

    test('given [unknown or null], when [fromValue], then returns null', () {
      expect(ConsentKind.fromValue('marketing'), isNull);
      expect(ConsentKind.fromValue(null), isNull);
    });
  });
}
