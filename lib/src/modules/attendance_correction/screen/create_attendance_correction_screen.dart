import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/config/injection/injection.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_button.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_form_input.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_snackbar.dart';
import 'package:hr_mobile/src/core/modules/session/widget/session_validators.dart';
import 'package:hr_mobile/src/core/style/app_spacing.dart';
import 'package:hr_mobile/src/core/utils/app_date_range.dart';
import 'package:hr_mobile/src/core/utils/app_format_utils.dart';
import 'package:hr_mobile/src/modules/attendance/enum/attendance_event_type.dart';
import 'package:hr_mobile/src/modules/attendance_correction/bloc/attendance_correction_bloc.dart';
import 'package:hr_mobile/src/modules/attendance_correction/bloc/attendance_correction_event.dart';
import 'package:hr_mobile/src/modules/attendance_correction/model/attendance_correction_create_req.dart';
import 'package:hr_mobile/src/modules/attendance_correction/model/attendance_correction_draft_dto.dart';

/// Asks HR to record a clock event the employee forgot (PRD FR-3.8).
/// Pops `true` once the request is sent.
class CreateAttendanceCorrectionScreen extends StatefulWidget {
  const CreateAttendanceCorrectionScreen({super.key, this.draft, this.today});

  final AttendanceCorrectionDraftDto? draft;
  final DateTime? today;

  @override
  State<CreateAttendanceCorrectionScreen> createState() =>
      _CreateAttendanceCorrectionScreenState();
}

class _CreateAttendanceCorrectionScreenState
    extends State<CreateAttendanceCorrectionScreen> {
  final AttendanceCorrectionBloc bloc = getIt<AttendanceCorrectionBloc>();
  final GlobalKey<FormBuilderState> formKey = GlobalKey<FormBuilderState>();
  late final DateTime today;

  @override
  void initState() {
    super.initState();
    today = AppDateRange.dateOnly(widget.today ?? DateTime.now());
  }

  @override
  void dispose() {
    bloc.close();
    super.dispose();
  }

  void handleSubmit() {
    final form = formKey.currentState;
    if (form == null || !form.saveAndValidate()) {
      return;
    }
    final values = form.instantValue;
    final date = values['workDate'] as DateTime;
    final time = values['time'] as DateTime;
    final type = values['eventType'] as AttendanceEventType;
    bloc.add(
      AttendanceCorrectionEvent.create(
        data: AttendanceCorrectionCreateReq(
          workDate: AppFormatUtils.apiDate(date),
          eventType: type.value,
          requestedAt: DateTime(
            date.year,
            date.month,
            date.day,
            time.hour,
            time.minute,
          ),
          reason: (values['reason'] as String).trim(),
        ),
      ),
    );
  }

  void handleListener(
    BuildContext context,
    BlocState<dynamic, AttendanceCorrectionEvent> state,
  ) {
    state.whenOrNull(
      success: (_, event) => event.whenOrNull(
        create: (_) {
          showSuccess(context, 'correction.create.success'.tr());
          context.pop(true);
        },
      ),
      error: (error) => showError(context, error.message),
    );
  }

  @override
  Widget build(BuildContext context) {
    final draft = widget.draft;
    return Scaffold(
      appBar: AppBar(title: Text('correction.create.title'.tr())),
      body:
          BlocConsumer<
            AttendanceCorrectionBloc,
            BlocState<dynamic, AttendanceCorrectionEvent>
          >(
            bloc: bloc,
            listener: handleListener,
            builder: (context, state) => SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: FormBuilder(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    FormBuilderDateTimePicker(
                      name: 'workDate',
                      inputType: InputType.date,
                      initialValue:
                          draft?.date ??
                          today.subtract(const Duration(days: 1)),
                      firstDate: today.subtract(const Duration(days: 60)),
                      lastDate: today,
                      format: DateFormat.yMMMEd(
                        Localizations.localeOf(context).toLanguageTag(),
                      ),
                      decoration: InputDecoration(
                        labelText: 'correction.create.date'.tr(),
                      ),
                      validator: FormBuilderValidators.required(
                        errorText: 'validation.required'.tr(),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    FormBuilderDropdown<AttendanceEventType>(
                      name: 'eventType',
                      initialValue:
                          draft?.eventType ?? AttendanceEventType.clockIn,
                      decoration: InputDecoration(
                        labelText: 'correction.create.event_type'.tr(),
                      ),
                      items: AttendanceEventType.values
                          .map(
                            (t) => DropdownMenuItem(
                              value: t,
                              child: Text('event_type.${t.value}'.tr()),
                            ),
                          )
                          .toList(),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    FormBuilderDateTimePicker(
                      name: 'time',
                      inputType: InputType.time,
                      format: DateFormat.Hm(
                        Localizations.localeOf(context).toLanguageTag(),
                      ),
                      decoration: InputDecoration(
                        labelText: 'correction.create.time'.tr(),
                      ),
                      validator: FormBuilderValidators.required(
                        errorText: 'validation.required'.tr(),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AppFormInput(
                      name: 'reason',
                      label: 'correction.create.reason'.tr(),
                      maxLines: 3,
                      validator: SessionValidators.reason(),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    AppButton(
                      label: 'correction.create.submit'.tr(),
                      isLoading: state.isLoading,
                      onPressed: handleSubmit,
                    ),
                  ],
                ),
              ),
            ),
          ),
    );
  }
}
