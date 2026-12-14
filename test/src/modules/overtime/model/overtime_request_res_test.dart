import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/enum/approval_status.dart';
import 'package:hr_mobile/src/modules/overtime/enum/overtime_source.dart';
import 'package:hr_mobile/src/modules/overtime/model/overtime_request_res.dart';

void main() {
  group('OvertimeRequestRes', () {
    test(
      'given [api json], when [fromJson], then reads the contract fields',
      () {
        final res = OvertimeRequestRes.fromJson({
          'id': 'o1',
          'source': 'claim',
          'workDate': '2026-11-20',
          'startTime': '23:00',
          'endTime': '01:00',
          'crossesMidnight': true,
          'minutes': 120,
          'paidMinutes': 105,
          'verifiedMinutes': 130,
          'reason': 'Release',
          'status': 'approved',
          'reviewedAt': '2026-11-21T01:00:00Z',
          'reviewNote': 'ok',
          'cancelledAt': null,
          'cancelNote': '',
          'canDecide': false,
          'canCancel': false,
          'employeeName': 'ignored',
        });

        expect(res.overtimeSource, OvertimeSource.claim);
        expect(res.approvalStatus, ApprovalStatus.approved);
        expect(res.crossesMidnight, isTrue);
        expect(res.verifiedMinutes, 130);
        expect(res.reviewedAt, DateTime.utc(2026, 11, 21, 1));
        expect(res.canCancel, isFalse);
      },
    );

    test('given [fake], when [toJson], then round-trips', () {
      final fake = OvertimeRequestRes.fake();

      final again = OvertimeRequestRes.fromJson(fake.toJson());

      expect(again.id, fake.id);
      expect(again.verifiedMinutes, isNull);
      expect(again.paidMinutes, 120);
    });
  });
}
