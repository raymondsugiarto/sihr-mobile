import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/config/injection/injection.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/core/error/app_error_type.dart';
import 'package:hr_mobile/src/core/style/app_theme.dart';
import 'package:hr_mobile/src/modules/overtime/bloc/overtime_bloc.dart';
import 'package:hr_mobile/src/modules/overtime/bloc/overtime_event.dart';
import 'package:hr_mobile/src/modules/overtime/model/overtime_request_create_req.dart';
import 'package:hr_mobile/src/modules/overtime/model/overtime_request_res.dart';
import 'package:hr_mobile/src/modules/overtime/screen/create_overtime_screen.dart';
import 'package:hr_mobile/src/modules/overtime_rule/bloc/overtime_rule_bloc.dart';
import 'package:hr_mobile/src/modules/overtime_rule/bloc/overtime_rule_event.dart';
import 'package:hr_mobile/src/modules/overtime_rule/model/overtime_rule_res.dart';
import 'package:mocktail/mocktail.dart';

class MockOvertimeBloc
    extends MockBloc<OvertimeEvent, BlocState<dynamic, OvertimeEvent>>
    implements OvertimeBloc {}

class MockOvertimeRuleBloc
    extends MockBloc<OvertimeRuleEvent, BlocState<dynamic, OvertimeRuleEvent>>
    implements OvertimeRuleBloc {}

typedef _State = BlocState<dynamic, OvertimeEvent>;
typedef _RuleState = BlocState<dynamic, OvertimeRuleEvent>;

void main() {
  late MockOvertimeBloc bloc;
  late MockOvertimeRuleBloc ruleBloc;
  late StreamController<_State> states;
  late StreamController<_RuleState> ruleStates;

  setUpAll(() {
    registerFallbackValue(const OvertimeEvent.cancel(id: 'x'));
    registerFallbackValue(const OvertimeRuleEvent.findAll());
  });

  setUp(() {
    bloc = MockOvertimeBloc();
    ruleBloc = MockOvertimeRuleBloc();
    states = StreamController<_State>();
    ruleStates = StreamController<_RuleState>();
    whenListen(bloc, states.stream, initialState: const _State.initial());
    whenListen(
      ruleBloc,
      ruleStates.stream,
      initialState: const _RuleState.initial(),
    );
    getIt.registerSingleton<OvertimeBloc>(bloc);
    getIt.registerSingleton<OvertimeRuleBloc>(ruleBloc);
  });

  tearDown(() async {
    await states.close();
    await ruleStates.close();
    await getIt.reset();
  });

  Future<GoRouter> pump(WidgetTester tester) async {
    await tester.binding.setSurfaceSize(const Size(420, 1800));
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
          builder: (_, _) =>
              CreateOvertimeScreen(today: DateTime(2026, 11, 30)),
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

  void setField(WidgetTester tester, String name, DateTime value) {
    tester
        .state<FormBuilderState>(find.byType(FormBuilder))
        .fields[name]!
        .didChange(value);
  }

  Future<OvertimeRequestCreateReq> fillAndSubmit(WidgetTester tester) async {
    setField(tester, 'startTime', DateTime(2026, 11, 30, 18));
    setField(tester, 'endTime', DateTime(2026, 11, 30, 20, 10));
    await tester.pump();
    await tester.enterText(find.byType(TextField).last, 'Month end close');
    await tester.ensureVisible(find.text('overtime.create.submit'));
    await tester.tap(find.text('overtime.create.submit'));
    await tester.pump();
    final event =
        verify(() => bloc.add(captureAny())).captured.single as OvertimeEvent;
    return event.mapOrNull(create: (c) => c.data)!;
  }

  group('CreateOvertimeScreen', () {
    testWidgets('given [opened], when [first load], then asks for the rules', (
      tester,
    ) async {
      await pump(tester);

      verify(() => ruleBloc.add(const OvertimeRuleEvent.findAll())).called(1);
      expect(find.text('overtime.create.submit'), findsOneWidget);
      expect(find.text('overtime.rules.title'), findsNothing);
    });

    testWidgets(
      'given [rules loaded], when [shown], then shows the rules hint',
      (tester) async {
        await pump(tester);

        ruleStates.add(
          BlocState<OvertimeRuleRes, OvertimeRuleEvent>.success(
            data: OvertimeRuleRes.fake(),
            event: const OvertimeRuleEvent.findAll(),
          ),
        );
        await tester.pump();
        await tester.pump();

        expect(find.text('overtime.rules.title'), findsOneWidget);
      },
    );

    testWidgets(
      'given [rules failed], when [shown], then the form still works without a hint',
      (tester) async {
        await pump(tester);

        ruleStates.add(const _RuleState.error(AppError('no rules')));
        await tester.pump();

        expect(find.text('overtime.create.submit'), findsOneWidget);
        expect(find.text('overtime.rules.title'), findsNothing);
      },
    );

    testWidgets(
      'given [valid form], when [submit], then sends create and on success confirms the paid time',
      (tester) async {
        final router = await pump(tester);

        final data = await fillAndSubmit(tester);

        expect(data.source, 'request');
        expect(data.workDate, '2026-11-30');
        expect(data.startTime, '18:00');
        expect(data.endTime, '20:10');
        states.add(const _State.loading());
        await tester.pump();
        expect(find.byType(CircularProgressIndicator), findsOneWidget);
        states.add(
          BlocState<OvertimeRequestRes, OvertimeEvent>.success(
            data: OvertimeRequestRes.fake()..paidMinutes = 120,
            event: OvertimeEvent.create(data: data),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('overtime.create.success'), findsOneWidget);
        expect(find.text('open'), findsOneWidget);
        expect(router.canPop(), isFalse);
      },
    );

    testWidgets(
      'given [backend rejects], when [create fails], then shows the mapped message',
      (tester) async {
        await pump(tester);

        states.add(
          const _State.error(AppError(AppErrorType.overtimeDailyLimit)),
        );
        await tester.pump();
        await tester.pump();

        expect(find.text('errors.overtime_daily_limit'), findsOneWidget);
      },
    );

    testWidgets(
      'given [other event succeeded], when [listener], then does nothing',
      (tester) async {
        await pump(tester);

        states.add(
          const BlocState<void, OvertimeEvent>.success(
            event: OvertimeEvent.cancel(id: 'o1'),
          ),
        );
        await tester.pump();

        expect(find.text('overtime.create.success'), findsNothing);
      },
    );

    testWidgets(
      'given [created without a payload], when [success], then confirms zero paid time',
      (tester) async {
        await pump(tester);

        states.add(
          BlocState<void, OvertimeEvent>.success(
            event: OvertimeEvent.create(data: OvertimeRequestCreateReq.fake()),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('overtime.create.success'), findsOneWidget);
      },
    );
  });
}
