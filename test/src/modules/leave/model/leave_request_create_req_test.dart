import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_request_create_req.dart';

void main() {
  group('LeaveRequestCreateReq', () {
    test('given [json], when [fromJson], then keeps the attachment out', () {
      final req = LeaveRequestCreateReq.fromJson({
        'leaveTypeId': 't1',
        'startDate': '2026-11-10',
        'endDate': '2026-11-11',
        'startHalfDay': true,
        'endHalfDay': false,
        'reason': 'Trip',
      });

      expect(req.startHalfDay, isTrue);
      expect(req.attachment, isNull);
      expect(req.toJson()['reason'], 'Trip');
    });
  });
}
