import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/utils/app_format_utils.dart';

void main() {
  group('AppFormatUtils', () {
    test(
      'given [date], when [apiDate/parseApiDate], then round-trips yyyy-MM-dd',
      () {
        final date = DateTime(2026, 11, 30);

        expect(AppFormatUtils.apiDate(date), '2026-11-30');
        expect(AppFormatUtils.parseApiDate('2026-11-30'), date);
      },
    );

    test(
      'given [minutes], when [duration], then formats hours and minutes',
      () {
        expect(AppFormatUtils.duration(25), '25m');
        expect(AppFormatUtils.duration(465), '7h 45m');
      },
    );

    test('given [minutes], when [clock], then formats h:mm', () {
      expect(AppFormatUtils.clock(0), '0:00');
      expect(AppFormatUtils.clock(65), '1:05');
      expect(AppFormatUtils.clock(375), '6:15');
      expect(AppFormatUtils.clock(60 * 41 + 7), '41:07');
    });

    test('given [date time], when [apiTime], then formats 24-hour HH:mm', () {
      expect(AppFormatUtils.apiTime(DateTime(2026, 11, 30, 8, 5)), '08:05');
      expect(AppFormatUtils.apiTime(DateTime(2026, 11, 30, 23, 45)), '23:45');
    });

    test(
      'given [date without context], when [display formats], then uses the default locale',
      () {
        final date = DateTime(2026, 11, 30, 8, 5);

        expect(AppFormatUtils.time(date), '08:05');
        expect(AppFormatUtils.date(date), contains('2026'));
        expect(AppFormatUtils.dayMonth(date), contains('30'));
        expect(AppFormatUtils.monthYear(date), contains('2026'));
        expect(AppFormatUtils.weekday(date), isNotEmpty);
      },
    );
  });
}
