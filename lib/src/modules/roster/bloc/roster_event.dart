import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_mobile/src/modules/roster/model/roster_filter_req.dart';

part 'roster_event.freezed.dart';

@freezed
sealed class RosterEvent with _$RosterEvent {
  const factory RosterEvent.findByFilter({required RosterFilterReq params}) =
      _FindByFilter;
}
