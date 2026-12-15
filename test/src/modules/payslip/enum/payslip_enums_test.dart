import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/modules/payslip/enum/payslip_line_kind.dart';
import 'package:hr_mobile/src/modules/payslip/enum/payslip_run_status.dart';

void main() {
  group('PayslipLineKind', () {
    test('given [every API value], when [fromValue], then maps back', () {
      for (final kind in PayslipLineKind.values) {
        expect(PayslipLineKind.fromValue(kind.value), kind);
      }
      expect(PayslipLineKind.earning.value, 'earning');
      expect(PayslipLineKind.deduction.value, 'deduction');
    });

    test('given [unknown or null], when [fromValue], then returns null', () {
      expect(PayslipLineKind.fromValue('other'), isNull);
      expect(PayslipLineKind.fromValue(null), isNull);
    });
  });

  group('PayslipRunStatus', () {
    test('given [every API value], when [fromValue], then maps back', () {
      for (final status in PayslipRunStatus.values) {
        expect(PayslipRunStatus.fromValue(status.value), status);
      }
      expect(PayslipRunStatus.approved.value, 'approved');
      expect(PayslipRunStatus.locked.value, 'locked');
    });

    test('given [unknown or null], when [fromValue], then returns null', () {
      expect(PayslipRunStatus.fromValue('draft'), isNull);
      expect(PayslipRunStatus.fromValue(null), isNull);
    });
  });
}
