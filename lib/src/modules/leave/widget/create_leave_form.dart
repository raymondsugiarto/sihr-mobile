import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_button.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_form_input.dart';
import 'package:hr_mobile/src/core/modules/session/widget/session_validators.dart';
import 'package:hr_mobile/src/core/style/app_spacing.dart';
import 'package:hr_mobile/src/core/typography/app_text_style.dart';
import 'package:hr_mobile/src/core/utils/app_date_range.dart';
import 'package:hr_mobile/src/core/utils/app_format_utils.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_attachment_dto.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_request_create_req.dart';
import 'package:hr_mobile/src/modules/leave/widget/leave_file_picker.dart';
import 'package:hr_mobile/src/modules/leave_type/model/leave_type_res.dart';

/// The leave request form (PRD FR-5.3). Half-day switches show only when the
/// type allows them; the attachment picker only when the type requires one.
class CreateLeaveForm extends StatefulWidget {
  const CreateLeaveForm({
    super.key,
    required this.types,
    required this.isLoading,
    required this.onSubmit,
    required this.today,
    this.onPickAttachment = LeaveFilePicker.pick,
  });

  final List<LeaveTypeRes> types;
  final bool isLoading;
  final ValueChanged<LeaveRequestCreateReq> onSubmit;
  final DateTime today;
  final Future<LeaveAttachmentDto?> Function() onPickAttachment;

  @override
  State<CreateLeaveForm> createState() => _CreateLeaveFormState();
}

class _CreateLeaveFormState extends State<CreateLeaveForm> {
  final GlobalKey<FormBuilderState> formKey = GlobalKey<FormBuilderState>();
  late DateTime startDate = AppDateRange.dateOnly(widget.today);
  late DateTime endDate = startDate;
  LeaveTypeRes? type;
  LeaveAttachmentDto? attachment;
  bool attachmentMissing = false;

  bool get isMultiDay => endDate.isAfter(startDate);

  Future<void> handlePick() async {
    final picked = await widget.onPickAttachment();
    if (picked != null && mounted) {
      setState(() {
        attachment = picked;
        attachmentMissing = false;
      });
    }
  }

  void handleSubmit() {
    final form = formKey.currentState;
    if (form == null || !form.saveAndValidate()) {
      return;
    }
    final selected = type;
    if (selected != null && selected.requiresAttachment && attachment == null) {
      setState(() => attachmentMissing = true);
      return;
    }
    final values = form.instantValue;
    widget.onSubmit(
      LeaveRequestCreateReq(
        leaveTypeId: selected!.id,
        startDate: AppFormatUtils.apiDate(startDate),
        endDate: AppFormatUtils.apiDate(endDate),
        startHalfDay: selected.allowHalfDay && values['startHalfDay'] == true,
        endHalfDay:
            selected.allowHalfDay && isMultiDay && values['endHalfDay'] == true,
        reason: (values['reason'] as String).trim(),
        attachment: selected.requiresAttachment ? attachment : null,
      ),
    );
  }

  String? validateEnd(DateTime? value) {
    if (value == null) {
      return 'validation.required'.tr();
    }
    return value.isBefore(startDate)
        ? 'leave.create.end_before_start'.tr()
        : null;
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final selected = type;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: FormBuilder(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FormBuilderDropdown<LeaveTypeRes>(
              name: 'type',
              decoration: InputDecoration(labelText: 'leave.create.type'.tr()),
              validator: FormBuilderValidators.required(
                errorText: 'validation.required'.tr(),
              ),
              onChanged: (value) => setState(() {
                type = value;
                attachmentMissing = false;
              }),
              items: [
                for (final t in widget.types)
                  DropdownMenuItem(value: t, child: Text(t.name)),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            FormBuilderDateTimePicker(
              name: 'startDate',
              inputType: InputType.date,
              initialValue: startDate,
              firstDate: widget.today.subtract(const Duration(days: 365)),
              lastDate: widget.today.add(const Duration(days: 730)),
              format: DateFormat.yMMMEd(locale),
              decoration: InputDecoration(
                labelText: 'leave.create.start_date'.tr(),
              ),
              validator: FormBuilderValidators.required(
                errorText: 'validation.required'.tr(),
              ),
              onChanged: (value) => setState(() {
                if (value != null) {
                  startDate = AppDateRange.dateOnly(value);
                  if (endDate.isBefore(startDate)) {
                    endDate = startDate;
                    formKey.currentState?.fields['endDate']?.didChange(
                      startDate,
                    );
                  }
                }
              }),
            ),
            const SizedBox(height: AppSpacing.md),
            FormBuilderDateTimePicker(
              name: 'endDate',
              inputType: InputType.date,
              initialValue: endDate,
              firstDate: widget.today.subtract(const Duration(days: 365)),
              lastDate: widget.today.add(const Duration(days: 730)),
              format: DateFormat.yMMMEd(locale),
              decoration: InputDecoration(
                labelText: 'leave.create.end_date'.tr(),
              ),
              validator: validateEnd,
              onChanged: (value) => setState(() {
                if (value != null) {
                  endDate = AppDateRange.dateOnly(value);
                }
              }),
            ),
            if (selected != null && selected.allowHalfDay) ...[
              FormBuilderSwitch(
                name: 'startHalfDay',
                initialValue: false,
                title: Text('leave.create.start_half_day'.tr()),
                decoration: const InputDecoration(border: InputBorder.none),
              ),
              if (isMultiDay)
                FormBuilderSwitch(
                  name: 'endHalfDay',
                  initialValue: false,
                  title: Text('leave.create.end_half_day'.tr()),
                  decoration: const InputDecoration(border: InputBorder.none),
                ),
            ],
            const SizedBox(height: AppSpacing.md),
            AppFormInput(
              name: 'reason',
              label: 'leave.create.reason'.tr(),
              maxLines: 3,
              validator: SessionValidators.reason(),
            ),
            if (selected != null && selected.requiresAttachment) ...[
              const SizedBox(height: AppSpacing.md),
              AppButton(
                label: attachment?.name ?? 'leave.create.attachment'.tr(),
                icon: Icons.attach_file,
                variant: AppButtonVariant.outlined,
                onPressed: handlePick,
              ),
              if (attachmentMissing)
                Padding(
                  padding: const EdgeInsets.only(top: AppSpacing.xs),
                  child: Text(
                    'leave.create.attachment_required'.tr(),
                    style: AppTextStyle.caption.copyWith(color: scheme.error),
                  ),
                ),
            ],
            const SizedBox(height: AppSpacing.lg),
            AppButton(
              label: 'leave.create.submit'.tr(),
              isLoading: widget.isLoading,
              onPressed: handleSubmit,
            ),
          ],
        ),
      ),
    );
  }
}
