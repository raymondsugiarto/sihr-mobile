import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/modules/leave_balance/model/leave_balance_filter_req.dart';

void main() {
  group('LeaveBalanceFilterReq', () {
    test('given [json], when [fromJson], then round-trips', () {
      expect(LeaveBalanceFilterReq.fromJson({'year': 2025}).year, 2025);
      expect(LeaveBalanceFilterReq().toJson(), isEmpty);
    });
  });
}
