import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/modules/leave_calendar/model/leave_calendar_filter_req.dart';

void main() {
  group('LeaveCalendarFilterReq', () {
    test('given [json], when [fromJson], then round-trips', () {
      final filter = LeaveCalendarFilterReq.fromJson({
        'startDate': '2026-11-01',
        'endDate': '2026-11-30',
      });

      expect(filter.endDate, '2026-11-30');
      expect(filter.toJson()['startDate'], '2026-11-01');
    });
  });
}
