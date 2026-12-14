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
import 'package:hr_mobile/src/modules/leave/bloc/leave_bloc.dart';
import 'package:hr_mobile/src/modules/leave/bloc/leave_event.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_attachment_dto.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_request_res.dart';
import 'package:hr_mobile/src/modules/leave/widget/leave_attachment_preview.dart';
import 'package:hr_mobile/src/modules/leave/widget/leave_file_picker.dart';
import 'package:hr_mobile/src/modules/leave/widget/leave_request_summary.dart';

/// One leave request: dates, per-day breakdown, status, review note,
/// attachment and, while pending, cancel (PRD FR-5.5). Pops `true` after a
/// cancel so the list reloads.
class DetailLeaveScreen extends StatefulWidget {
  const DetailLeaveScreen({
    super.key,
    required this.request,
    this.onSaveAttachment = LeaveFilePicker.save,
  });

  /// The list row; replaced by the full read (with breakdown) once loaded.
  final LeaveRequestRes request;
  final Future<bool> Function(LeaveAttachmentDto attachment) onSaveAttachment;

  @override
  State<DetailLeaveScreen> createState() => _DetailLeaveScreenState();
}

class _DetailLeaveScreenState extends State<DetailLeaveScreen> {
  final LeaveBloc bloc = getIt<LeaveBloc>();
  late LeaveRequestRes request = widget.request;

  @override
  void initState() {
    super.initState();
    bloc.add(LeaveEvent.findByID(id: request.id));
  }

  @override
  void dispose() {
    bloc.close();
    super.dispose();
  }

  Future<void> handleCancel() async {
    final confirmed = await AppConfirmationDialog.show(
      context,
      title: 'leave.detail.cancel_title'.tr(),
      message: 'leave.detail.cancel_message'.tr(),
      confirmLabel: 'leave.detail.cancel'.tr(),
      cancelLabel: 'common.back'.tr(),
    );
    if (confirmed && mounted) {
      bloc.add(LeaveEvent.cancel(id: request.id));
    }
  }

  void handleDownload() {
    bloc.add(
      LeaveEvent.downloadAttachment(
        id: request.id,
        name: request.attachmentName,
      ),
    );
  }

  Future<void> handleSave(LeaveAttachmentDto attachment) async {
    final saved = await widget.onSaveAttachment(attachment);
    if (saved && mounted) {
      showSuccess(context, 'leave.detail.saved'.tr());
    }
  }

  Future<void> handleAttachment(LeaveAttachmentDto attachment) async {
    if (attachment.isImage) {
      await LeaveAttachmentPreview.show(
        context,
        attachment: attachment,
        onSave: () => handleSave(attachment),
      );
    } else {
      await handleSave(attachment);
    }
  }

  void handleListener(
    BuildContext context,
    BlocState<dynamic, LeaveEvent> state,
  ) {
    state.whenOrNull(
      success: (data, event) => event.whenOrNull(
        findByID: (_) {
          if (data is LeaveRequestRes) {
            setState(() => request = data);
          }
        },
        cancel: (_) {
          showSuccess(context, 'leave.detail.cancelled'.tr());
          context.pop(true);
        },
        downloadAttachment: (_, _) {
          if (data is LeaveAttachmentDto) {
            handleAttachment(data);
          }
        },
      ),
      error: (error) => showError(context, error.message),
    );
  }

  Widget handleBuilder(
    BuildContext context,
    BlocState<dynamic, LeaveEvent> state,
  ) {
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        LeaveRequestSummary(request: request),
        if (request.hasAttachment) ...[
          const SizedBox(height: AppSpacing.md),
          AppButton(
            label: 'leave.detail.download'.tr(args: [request.attachmentName]),
            icon: Icons.attach_file,
            variant: AppButtonVariant.outlined,
            isLoading: state.isLoading,
            onPressed: handleDownload,
          ),
        ],
        if (request.approvalStatus == ApprovalStatus.pending) ...[
          const SizedBox(height: AppSpacing.sm),
          AppButton(
            label: 'leave.detail.cancel'.tr(),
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
      appBar: AppBar(title: Text('leave.detail.title'.tr())),
      body: BlocConsumer<LeaveBloc, BlocState<dynamic, LeaveEvent>>(
        bloc: bloc,
        listener: handleListener,
        builder: handleBuilder,
      ),
    );
  }
}
