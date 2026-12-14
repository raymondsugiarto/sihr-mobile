import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/modules/overtime_summary/model/overtime_summary_filter_req.dart';
import 'package:hr_mobile/src/modules/overtime_summary/model/overtime_summary_res.dart';

void main() {
  group('OvertimeSummaryFilterReq', () {
    test('given [month], when [toJson], then sends only the month', () {
      final json = OvertimeSummaryFilterReq.fake().toJson();

      expect(json, {'month': '2026-11'});
      expect(OvertimeSummaryFilterReq.fromJson(json).month, '2026-11');
      expect(OvertimeSummaryFilterReq().toJson(), isEmpty);
    });
  });

  group('OvertimeSummaryRes', () {
    test('given [api json], when [fromJson], then reads the totals', () {
      final res = OvertimeSummaryRes.fromJson({
        'month': '2026-11',
        'requestCount': 2,
        'computedMinutes': 130,
        'paidMinutes': 120,
        'paidHours': 2,
        'employeeName': 'ignored',
      });

      expect(res.requestCount, 2);
      expect(res.paidHours, 2.0);
      expect(OvertimeSummaryRes.fake().toJson()['paidMinutes'], 375);
    });
  });
}
