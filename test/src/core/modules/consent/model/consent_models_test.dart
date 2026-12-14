import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/modules/consent/enum/consent_kind.dart';
import 'package:hr_mobile/src/core/modules/consent/model/consent_create_req.dart';
import 'package:hr_mobile/src/core/modules/consent/model/consent_filter_req.dart';
import 'package:hr_mobile/src/core/modules/consent/model/consent_policy.dart';
import 'package:hr_mobile/src/core/modules/consent/model/consent_res.dart';

void main() {
  group('ConsentCreateReq', () {
    test(
      'given [location], when [toJson], then sends kind and version 2026-12',
      () {
        expect(ConsentCreateReq.location().toJson(), {
          'kind': 'location',
          'policyVersion': '2026-12',
        });
        expect(locationPolicyVersion, '2026-12');
        expect(privacyPolicyUrl, 'https://sihr.b8space.com/privacy-policy');
      },
    );

    test('given [JSON], when [fromJson], then round trips', () {
      final req = ConsentCreateReq.fromJson(ConsentCreateReq.fake().toJson());

      expect(req.kind, ConsentKind.location.value);
    });
  });

  group('ConsentRes', () {
    test('given [JSON], when [fromJson], then maps the fields', () {
      final res = ConsentRes.fromJson(ConsentRes.fake().toJson());

      expect(res.consentKind, ConsentKind.location);
      expect(res.policyVersion, locationPolicyVersion);
      expect(res.acceptedAt, DateTime.utc(2026, 12, 1));
    });
  });

  group('ConsentFilterReq', () {
    test('given [page], when [toJson], then round trips', () {
      final json = ConsentFilterReq.fake().toJson();

      expect(json, {'page': 1, 'pageSize': 100});
      expect(ConsentFilterReq.fromJson(json).pageSize, 100);
    });
  });
}
