import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_mobile/src/modules/overtime_summary/model/overtime_summary_filter_req.dart';

part 'overtime_summary_event.freezed.dart';

@freezed
sealed class OvertimeSummaryEvent with _$OvertimeSummaryEvent {
  const factory OvertimeSummaryEvent.findByFilter({
    required OvertimeSummaryFilterReq params,
  }) = _FindByFilter;
}
