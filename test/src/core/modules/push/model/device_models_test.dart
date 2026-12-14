import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/modules/push/enum/device_platform.dart';
import 'package:hr_mobile/src/core/modules/push/model/device_create_req.dart';
import 'package:hr_mobile/src/core/modules/push/model/device_res.dart';
import 'package:hr_mobile/src/core/modules/push/model/device_unregister_req.dart';

void main() {
  group('DeviceCreateReq', () {
    test('given [no appVersion], when [toJson], then omits it', () {
      final json = DeviceCreateReq.fake().toJson();

      expect(json, {
        'token': 'fake-device-token-0123456789',
        'platform': 'ios',
      });
      expect(DeviceCreateReq.fromJson(json).appVersion, isNull);
    });

    test('given [appVersion], when [toJson], then sends it', () {
      final req = DeviceCreateReq(
        token: 't' * 20,
        platform: 'android',
        appVersion: '1.0.0',
      );

      expect(req.toJson()['appVersion'], '1.0.0');
    });
  });

  group('DeviceUnregisterReq', () {
    test('given [token], when [round trip], then keeps it', () {
      final req = DeviceUnregisterReq.fromJson(
        DeviceUnregisterReq.fake().toJson(),
      );

      expect(req.token, 'fake-device-token-0123456789');
    });
  });

  group('DeviceRes', () {
    test('given [JSON], when [fromJson], then maps the fields', () {
      final res = DeviceRes.fromJson(DeviceRes.fake().toJson());

      expect(res.devicePlatform, DevicePlatform.android);
      expect(res.lastSeenAt, DateTime.utc(2026, 12, 1));
    });
  });
}
