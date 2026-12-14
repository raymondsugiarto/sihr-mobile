import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/utils/app_date_range.dart';

void main() {
  group('AppDateRange', () {
    final wednesday = DateTime(2026, 12, 2, 15, 30);

    test(
      'given [Wednesday], when [startOfWeek/endOfWeek], then returns Monday and Sunday',
      () {
        expect(AppDateRange.startOfWeek(wednesday), DateTime(2026, 11, 30));
        expect(AppDateRange.endOfWeek(wednesday), DateTime(2026, 12, 6));
      },
    );

    test(
      'given [date], when [startOfMonth/endOfMonth], then returns month bounds',
      () {
        expect(AppDateRange.startOfMonth(wednesday), DateTime(2026, 12));
        expect(
          AppDateRange.endOfMonth(DateTime(2027, 2, 10)),
          DateTime(2027, 2, 28),
        );
      },
    );

    test('given [range], when [days], then lists every date inclusive', () {
      final days = AppDateRange.days(
        DateTime(2026, 11, 30),
        DateTime(2026, 12, 2),
      );

      expect(days, [
        DateTime(2026, 11, 30),
        DateTime(2026, 12),
        DateTime(2026, 12, 2),
      ]);
    });

    test('given [end before start], when [days], then returns empty', () {
      expect(
        AppDateRange.days(DateTime(2026, 12, 2), DateTime(2026, 11, 30)),
        isEmpty,
      );
    });
  });
}
