import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/config/injection/injection.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_button.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_confirmation_dialog.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_snackbar.dart';
import 'package:hr_mobile/src/core/style/app_spacing.dart';
import 'package:hr_mobile/src/enum/approval_status.dart';
import 'package:hr_mobile/src/modules/overtime/bloc/overtime_bloc.dart';
import 'package:hr_mobile/src/modules/overtime/bloc/overtime_event.dart';
import 'package:hr_mobile/src/modules/overtime/model/overtime_request_res.dart';
import 'package:hr_mobile/src/modules/overtime/widget/overtime_request_summary.dart';

/// One overtime request with, while it is pending, a cancel action. Pops
/// `true` after a cancel so the list reloads.
class DetailOvertimeScreen extends StatefulWidget {
  const DetailOvertimeScreen({super.key, required this.request});

  /// The list row; replaced by the full read once loaded.
  final OvertimeRequestRes request;

  @override
  State<DetailOvertimeScreen> createState() => _DetailOvertimeScreenState();
}

class _DetailOvertimeScreenState extends State<DetailOvertimeScreen> {
  final OvertimeBloc bloc = getIt<OvertimeBloc>();
  late OvertimeRequestRes request = widget.request;

  @override
  void initState() {
    super.initState();
    bloc.add(OvertimeEvent.findByID(id: request.id));
  }

  @override
  void dispose() {
    bloc.close();
    super.dispose();
  }

  Future<void> handleCancel() async {
    final confirmed = await AppConfirmationDialog.show(
      context,
      title: 'overtime.detail.cancel_title'.tr(),
      message: 'overtime.detail.cancel_message'.tr(),
      confirmLabel: 'overtime.detail.cancel'.tr(),
      cancelLabel: 'common.back'.tr(),
    );
    if (confirmed && mounted) {
      bloc.add(OvertimeEvent.cancel(id: request.id));
    }
  }

  void handleListener(
    BuildContext context,
    BlocState<dynamic, OvertimeEvent> state,
  ) {
    state.whenOrNull(
      success: (data, event) => event.whenOrNull(
        findByID: (_) {
          if (data is OvertimeRequestRes) {
            setState(() => request = data);
          }
        },
        cancel: (_) {
          showSuccess(context, 'overtime.detail.cancelled'.tr());
          context.pop(true);
        },
      ),
      error: (error) => showError(context, error.message),
    );
  }

  Widget handleBuilder(
    BuildContext context,
    BlocState<dynamic, OvertimeEvent> state,
  ) {
    final canCancel =
        request.canCancel && request.approvalStatus == ApprovalStatus.pending;
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        OvertimeRequestSummary(request: request),
        if (canCancel) ...[
          const SizedBox(height: AppSpacing.sm),
          AppButton(
            label: 'overtime.detail.cancel'.tr(),
            icon: Icons.cancel_outlined,
            variant: AppButtonVariant.text,
            isLoading: state.isLoading,
            onPressed: handleCancel,
          ),
        ],
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('overtime.detail.title'.tr())),
      body: BlocConsumer<OvertimeBloc, BlocState<dynamic, OvertimeEvent>>(
        bloc: bloc,
        listener: handleListener,
        builder: handleBuilder,
      ),
    );
  }
}
