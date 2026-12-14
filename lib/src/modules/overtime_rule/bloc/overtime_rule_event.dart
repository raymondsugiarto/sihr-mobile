import 'package:freezed_annotation/freezed_annotation.dart';

part 'overtime_rule_event.freezed.dart';

@freezed
sealed class OvertimeRuleEvent with _$OvertimeRuleEvent {
  const factory OvertimeRuleEvent.findAll() = _FindAll;
}
