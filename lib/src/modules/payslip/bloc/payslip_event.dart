import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_mobile/src/modules/payslip/model/payslip_download_dto.dart';
import 'package:hr_mobile/src/modules/payslip/model/payslip_filter_req.dart';

part 'payslip_event.freezed.dart';

@freezed
sealed class PayslipEvent with _$PayslipEvent {
  const factory PayslipEvent.findByFilter({required PayslipFilterReq params}) =
      _FindByFilter;

  const factory PayslipEvent.findByID({required String id}) = _FindByID;

  const factory PayslipEvent.download({
    required String id,
    required PayslipDownloadDto data,
  }) = _Download;
}
