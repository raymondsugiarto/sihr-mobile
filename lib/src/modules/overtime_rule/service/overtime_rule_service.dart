import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/modules/overtime_rule/model/overtime_rule_res.dart';
import 'package:hr_mobile/src/modules/overtime_rule/repository/overtime_rule_repository.dart';
import 'package:injectable/injectable.dart';

@singleton
class OvertimeRuleService {
  OvertimeRuleService(this.repository);

  final OvertimeRuleRepository repository;

  Future<OvertimeRuleRes> findAll() async {
    try {
      return (await repository.findAll()).data;
    } catch (error) {
      throw AppError(error);
    }
  }
}
