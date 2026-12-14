import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/config/injection/injection.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/core/error/app_error_type.dart';
import 'package:hr_mobile/src/core/style/app_theme.dart';
import 'package:hr_mobile/src/entity/pagination_meta.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/leave/bloc/leave_bloc.dart';
import 'package:hr_mobile/src/modules/leave/bloc/leave_event.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_request_create_req.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_request_res.dart';
import 'package:hr_mobile/src/modules/leave/screen/create_leave_screen.dart';
import 'package:hr_mobile/src/modules/leave_type/bloc/leave_type_bloc.dart';
import 'package:hr_mobile/src/modules/leave_type/bloc/leave_type_event.dart';
import 'package:hr_mobile/src/modules/leave_type/model/leave_type_filter_req.dart';
import 'package:hr_mobile/src/modules/leave_type/model/leave_type_res.dart';
import 'package:mocktail/mocktail.dart';

class MockLeaveBloc extends MockBloc<LeaveEvent, BlocState<dynamic, LeaveEvent>>
    implements LeaveBloc {}

class MockLeaveTypeBloc
    extends MockBloc<LeaveTypeEvent, BlocState<dynamic, LeaveTypeEvent>>
    implements LeaveTypeBloc {}

typedef _State = BlocState<dynamic, LeaveEvent>;
typedef _TypeState = BlocState<dynamic, LeaveTypeEvent>;

void main() {
  late MockLeaveBloc bloc;
  late MockLeaveTypeBloc typeBloc;
  late StreamController<_State> states;
  late StreamController<_TypeState> typeStates;
  final annual = LeaveTypeRes.fake()..name = 'Annual leave';
  final retired = LeaveTypeRes.fake()
    ..name = 'Retired type'
    ..isActive = false;

  setUpAll(() {
    registerFallbackValue(const LeaveEvent.cancel(id: 'x'));
    registerFallbackValue(
      LeaveTypeEvent.findByFilter(params: LeaveTypeFilterReq()),
    );
  });

  setUp(() {
    bloc = MockLeaveBloc();
    typeBloc = MockLeaveTypeBloc();
    states = StreamController<_State>();
    typeStates = StreamController<_TypeState>();
    whenListen(bloc, states.stream, initialState: const _State.initial());
    whenListen(
      typeBloc,
      typeStates.stream,
      initialState: const _TypeState.initial(),
    );
    getIt.registerSingleton<LeaveBloc>(bloc);
    getIt.registerSingleton<LeaveTypeBloc>(typeBloc);
  });

  tearDown(() async {
    await states.close();
    await typeStates.close();
    await getIt.reset();
  });

  Future<GoRouter> pump(WidgetTester tester) async {
    await tester.binding.setSurfaceSize(const Size(420, 1600));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (context, _) => Scaffold(
            body: TextButton(
              onPressed: () => context.push<bool>('/create'),
              child: const Text('open'),
            ),
          ),
        ),
        GoRoute(
          path: '/create',
          builder: (_, _) => CreateLeaveScreen(today: DateTime(2026, 11, 30)),
        ),
      ],
    );
    await tester.pumpWidget(
      MaterialApp.router(theme: AppTheme.light(), routerConfig: router),
    );
    await tester.tap(find.text('open'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    return router;
  }

  Future<void> loadTypes(WidgetTester tester) async {
    typeStates.add(
      BlocState<PaginationResult<LeaveTypeRes>, LeaveTypeEvent>.success(
        data: PaginationResult(
          items: [annual, retired],
          pagination: PaginationMeta(
            page: 1,
            pageSize: 100,
            totalItems: 2,
            totalPages: 1,
          ),
        ),
        event: LeaveTypeEvent.findByFilter(params: LeaveTypeFilterReq()),
      ),
    );
    await tester.pump();
  }

  group('CreateLeaveScreen', () {
    testWidgets(
      'given [opened], when [first load], then asks for active types',
      (tester) async {
        await pump(tester);

        expect(find.byType(CircularProgressIndicator), findsOneWidget);
        verify(
          () => typeBloc.add(
            any(
              that: isA<LeaveTypeEvent>().having(
                (e) => e.mapOrNull(findByFilter: (f) => f.params.activeOnly),
                'activeOnly',
                true,
              ),
            ),
          ),
        ).called(1);
      },
    );

    testWidgets('given [types failed], when [retry], then reloads types', (
      tester,
    ) async {
      await pump(tester);
      typeStates.add(const _TypeState.error(AppError('no types')));
      await tester.pump();

      expect(find.text('no types'), findsOneWidget);
      await tester.tap(find.text('common.retry'));
      await tester.pump();

      verify(() => typeBloc.add(any())).called(2);
    });

    testWidgets(
      'given [valid form], when [submit], then sends create and on success confirms with days',
      (tester) async {
        final router = await pump(tester);
        await loadTypes(tester);
        await tester.tap(find.byType(DropdownButton<LeaveTypeRes>));
        await tester.pumpAndSettle();
        expect(find.text('Retired type'), findsNothing);
        await tester.tap(find.text('Annual leave').last);
        await tester.pumpAndSettle();
        await tester.enterText(find.byType(TextField).last, 'Family event');

        await tester.ensureVisible(find.text('leave.create.submit'));
        await tester.tap(find.text('leave.create.submit'));
        await tester.pump();

        final req =
            verify(() => bloc.add(captureAny())).captured.single as LeaveEvent;
        final data =
            req.mapOrNull(create: (c) => c.data) as LeaveRequestCreateReq;
        expect(data.leaveTypeId, annual.id);
        expect(data.reason, 'Family event');

        states.add(const _State.loading());
        await tester.pump();
        expect(find.byType(CircularProgressIndicator), findsOneWidget);
        states.add(
          BlocState<LeaveRequestRes, LeaveEvent>.success(
            data: LeaveRequestRes.fake()..days = 1.5,
            event: LeaveEvent.create(data: data),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('leave.create.success'), findsOneWidget);
        expect(find.text('open'), findsOneWidget);
        expect(router.canPop(), isFalse);
      },
    );

    testWidgets(
      'given [backend rejects], when [create fails], then shows the mapped message',
      (tester) async {
        await pump(tester);
        await loadTypes(tester);

        states.add(const _State.error(AppError(AppErrorType.leaveOverlap)));
        await tester.pump();

        expect(find.text('errors.leave_overlap'), findsOneWidget);
      },
    );

    testWidgets(
      'given [other event succeeded], when [listener], then does nothing',
      (tester) async {
        await pump(tester);
        await loadTypes(tester);

        states.add(
          const BlocState<void, LeaveEvent>.success(
            event: LeaveEvent.cancel(id: 'l1'),
          ),
        );
        await tester.pump();

        expect(find.text('leave.create.success'), findsNothing);
      },
    );

    testWidgets(
      'given [created without a payload], when [success], then confirms zero days',
      (tester) async {
        await pump(tester);
        await loadTypes(tester);

        states.add(
          BlocState<void, LeaveEvent>.success(
            event: LeaveEvent.create(data: LeaveRequestCreateReq.fake()),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('leave.create.success'), findsOneWidget);
      },
    );

    testWidgets(
      'given [unexpected type payload], when [loaded], then shows an empty picker',
      (tester) async {
        await pump(tester);

        typeStates.add(
          BlocState<void, LeaveTypeEvent>.success(
            event: LeaveTypeEvent.findByFilter(params: LeaveTypeFilterReq()),
          ),
        );
        await tester.pump();

        expect(find.text('leave.create.submit'), findsOneWidget);
      },
    );
  });
}
