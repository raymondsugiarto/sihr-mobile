import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_day_item.dart';

void main() {
  group('LeaveDayItem', () {
    test('given [json], when [fromJson], then round-trips', () {
      final item = LeaveDayItem.fromJson({'date': '2026-11-10', 'units': 0.5});

      expect(item.units, 0.5);
      expect(item.toJson(), {'date': '2026-11-10', 'units': 0.5});
    });

    test('given [fake], when [toJson], then is a full working day', () {
      expect(LeaveDayItem.fake().toJson(), {'date': '2026-11-10', 'units': 1});
    });
  });
}
