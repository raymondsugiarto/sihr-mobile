import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_mobile/src/config/injection/injection.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_button.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_error_screen.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_loading_screen.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_snackbar.dart';
import 'package:hr_mobile/src/core/style/app_spacing.dart';
import 'package:hr_mobile/src/modules/payslip/bloc/payslip_bloc.dart';
import 'package:hr_mobile/src/modules/payslip/bloc/payslip_event.dart';
import 'package:hr_mobile/src/modules/payslip/model/payslip_detail_res.dart';
import 'package:hr_mobile/src/modules/payslip/model/payslip_download_dto.dart';
import 'package:hr_mobile/src/modules/payslip/widget/payslip_facts_card.dart';
import 'package:hr_mobile/src/modules/payslip/widget/payslip_lines_card.dart';
import 'package:hr_mobile/src/modules/payslip/widget/payslip_summary_card.dart';
import 'package:material_ui/material_ui.dart';

/// One payslip: header with the take-home pay, earnings, deductions, working
/// facts and a Download PDF action that opens the share sheet.
class DetailPayslipScreen extends StatefulWidget {
  const DetailPayslipScreen({super.key, required this.id});

  final String id;

  @override
  State<DetailPayslipScreen> createState() => _DetailPayslipScreenState();
}

class _DetailPayslipScreenState extends State<DetailPayslipScreen> {
  final PayslipBloc bloc = getIt<PayslipBloc>();
  PayslipDetailRes? payslip;
  AppError? loadError;
  bool isDownloading = false;

  @override
  void initState() {
    super.initState();
    handleLoad();
  }

  @override
  void dispose() {
    bloc.close();
    super.dispose();
  }

  void handleLoad() {
    setState(() {
      payslip = null;
      loadError = null;
    });
    bloc.add(PayslipEvent.findByID(id: widget.id));
  }

  void handleDownload(PayslipDetailRes data) {
    setState(() => isDownloading = true);
    bloc.add(
      PayslipEvent.download(
        id: data.id,
        data: PayslipDownloadDto(period: data.period),
      ),
    );
  }

  void handleFailed(AppError error) {
    final wasDownloading = isDownloading;
    setState(() {
      isDownloading = false;
      if (!wasDownloading) {
        loadError = error;
      }
    });
    if (wasDownloading) {
      showError(context, error.message);
    }
  }

  void handleListener(
    BuildContext context,
    BlocState<dynamic, PayslipEvent> state,
  ) {
    state.whenOrNull(
      success: (data, event) => event.whenOrNull(
        findByID: (_) {
          if (data is PayslipDetailRes) {
            setState(() => payslip = data);
          }
        },
        download: (_, _) => setState(() => isDownloading = false),
      ),
      error: handleFailed,
    );
  }

  Widget handleContent(PayslipDetailRes data) {
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        PayslipSummaryCard(payslip: data),
        const SizedBox(height: AppSpacing.md),
        PayslipLinesCard(
          title: 'payslip.detail.earnings'.tr(),
          totalLabel: 'payslip.detail.gross'.tr(),
          total: data.gross,
          lines: data.earnings,
        ),
        const SizedBox(height: AppSpacing.md),
        PayslipLinesCard(
          title: 'payslip.detail.deductions'.tr(),
          totalLabel: 'payslip.detail.total_deductions'.tr(),
          total: data.totalDeductions,
          lines: data.deductions,
        ),
        const SizedBox(height: AppSpacing.md),
        PayslipFactsCard(payslip: data),
        const SizedBox(height: AppSpacing.lg),
        AppButton(
          label: 'payslip.detail.download'.tr(),
          icon: Icons.picture_as_pdf_outlined,
          isLoading: isDownloading,
          onPressed: () => handleDownload(data),
        ),
      ],
    );
  }

  Widget handleBuilder(
    BuildContext context,
    BlocState<dynamic, PayslipEvent> state,
  ) {
    final data = payslip;
    if (data != null) {
      return handleContent(data);
    }
    final error = loadError;
    if (error != null) {
      return AppErrorScreen(
        message: error.message,
        retryLabel: 'common.retry'.tr(),
        onRetry: handleLoad,
      );
    }
    return const AppLoadingScreen();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('payslip.detail.title'.tr())),
      body: BlocConsumer<PayslipBloc, BlocState<dynamic, PayslipEvent>>(
        bloc: bloc,
        listener: handleListener,
        builder: handleBuilder,
      ),
    );
  }
}
