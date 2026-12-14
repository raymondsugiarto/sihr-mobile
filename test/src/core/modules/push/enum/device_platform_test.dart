import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/modules/push/enum/device_platform.dart';

void main() {
  group('DevicePlatform', () {
    test('given [android and ios], when [fromValue], then maps them', () {
      expect(DevicePlatform.fromValue('android'), DevicePlatform.android);
      expect(DevicePlatform.fromValue('ios'), DevicePlatform.ios);
    });

    test('given [unknown or null], when [fromValue], then returns null', () {
      expect(DevicePlatform.fromValue('web'), isNull);
      expect(DevicePlatform.fromValue(null), isNull);
    });
  });
}
