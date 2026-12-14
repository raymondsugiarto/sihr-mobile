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
import 'package:hr_mobile/src/enum/approval_status.dart';
import 'package:hr_mobile/src/modules/overtime/bloc/overtime_bloc.dart';
import 'package:hr_mobile/src/modules/overtime/bloc/overtime_event.dart';
import 'package:hr_mobile/src/modules/overtime/model/overtime_request_res.dart';
import 'package:hr_mobile/src/modules/overtime/screen/detail_overtime_screen.dart';
import 'package:mocktail/mocktail.dart';

class MockOvertimeBloc
    extends MockBloc<OvertimeEvent, BlocState<dynamic, OvertimeEvent>>
    implements OvertimeBloc {}

typedef _State = BlocState<dynamic, OvertimeEvent>;

void main() {
  late MockOvertimeBloc bloc;
  late StreamController<_State> states;

  setUpAll(() => registerFallbackValue(const OvertimeEvent.cancel(id: 'x')));

  setUp(() {
    bloc = MockOvertimeBloc();
    states = StreamController<_State>();
    whenListen(bloc, states.stream, initialState: const _State.initial());
    getIt.registerSingleton<OvertimeBloc>(bloc);
  });

  tearDown(() async {
    await states.close();
    await getIt.reset();
  });

  Future<GoRouter> pump(WidgetTester tester, OvertimeRequestRes request) async {
    await tester.binding.setSurfaceSize(const Size(420, 1800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (context, _) => Scaffold(
            body: TextButton(
              onPressed: () => context.push<bool>('/detail'),
              child: const Text('open'),
            ),
          ),
        ),
        GoRoute(
          path: '/detail',
          builder: (_, _) => DetailOvertimeScreen(request: request),
        ),
      ],
    );
    await tester.pumpWidget(
      MaterialApp.router(theme: AppTheme.light(), routerConfig: router),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    return router;
  }

  Future<void> emit(WidgetTester tester, _State state) async {
    states.add(state);
    await tester.pumpAndSettle();
  }

  group('DetailOvertimeScreen', () {
    testWidgets(
      'given [pending request], when [opened], then loads the full read and shows cancel',
      (tester) async {
        await pump(tester, OvertimeRequestRes.fake());

        verify(
          () => bloc.add(
            any(
              that: isA<OvertimeEvent>().having(
                (e) => e.mapOrNull(findByID: (f) => f.id),
                'id',
                isNotNull,
              ),
            ),
          ),
        ).called(1);
        expect(find.text('overtime.detail.cancel'), findsOneWidget);
        expect(find.text('approval.pending'), findsOneWidget);
        expect(find.text('overtime.detail.requested'), findsOneWidget);
        expect(find.text('overtime.detail.paid'), findsOneWidget);
        expect(find.text('overtime.detail.verified'), findsNothing);
      },
    );

    testWidgets(
      'given [full read of a claim], when [loaded], then shows verified time and notes and hides cancel',
      (tester) async {
        final summary = OvertimeRequestRes.fake();
        await pump(tester, summary);

        await emit(
          tester,
          BlocState<OvertimeRequestRes, OvertimeEvent>.success(
            data: OvertimeRequestRes.fake()
              ..id = summary.id
              ..source = 'claim'
              ..verifiedMinutes = 140
              ..status = ApprovalStatus.rejected.value
              ..canCancel = false
              ..reviewNote = 'Not needed'
              ..cancelNote = 'Changed plans',
            event: OvertimeEvent.findByID(id: summary.id),
          ),
        );

        expect(find.text('overtime.detail.verified'), findsOneWidget);
        expect(find.text('2h 20m'), findsOneWidget);
        expect(find.text('Not needed'), findsOneWidget);
        expect(find.text('Changed plans'), findsOneWidget);
        expect(find.text('approval.rejected'), findsOneWidget);
        expect(find.text('overtime.source.claim'), findsOneWidget);
        expect(find.text('overtime.detail.cancel'), findsNothing);
      },
    );

    testWidgets(
      'given [pending but not cancellable], when [shown], then hides cancel',
      (tester) async {
        await pump(tester, OvertimeRequestRes.fake()..canCancel = false);

        expect(find.text('overtime.detail.cancel'), findsNothing);
      },
    );

    testWidgets(
      'given [pending], when [cancel confirmed], then cancels and pops true',
      (tester) async {
        final request = OvertimeRequestRes.fake();
        final router = await pump(tester, request);

        await tester.tap(find.text('overtime.detail.cancel'));
        await tester.pumpAndSettle();
        expect(find.text('overtime.detail.cancel_title'), findsOneWidget);
        await tester.tap(find.text('overtime.detail.cancel').last);
        await tester.pumpAndSettle();

        verify(() => bloc.add(OvertimeEvent.cancel(id: request.id))).called(1);

        await emit(
          tester,
          BlocState<void, OvertimeEvent>.success(
            event: OvertimeEvent.cancel(id: request.id),
          ),
        );

        expect(find.text('overtime.detail.cancelled'), findsOneWidget);
        expect(router.canPop(), isFalse);
      },
    );

    testWidgets('given [cancel dialog], when [back], then does not cancel', (
      tester,
    ) async {
      final request = OvertimeRequestRes.fake();
      await pump(tester, request);

      await tester.tap(find.text('overtime.detail.cancel'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('common.back'));
      await tester.pumpAndSettle();

      verifyNever(() => bloc.add(OvertimeEvent.cancel(id: request.id)));
    });

    testWidgets(
      'given [cancel refused], when [error], then shows the message',
      (tester) async {
        await pump(tester, OvertimeRequestRes.fake());

        await emit(
          tester,
          const _State.error(AppError(AppErrorType.overtimeNotCancellable)),
        );

        expect(find.text('errors.overtime_not_cancellable'), findsOneWidget);
      },
    );

    testWidgets(
      'given [unexpected payload], when [findByID], then keeps the row',
      (tester) async {
        final request = OvertimeRequestRes.fake();
        await pump(tester, request);

        await emit(
          tester,
          BlocState<void, OvertimeEvent>.success(
            event: OvertimeEvent.findByID(id: request.id),
          ),
        );

        expect(find.text('overtime.detail.cancel'), findsOneWidget);
      },
    );
  });
}
