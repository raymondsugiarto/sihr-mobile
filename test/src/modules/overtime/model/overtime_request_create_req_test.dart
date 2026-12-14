import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/modules/overtime/model/overtime_request_create_req.dart';

void main() {
  group('OvertimeRequestCreateReq', () {
    test('given [fake], when [toJson/fromJson], then round-trips the body', () {
      final req = OvertimeRequestCreateReq.fake()..reason = 'Release night';

      final json = req.toJson();

      expect(json, {
        'source': 'request',
        'workDate': '2026-11-20',
        'startTime': '18:00',
        'endTime': '20:00',
        'reason': 'Release night',
      });
      expect(OvertimeRequestCreateReq.fromJson(json).toJson(), json);
    });
  });
}
