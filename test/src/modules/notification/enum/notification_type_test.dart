import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/modules/notification/enum/notification_type.dart';

void main() {
  group('NotificationType', () {
    group('fromValue', () {
      test('given [every API value], when [fromValue], then maps back', () {
        for (final type in NotificationType.values) {
          expect(NotificationType.fromValue(type.value), type);
        }
        expect(NotificationType.values, hasLength(14));
      });

      test('given [unknown or null], when [fromValue], then returns null', () {
        expect(NotificationType.fromValue('other.kind'), isNull);
        expect(NotificationType.fromValue(null), isNull);
      });
    });
  });
}
