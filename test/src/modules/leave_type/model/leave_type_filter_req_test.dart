import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/modules/leave_type/model/leave_type_filter_req.dart';

void main() {
  group('LeaveTypeFilterReq', () {
    test('given [json], when [fromJson], then round-trips and omits nulls', () {
      final filter = LeaveTypeFilterReq.fromJson({'activeOnly': true});

      expect(filter.activeOnly, isTrue);
      expect(filter.toJson(), {'activeOnly': true});
    });
  });
}
