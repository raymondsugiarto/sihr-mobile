import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/modules/roster/model/roster_filter_req.dart';
import 'package:hr_mobile/src/modules/roster/model/roster_res.dart';
import 'package:hr_mobile/src/modules/roster/repository/roster_repository.dart';
import 'package:injectable/injectable.dart';

@singleton
class RosterService {
  RosterService(this.repository);

  final RosterRepository repository;

  Future<RosterRes> findByFilter(RosterFilterReq params) async {
    try {
      return (await repository.findByFilter(params)).data;
    } catch (error) {
      throw AppError(error);
    }
  }
}
