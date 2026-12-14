import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_request_filter_req.dart';

void main() {
  group('LeaveRequestFilterReq', () {
    test('given [json], when [fromJson], then round-trips and omits nulls', () {
      final filter = LeaveRequestFilterReq.fromJson({'status': 'approved'});

      expect(filter.status, 'approved');
      expect(filter.toJson(), {'status': 'approved'});
    });
  });
}
