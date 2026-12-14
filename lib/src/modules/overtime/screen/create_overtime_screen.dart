import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/config/injection/injection.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_snackbar.dart';
import 'package:hr_mobile/src/core/utils/app_date_range.dart';
import 'package:hr_mobile/src/core/utils/app_format_utils.dart';
import 'package:hr_mobile/src/modules/overtime/bloc/overtime_bloc.dart';
import 'package:hr_mobile/src/modules/overtime/bloc/overtime_event.dart';
import 'package:hr_mobile/src/modules/overtime/model/overtime_request_res.dart';
import 'package:hr_mobile/src/modules/overtime/widget/create_overtime_form.dart';
import 'package:hr_mobile/src/modules/overtime_rule/bloc/overtime_rule_bloc.dart';
import 'package:hr_mobile/src/modules/overtime_rule/bloc/overtime_rule_event.dart';
import 'package:hr_mobile/src/modules/overtime_rule/model/overtime_rule_res.dart';

/// Files overtime (PRD FR-6.1). Pops `true` once it is sent. The company
/// rules load beside the form; if they fail the form still works and the
/// server enforces the rules.
class CreateOvertimeScreen extends StatefulWidget {
  const CreateOvertimeScreen({super.key, this.today});

  final DateTime? today;

  @override
  State<CreateOvertimeScreen> createState() => _CreateOvertimeScreenState();
}

class _CreateOvertimeScreenState extends State<CreateOvertimeScreen> {
  final OvertimeBloc bloc = getIt<OvertimeBloc>();
  final OvertimeRuleBloc ruleBloc = getIt<OvertimeRuleBloc>();
  late final DateTime today;

  @override
  void initState() {
    super.initState();
    today = AppDateRange.dateOnly(widget.today ?? DateTime.now());
    ruleBloc.add(const OvertimeRuleEvent.findAll());
  }

  @override
  void dispose() {
    bloc.close();
    ruleBloc.close();
    super.dispose();
  }

  void handleListener(
    BuildContext context,
    BlocState<dynamic, OvertimeEvent> state,
  ) {
    state.whenOrNull(
      success: (data, event) => event.whenOrNull(
        create: (_) {
          final paid = data is OvertimeRequestRes ? data.paidMinutes : 0;
          showSuccess(
            context,
            'overtime.create.success'.tr(args: [AppFormatUtils.duration(paid)]),
          );
          context.pop(true);
        },
      ),
      error: (error) => showError(context, error.message),
    );
  }

  Widget handleBuilder(
    BuildContext context,
    BlocState<dynamic, OvertimeRuleEvent> ruleState,
  ) {
    final data = ruleState.whenOrNull(success: (data, _) => data);
    return BlocBuilder<OvertimeBloc, BlocState<dynamic, OvertimeEvent>>(
      bloc: bloc,
      builder: (context, state) => CreateOvertimeForm(
        today: today,
        rule: data is OvertimeRuleRes ? data : null,
        isLoading: state.isLoading,
        onSubmit: (data) => bloc.add(OvertimeEvent.create(data: data)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('overtime.create.title'.tr())),
      body: BlocListener<OvertimeBloc, BlocState<dynamic, OvertimeEvent>>(
        bloc: bloc,
        listener: handleListener,
        child:
            BlocBuilder<
              OvertimeRuleBloc,
              BlocState<dynamic, OvertimeRuleEvent>
            >(bloc: ruleBloc, builder: handleBuilder),
      ),
    );
  }
}
