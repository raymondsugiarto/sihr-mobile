import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/core/error/app_error_type.dart';
import 'package:hr_mobile/src/core/modules/document/service/document_sharer.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/payslip/model/payslip_detail_res.dart';
import 'package:hr_mobile/src/modules/payslip/model/payslip_download_dto.dart';
import 'package:hr_mobile/src/modules/payslip/model/payslip_filter_req.dart';
import 'package:hr_mobile/src/modules/payslip/model/payslip_res.dart';
import 'package:hr_mobile/src/modules/payslip/repository/payslip_repository.dart';
import 'package:injectable/injectable.dart';

@singleton
class PayslipService {
  PayslipService(this.repository, this.sharer);

  final PayslipRepository repository;
  final DocumentSharer sharer;

  static const String pdfMimeType = 'application/pdf';

  static final RegExp _period = RegExp(r'^\d{4}-\d{2}$');

  /// `payslip-2026-11.pdf`; a malformed period falls back to `payslip.pdf`.
  static String fileNameFor(String period) =>
      _period.hasMatch(period) ? 'payslip-$period.pdf' : 'payslip.pdf';

  Future<PaginationResult<PayslipRes>> findByFilter(
    PayslipFilterReq params,
  ) async {
    try {
      return (await repository.findByFilter(params)).data;
    } catch (error) {
      throw AppError(error);
    }
  }

  Future<PayslipDetailRes> findByID(String id) async {
    try {
      return (await repository.findByID(id)).data;
    } catch (error) {
      throw AppError(error);
    }
  }

  /// Fetches the PDF through the authenticated client and hands it to the
  /// share sheet. The temporary copy is removed by the sharer.
  Future<void> download(String id, PayslipDownloadDto data) async {
    try {
      final bytes = await repository.download(id);
      if (bytes.isEmpty) {
        throw AppErrorType.unknown;
      }
      await sharer.share(
        bytes: bytes,
        fileName: fileNameFor(data.period),
        mimeType: pdfMimeType,
      );
    } catch (error) {
      throw AppError(error);
    }
  }
}
