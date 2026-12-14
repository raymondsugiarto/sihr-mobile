import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/config/injection/injection.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_error_screen.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_loading_screen.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_snackbar.dart';
import 'package:hr_mobile/src/core/utils/app_date_range.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/leave/bloc/leave_bloc.dart';
import 'package:hr_mobile/src/modules/leave/bloc/leave_event.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_request_res.dart';
import 'package:hr_mobile/src/modules/leave/widget/create_leave_form.dart';
import 'package:hr_mobile/src/modules/leave/widget/leave_request_tile.dart';
import 'package:hr_mobile/src/modules/leave_type/bloc/leave_type_bloc.dart';
import 'package:hr_mobile/src/modules/leave_type/bloc/leave_type_event.dart';
import 'package:hr_mobile/src/modules/leave_type/model/leave_type_filter_req.dart';
import 'package:hr_mobile/src/modules/leave_type/model/leave_type_res.dart';

/// Applies for leave (PRD FR-5.3). Pops `true` once the request is sent.
class CreateLeaveScreen extends StatefulWidget {
  const CreateLeaveScreen({super.key, this.today});

  final DateTime? today;

  @override
  State<CreateLeaveScreen> createState() => _CreateLeaveScreenState();
}

class _CreateLeaveScreenState extends State<CreateLeaveScreen> {
  final LeaveBloc bloc = getIt<LeaveBloc>();
  final LeaveTypeBloc typeBloc = getIt<LeaveTypeBloc>();
  late final DateTime today;

  @override
  void initState() {
    super.initState();
    today = AppDateRange.dateOnly(widget.today ?? DateTime.now());
    handleLoadTypes();
  }

  @override
  void dispose() {
    bloc.close();
    typeBloc.close();
    super.dispose();
  }

  void handleLoadTypes() {
    typeBloc.add(
      LeaveTypeEvent.findByFilter(
        params: LeaveTypeFilterReq(activeOnly: true, page: 1, pageSize: 100),
      ),
    );
  }

  void handleListener(
    BuildContext context,
    BlocState<dynamic, LeaveEvent> state,
  ) {
    state.whenOrNull(
      success: (data, event) => event.whenOrNull(
        create: (_) {
          final days = data is LeaveRequestRes ? data.days : 0.0;
          showSuccess(
            context,
            'leave.create.success'.tr(args: [LeaveRequestTile.days(days)]),
          );
          context.pop(true);
        },
      ),
      error: (error) => showError(context, error.message),
    );
  }

  Widget handleTypes(
    BuildContext context,
    BlocState<dynamic, LeaveTypeEvent> typeState,
  ) {
    return typeState.maybeWhen(
      success: (data, _) {
        final types = data is PaginationResult<LeaveTypeRes>
            ? data.items.where((t) => t.isActive).toList()
            : <LeaveTypeRes>[];
        return BlocBuilder<LeaveBloc, BlocState<dynamic, LeaveEvent>>(
          bloc: bloc,
          builder: (context, state) => CreateLeaveForm(
            types: types,
            today: today,
            isLoading: state.isLoading,
            onSubmit: (data) => bloc.add(LeaveEvent.create(data: data)),
          ),
        );
      },
      error: (error) => AppErrorScreen(
        message: error.message,
        retryLabel: 'common.retry'.tr(),
        onRetry: handleLoadTypes,
      ),
      orElse: () => const AppLoadingScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('leave.create.title'.tr())),
      body: BlocListener<LeaveBloc, BlocState<dynamic, LeaveEvent>>(
        bloc: bloc,
        listener: handleListener,
        child: BlocBuilder<LeaveTypeBloc, BlocState<dynamic, LeaveTypeEvent>>(
          bloc: typeBloc,
          builder: handleTypes,
        ),
      ),
    );
  }
}
