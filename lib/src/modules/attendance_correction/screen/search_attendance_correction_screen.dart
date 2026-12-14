import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/config/injection/injection.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_confirmation_dialog.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_empty_content.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_error_screen.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_loading_screen.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_snackbar.dart';
import 'package:hr_mobile/src/core/style/app_spacing.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/attendance_correction/bloc/attendance_correction_bloc.dart';
import 'package:hr_mobile/src/modules/attendance_correction/bloc/attendance_correction_event.dart';
import 'package:hr_mobile/src/modules/attendance_correction/model/attendance_correction_filter_req.dart';
import 'package:hr_mobile/src/modules/attendance_correction/model/attendance_correction_res.dart';
import 'package:hr_mobile/src/modules/attendance_correction/widget/attendance_correction_tile.dart';
import 'package:hr_mobile/src/router/app_route.dart';

/// The employee's correction requests (PRD FR-3.8).
class SearchAttendanceCorrectionScreen extends StatefulWidget {
  const SearchAttendanceCorrectionScreen({super.key});

  @override
  State<SearchAttendanceCorrectionScreen> createState() =>
      _SearchAttendanceCorrectionScreenState();
}

class _SearchAttendanceCorrectionScreenState
    extends State<SearchAttendanceCorrectionScreen> {
  final AttendanceCorrectionBloc bloc = getIt<AttendanceCorrectionBloc>();
  List<AttendanceCorrectionRes> items = const [];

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
    bloc.add(
      AttendanceCorrectionEvent.findByFilter(
        params: AttendanceCorrectionFilterReq(page: 1, pageSize: 100),
      ),
    );
  }

  Future<void> handleCancel(AttendanceCorrectionRes item) async {
    final confirmed = await AppConfirmationDialog.show(
      context,
      title: 'correction.search.cancel_title'.tr(),
      message: 'correction.search.cancel_message'.tr(),
      confirmLabel: 'correction.search.cancel'.tr(),
      cancelLabel: 'common.back'.tr(),
    );
    if (confirmed && mounted) {
      bloc.add(AttendanceCorrectionEvent.cancel(id: item.id));
    }
  }

  Future<void> handleCreate() async {
    final created = await context.push<bool>(
      AppRoute.createAttendanceCorrection.path,
    );
    if (created == true && mounted) {
      handleLoad();
    }
  }

  void handleListener(
    BuildContext context,
    BlocState<dynamic, AttendanceCorrectionEvent> state,
  ) {
    state.whenOrNull(
      success: (data, event) => event.whenOrNull(
        findByFilter: (_) {
          if (data is PaginationResult<AttendanceCorrectionRes>) {
            setState(() => items = data.items);
          }
        },
        cancel: (_) {
          showSuccess(context, 'correction.search.cancelled'.tr());
          handleLoad();
        },
      ),
      error: (error) => showError(context, error.message),
    );
  }

  Widget handleBuilder(
    BuildContext context,
    BlocState<dynamic, AttendanceCorrectionEvent> state,
  ) {
    final isFirstLoad =
        items.isEmpty &&
        (state.isLoading ||
            state ==
                const BlocState<dynamic, AttendanceCorrectionEvent>.initial());
    if (isFirstLoad) {
      return const AppLoadingScreen();
    }
    final error = state.whenOrNull(error: (e) => e);
    if (items.isEmpty && error != null) {
      return AppErrorScreen(
        message: error.message,
        retryLabel: 'common.retry'.tr(),
        onRetry: handleLoad,
      );
    }
    if (items.isEmpty) {
      return AppEmptyContent(message: 'correction.search.empty'.tr());
    }
    return RefreshIndicator(
      onRefresh: () async => handleLoad(),
      child: ListView.separated(
        padding: const EdgeInsets.all(AppSpacing.md),
        itemCount: items.length,
        separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
        itemBuilder: (_, i) => AttendanceCorrectionTile(
          correction: items[i],
          onCancel: () => handleCancel(items[i]),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('correction.search.title'.tr())),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: handleCreate,
        icon: const Icon(Icons.add),
        label: Text('correction.search.new'.tr()),
      ),
      body:
          BlocConsumer<
            AttendanceCorrectionBloc,
            BlocState<dynamic, AttendanceCorrectionEvent>
          >(bloc: bloc, listener: handleListener, builder: handleBuilder),
    );
  }
}
