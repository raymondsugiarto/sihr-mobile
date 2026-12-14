import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/modules/overtime/model/overtime_request_filter_req.dart';

void main() {
  group('OvertimeRequestFilterReq', () {
    test('given [fake], when [toJson], then sends every filter', () {
      final json = OvertimeRequestFilterReq.fake().toJson();

      expect(json, {
        'status': 'pending',
        'source': 'request',
        'startDate': '2026-11-01',
        'endDate': '2026-11-30',
        'page': 1,
        'pageSize': 100,
      });
      expect(OvertimeRequestFilterReq.fromJson(json).toJson(), json);
    });

    test('given [no filters], when [toJson], then omits nulls', () {
      expect(OvertimeRequestFilterReq().toJson(), isEmpty);
    });
  });
}
