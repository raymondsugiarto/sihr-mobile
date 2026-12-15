import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/modules/payslip/enum/payslip_line_kind.dart';
import 'package:hr_mobile/src/modules/payslip/enum/payslip_run_status.dart';
import 'package:hr_mobile/src/modules/payslip/model/payslip_detail_res.dart';
import 'package:hr_mobile/src/modules/payslip/model/payslip_download_dto.dart';
import 'package:hr_mobile/src/modules/payslip/model/payslip_filter_req.dart';
import 'package:hr_mobile/src/modules/payslip/model/payslip_line_item.dart';
import 'package:hr_mobile/src/modules/payslip/model/payslip_res.dart';

void main() {
  group('PayslipFilterReq', () {
    test('given [year and paging], when [toJson], then sends them', () {
      expect(PayslipFilterReq.fake().toJson(), {
        'year': 2026,
        'page': 1,
        'pageSize': 20,
      });
    });

    test('given [no year], when [toJson], then omits it', () {
      expect(PayslipFilterReq(page: 2).toJson(), {'page': 2});
      expect(PayslipFilterReq.fromJson({'year': 2025}).year, 2025);
    });
  });

  group('PayslipRes', () {
    test('given [API JSON], when [fromJson], then maps amounts and status', () {
      final result = PayslipRes.fromJson({
        'id': 'p1',
        'period': '2026-11',
        'gross': 8500000,
        'totalDeductions': 1250000,
        'net': 7250000,
        'runStatus': 'locked',
      });

      expect(result.net, 7250000);
      expect(result.status, PayslipRunStatus.locked);
      expect(PayslipRes.fromJson(result.toJson()).period, '2026-11');
    });

    test('given [unknown run status], when [status], then null', () {
      expect(PayslipRes.fake()..runStatus = 'x', isA<PayslipRes>());
      expect((PayslipRes.fake()..runStatus = 'x').status, isNull);
      expect((PayslipRes.fake()..runStatus = null).status, isNull);
    });
  });

  group('PayslipDetailRes', () {
    test('given [detail JSON], when [fromJson], then maps lines and facts', () {
      final result = PayslipDetailRes.fromJson({
        'id': 'p1',
        'period': '2026-11',
        'gross': 100,
        'totalDeductions': 10,
        'net': 90,
        'runStatus': 'approved',
        'companyName': 'PT Acme',
        'employeeNumber': 'E1',
        'employeeName': 'Budi',
        'baseSalary': 80,
        'basePay': 70,
        'overtimePay': 5,
        'employedDays': 28,
        'periodDays': 30,
        'workingDayBasis': 21,
        'overtimeMinutes': 90,
        'unpaidLeaveDays': 1.5,
        'absentDays': 2,
        'lines': [
          {
            'code': 'BASIC',
            'name': 'Basic',
            'kind': 'earning',
            'source': 'component',
            'amount': 100,
            'taxable': true,
          },
          {
            'code': 'TAX',
            'name': 'Tax',
            'kind': 'deduction',
            'source': 'tax',
            'amount': 10,
            'taxable': false,
          },
          {'code': 'X', 'name': 'Odd', 'kind': 'other', 'amount': 1},
        ],
      });

      expect(result.companyName, 'PT Acme');
      expect(result.unpaidLeaveDays, 1.5);
      expect(result.earnings.map((l) => l.code), ['BASIC']);
      expect(result.deductions.map((l) => l.code), ['TAX']);
      expect(result.lines, hasLength(3));
      final copy = PayslipDetailRes.fromJson(result.toJson());
      expect(copy.lines.first.name, 'Basic');
      expect(copy.net, 90);
    });

    test('given [fake], when [built], then has both kinds of lines', () {
      final fake = PayslipDetailRes.fake();

      expect(fake.earnings, isNotEmpty);
      expect(fake.deductions, isNotEmpty);
    });
  });

  group('PayslipLineItem', () {
    test('given [kind], when [lineKind], then maps or null', () {
      expect(PayslipLineItem.fake().lineKind, PayslipLineKind.earning);
      expect(
        PayslipLineItem.fake(kind: PayslipLineKind.deduction).lineKind,
        PayslipLineKind.deduction,
      );
      expect((PayslipLineItem.fake()..kind = 'x').lineKind, isNull);
    });

    test('given [line], when [toJson], then round-trips', () {
      final line = PayslipLineItem.fake(amount: 42);

      expect(PayslipLineItem.fromJson(line.toJson()).amount, 42);
    });
  });

  group('PayslipDownloadDto', () {
    test('given [fake], when [built], then has a period', () {
      expect(PayslipDownloadDto.fake().period, '2026-11');
    });

    test('given [same period], when [compared], then equal', () {
      const a = PayslipDownloadDto(period: '2026-11');
      const b = PayslipDownloadDto(period: '2026-11');

      expect(a, b);
      expect(a.hashCode, b.hashCode);
      expect(a, isNot(const PayslipDownloadDto(period: '2026-10')));
    });
  });
}
