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
import 'package:hr_mobile/src/modules/overtime/enum/overtime_source.dart';
import 'package:hr_mobile/src/modules/overtime/model/overtime_request_create_req.dart';
import 'package:hr_mobile/src/modules/overtime_rule/model/overtime_rule_res.dart';
import 'package:hr_mobile/src/modules/overtime_rule/widget/overtime_rules_hint.dart';

/// The overtime form (PRD FR-6.1): a request is filed before working, a claim
/// after working. The date pickers only apply rough bounds; the server owns
/// the real date window and every rule.
class CreateOvertimeForm extends StatefulWidget {
  const CreateOvertimeForm({
    super.key,
    required this.today,
    required this.isLoading,
    required this.onSubmit,
    this.rule,
  });

  /// Rough picker bound for requests (server: requestAheadDays).
  static const int requestAheadDays = 90;

  /// Rough picker bound for claims (server: claimBackDays).
  static const int claimBackDays = 60;

  final DateTime today;
  final bool isLoading;
  final ValueChanged<OvertimeRequestCreateReq> onSubmit;
  final OvertimeRuleRes? rule;

  @override
  State<CreateOvertimeForm> createState() => _CreateOvertimeFormState();
}

class _CreateOvertimeFormState extends State<CreateOvertimeForm> {
  final GlobalKey<FormBuilderState> formKey = GlobalKey<FormBuilderState>();
  OvertimeSource source = OvertimeSource.request;
  late DateTime workDate = AppDateRange.dateOnly(widget.today);
  DateTime? start;
  DateTime? end;

  bool get isClaim => source == OvertimeSource.claim;

  DateTime get firstDate => isClaim
      ? widget.today.subtract(
          const Duration(days: CreateOvertimeForm.claimBackDays),
        )
      : widget.today;

  DateTime get lastDate => isClaim
      ? widget.today
      : widget.today.add(
          const Duration(days: CreateOvertimeForm.requestAheadDays),
        );

  static int _minutes(DateTime value) => value.hour * 60 + value.minute;

  bool get crossesMidnight {
    final from = start;
    final to = end;
    return from != null && to != null && _minutes(to) <= _minutes(from);
  }

  void handleSource(OvertimeSource value) {
    final date = value == OvertimeSource.claim
        ? AppDateRange.dateOnly(widget.today.subtract(const Duration(days: 1)))
        : AppDateRange.dateOnly(widget.today);
    setState(() {
      source = value;
      workDate = date;
    });
    formKey.currentState?.fields['workDate']?.didChange(date);
  }

  String? validateEnd(DateTime? value) {
    if (value == null) {
      return 'validation.required'.tr();
    }
    final from = start;
    return from != null && _minutes(value) == _minutes(from)
        ? 'overtime.create.end_equals_start'.tr()
        : null;
  }

  void handleSubmit() {
    final form = formKey.currentState;
    if (form == null || !form.saveAndValidate()) {
      return;
    }
    final values = form.instantValue;
    widget.onSubmit(
      OvertimeRequestCreateReq(
        source: source.value,
        workDate: AppFormatUtils.apiDate(values['workDate'] as DateTime),
        startTime: AppFormatUtils.apiTime(values['startTime'] as DateTime),
        endTime: AppFormatUtils.apiTime(values['endTime'] as DateTime),
        reason: (values['reason'] as String).trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final rule = widget.rule;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: FormBuilder(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (rule != null) ...[
              OvertimeRulesHint(rule: rule),
              const SizedBox(height: AppSpacing.md),
            ],
            SegmentedButton<OvertimeSource>(
              segments: [
                ButtonSegment(
                  value: OvertimeSource.request,
                  label: Text('overtime.create.source_request'.tr()),
                ),
                ButtonSegment(
                  value: OvertimeSource.claim,
                  label: Text('overtime.create.source_claim'.tr()),
                ),
              ],
              selected: {source},
              onSelectionChanged: (values) => handleSource(values.first),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              isClaim
                  ? 'overtime.create.source_claim_help'.tr()
                  : 'overtime.create.source_request_help'.tr(),
              style: AppTextStyle.caption.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            FormBuilderDateTimePicker(
              name: 'workDate',
              inputType: InputType.date,
              initialValue: workDate,
              firstDate: firstDate,
              lastDate: lastDate,
              format: DateFormat.yMMMEd(locale),
              decoration: InputDecoration(
                labelText: 'overtime.create.work_date'.tr(),
              ),
              validator: FormBuilderValidators.required(
                errorText: 'validation.required'.tr(),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            FormBuilderDateTimePicker(
              name: 'startTime',
              inputType: InputType.time,
              format: DateFormat.Hm(locale),
              decoration: InputDecoration(
                labelText: 'overtime.create.start_time'.tr(),
              ),
              validator: FormBuilderValidators.required(
                errorText: 'validation.required'.tr(),
              ),
              onChanged: (value) => setState(() => start = value),
            ),
            const SizedBox(height: AppSpacing.md),
            FormBuilderDateTimePicker(
              name: 'endTime',
              inputType: InputType.time,
              format: DateFormat.Hm(locale),
              decoration: InputDecoration(
                labelText: 'overtime.create.end_time'.tr(),
              ),
              validator: validateEnd,
              onChanged: (value) => setState(() => end = value),
            ),
            if (crossesMidnight)
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.xs),
                child: Text(
                  'overtime.create.next_day_hint'.tr(),
                  style: AppTextStyle.caption.copyWith(color: scheme.primary),
                ),
              ),
            const SizedBox(height: AppSpacing.md),
            AppFormInput(
              name: 'reason',
              label: 'overtime.create.reason'.tr(),
              maxLines: 3,
              validator: SessionValidators.reason(),
            ),
            const SizedBox(height: AppSpacing.lg),
            AppButton(
              label: 'overtime.create.submit'.tr(),
              isLoading: widget.isLoading,
              onPressed: handleSubmit,
            ),
          ],
        ),
      ),
    );
  }
}
