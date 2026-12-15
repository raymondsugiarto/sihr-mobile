import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/config/injection/injection.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_empty_content.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_error_screen.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_loading_screen.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_snackbar.dart';
import 'package:hr_mobile/src/core/style/app_spacing.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/payslip/bloc/payslip_bloc.dart';
import 'package:hr_mobile/src/modules/payslip/bloc/payslip_event.dart';
import 'package:hr_mobile/src/modules/payslip/model/payslip_filter_req.dart';
import 'package:hr_mobile/src/modules/payslip/model/payslip_res.dart';
import 'package:hr_mobile/src/modules/payslip/widget/payslip_tile.dart';
import 'package:hr_mobile/src/router/app_route.dart';
import 'package:material_ui/material_ui.dart';

/// Payslip list, newest first: year filter, infinite scroll, pull to refresh.
/// Tapping a payslip opens its detail.
class SearchPayslipScreen extends StatefulWidget {
  const SearchPayslipScreen({super.key});

  /// Page size of the list.
  static const int pageSize = 20;

  /// How many calendar years back the filter offers, besides the current one.
  static const int yearsBack = 3;

  @override
  State<SearchPayslipScreen> createState() => _SearchPayslipScreenState();
}

class _SearchPayslipScreenState extends State<SearchPayslipScreen> {
  final PayslipBloc bloc = getIt<PayslipBloc>();
  final ScrollController controller = ScrollController();
  final int currentYear = DateTime.now().year;
  List<PayslipRes> items = [];
  int? year;
  bool loaded = false;
  bool hasMore = false;
  bool isLoadingMore = false;
  int page = 1;
  AppError? loadError;

  @override
  void initState() {
    super.initState();
    controller.addListener(handleScroll);
    handleLoad();
  }

  @override
  void dispose() {
    controller.dispose();
    bloc.close();
    super.dispose();
  }

  void handleLoad({int target = 1}) {
    if (target > 1) {
      setState(() => isLoadingMore = true);
    } else {
      isLoadingMore = false;
    }
    bloc.add(
      PayslipEvent.findByFilter(
        params: PayslipFilterReq(
          year: year,
          page: target,
          pageSize: SearchPayslipScreen.pageSize,
        ),
      ),
    );
  }

  void handleScroll() {
    final position = controller.position;
    if (hasMore &&
        !isLoadingMore &&
        position.pixels >= position.maxScrollExtent - AppSpacing.xxl) {
      handleLoad(target: page + 1);
    }
  }

  void handleYear(int? value) {
    if (value == year) {
      return;
    }
    setState(() {
      year = value;
      loaded = false;
      loadError = null;
      items = [];
      hasMore = false;
    });
    handleLoad();
  }

  void handleLoaded(PaginationResult<PayslipRes> data, int target) {
    if (target > 1 && target != page + 1) {
      return;
    }
    setState(() {
      items = target == 1 ? data.items : [...items, ...data.items];
      page = data.pagination.page;
      hasMore = data.pagination.page < data.pagination.totalPages;
      isLoadingMore = false;
      loaded = true;
      loadError = null;
    });
  }

  void handleFailed(AppError error) {
    final inline = isLoadingMore || items.isNotEmpty;
    setState(() {
      isLoadingMore = false;
      loaded = true;
      loadError = inline ? null : error;
    });
    if (inline) {
      showError(context, error.message);
    }
  }

  void handleListener(
    BuildContext context,
    BlocState<dynamic, PayslipEvent> state,
  ) {
    state.whenOrNull(
      success: (data, event) => event.whenOrNull(
        findByFilter: (params) {
          if (params.year == year && data is PaginationResult<PayslipRes>) {
            handleLoaded(data, params.page ?? 1);
          }
        },
      ),
      error: handleFailed,
    );
  }

  Widget handleYearFilter() {
    final years = [
      for (var i = 0; i <= SearchPayslipScreen.yearsBack; i++) currentYear - i,
    ];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        children: [
          for (final value in <int?>[null, ...years]) ...[
            ChoiceChip(
              key: ValueKey('payslip-year-${value ?? 'all'}'),
              label: Text(value == null ? 'payslip.search.all'.tr() : '$value'),
              selected: year == value,
              onSelected: (_) => handleYear(value),
            ),
            const SizedBox(width: AppSpacing.sm),
          ],
        ],
      ),
    );
  }

  Widget handleList() {
    final scheme = Theme.of(context).colorScheme;
    if (items.isEmpty) {
      return LayoutBuilder(
        builder: (context, constraints) => ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            SizedBox(
              height: constraints.maxHeight,
              child: AppEmptyContent(
                icon: Icons.receipt_long_outlined,
                message: year == null
                    ? 'payslip.search.empty'.tr()
                    : 'payslip.search.empty_year'.tr(
                        namedArgs: {'year': '$year'},
                      ),
              ),
            ),
          ],
        ),
      );
    }
    return ListView.separated(
      controller: controller,
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(AppSpacing.md),
      itemCount: items.length + (isLoadingMore ? 1 : 0),
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
      itemBuilder: (context, index) {
        if (index >= items.length) {
          return Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Center(
              child: CircularProgressIndicator(color: scheme.primary),
            ),
          );
        }
        final item = items[index];
        return PayslipTile(
          payslip: item,
          onTap: () =>
              context.push(AppRoute.detailPayslip.path, extra: item.id),
        );
      },
    );
  }

  Widget handleBuilder(
    BuildContext context,
    BlocState<dynamic, PayslipEvent> state,
  ) {
    if (!loaded) {
      return const AppLoadingScreen();
    }
    final error = loadError;
    if (error != null && items.isEmpty) {
      return AppErrorScreen(
        message: error.message,
        retryLabel: 'common.retry'.tr(),
        onRetry: () {
          setState(() {
            loaded = false;
            loadError = null;
          });
          handleLoad();
        },
      );
    }
    return RefreshIndicator(
      onRefresh: () async => handleLoad(),
      child: handleList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('payslip.search.title'.tr())),
      body: Column(
        children: [
          handleYearFilter(),
          Expanded(
            child: BlocConsumer<PayslipBloc, BlocState<dynamic, PayslipEvent>>(
              bloc: bloc,
              listener: handleListener,
              builder: handleBuilder,
            ),
          ),
        ],
      ),
    );
  }
}
