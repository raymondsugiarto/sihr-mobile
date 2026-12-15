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

    group('rupiah', () {
      test('given [amounts], when [rupiah], then groups with dots', () {
        expect(AppFormatUtils.rupiah(0), 'Rp 0');
        expect(AppFormatUtils.rupiah(999), 'Rp 999');
        expect(AppFormatUtils.rupiah(1000), 'Rp 1.000');
        expect(AppFormatUtils.rupiah(12345), 'Rp 12.345');
        expect(AppFormatUtils.rupiah(123456), 'Rp 123.456');
        expect(AppFormatUtils.rupiah(1234567), 'Rp 1.234.567');
        expect(AppFormatUtils.rupiah(1000000000), 'Rp 1.000.000.000');
      });

      test('given [negative amount], when [rupiah], then leads with minus', () {
        expect(AppFormatUtils.rupiah(-1234), '-Rp 1.234');
        expect(AppFormatUtils.rupiah(-5), '-Rp 5');
      });
    });

    group('period', () {
      test('given [yyyy-MM], when [parsePeriod], then first of the month', () {
        expect(AppFormatUtils.parsePeriod('2026-11'), DateTime(2026, 11));
        expect(AppFormatUtils.parsePeriod('2026-01'), DateTime(2026));
      });

      test('given [malformed], when [parsePeriod], then null', () {
        expect(AppFormatUtils.parsePeriod('2026-13'), isNull);
        expect(AppFormatUtils.parsePeriod('2026-00'), isNull);
        expect(AppFormatUtils.parsePeriod('2026-1'), isNull);
        expect(AppFormatUtils.parsePeriod('November'), isNull);
      });

      test('given [period], when [period], then month and year or raw', () {
        expect(AppFormatUtils.period('2026-11'), contains('2026'));
        expect(AppFormatUtils.period('bad'), 'bad');
      });
    });
  });
}
