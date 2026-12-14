import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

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
import 'package:hr_mobile/src/modules/leave/bloc/leave_bloc.dart';
import 'package:hr_mobile/src/modules/leave/bloc/leave_event.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_attachment_dto.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_request_res.dart';
import 'package:hr_mobile/src/modules/leave/screen/detail_leave_screen.dart';
import 'package:mocktail/mocktail.dart';

class MockLeaveBloc extends MockBloc<LeaveEvent, BlocState<dynamic, LeaveEvent>>
    implements LeaveBloc {}

typedef _State = BlocState<dynamic, LeaveEvent>;

/// A 1x1 transparent PNG.
final Uint8List _png = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNkYPhfDwAChwGA60e6kgAAAABJRU5ErkJggg==',
);

void main() {
  late MockLeaveBloc bloc;
  late StreamController<_State> states;
  late List<LeaveAttachmentDto> saved;
  late bool saveResult;

  setUpAll(() => registerFallbackValue(const LeaveEvent.cancel(id: 'x')));

  setUp(() {
    bloc = MockLeaveBloc();
    states = StreamController<_State>();
    saved = [];
    saveResult = true;
    whenListen(bloc, states.stream, initialState: const _State.initial());
    getIt.registerSingleton<LeaveBloc>(bloc);
  });

  tearDown(() async {
    await states.close();
    await getIt.reset();
  });

  Future<GoRouter> pump(WidgetTester tester, LeaveRequestRes request) async {
    await tester.binding.setSurfaceSize(const Size(420, 1600));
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
          builder: (_, _) => DetailLeaveScreen(
            request: request,
            onSaveAttachment: (file) async {
              saved.add(file);
              return saveResult;
            },
          ),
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

  group('DetailLeaveScreen', () {
    testWidgets(
      'given [pending request], when [opened], then loads the full read and shows cancel',
      (tester) async {
        await pump(tester, LeaveRequestRes.fake());

        verify(
          () => bloc.add(
            any(
              that: isA<LeaveEvent>().having(
                (e) => e.mapOrNull(findByID: (f) => f.id),
                'id',
                isNotNull,
              ),
            ),
          ),
        ).called(1);
        expect(find.text('leave.detail.cancel'), findsOneWidget);
        expect(find.text('approval.pending'), findsOneWidget);
        expect(find.text('leave.detail.download'), findsNothing);
      },
    );

    testWidgets(
      'given [full read], when [loaded], then shows breakdown and review note',
      (tester) async {
        final summary = LeaveRequestRes.fake()..breakdown = [];
        await pump(tester, summary);
        expect(find.text('leave.detail.breakdown'), findsNothing);

        await emit(
          tester,
          BlocState<LeaveRequestRes, LeaveEvent>.success(
            data: LeaveRequestRes.fake()
              ..id = summary.id
              ..status = ApprovalStatus.rejected.value
              ..reviewNote = 'Team is short'
              ..cancelNote = 'Changed plans',
            event: LeaveEvent.findByID(id: summary.id),
          ),
        );

        expect(find.text('leave.detail.breakdown'), findsOneWidget);
        expect(find.text('Team is short'), findsOneWidget);
        expect(find.text('Changed plans'), findsOneWidget);
        expect(find.text('approval.rejected'), findsOneWidget);
        expect(find.text('leave.detail.cancel'), findsNothing);
      },
    );

    testWidgets(
      'given [pending], when [cancel confirmed], then cancels and pops true',
      (tester) async {
        final request = LeaveRequestRes.fake();
        final router = await pump(tester, request);

        await tester.tap(find.text('leave.detail.cancel'));
        await tester.pumpAndSettle();
        expect(find.text('leave.detail.cancel_title'), findsOneWidget);
        await tester.tap(find.text('leave.detail.cancel').last);
        await tester.pumpAndSettle();

        verify(() => bloc.add(LeaveEvent.cancel(id: request.id))).called(1);

        await emit(
          tester,
          BlocState<void, LeaveEvent>.success(
            event: LeaveEvent.cancel(id: request.id),
          ),
        );

        expect(find.text('leave.detail.cancelled'), findsOneWidget);
        expect(router.canPop(), isFalse);
      },
    );

    testWidgets('given [cancel dialog], when [back], then does not cancel', (
      tester,
    ) async {
      final request = LeaveRequestRes.fake();
      await pump(tester, request);

      await tester.tap(find.text('leave.detail.cancel'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('common.back'));
      await tester.pumpAndSettle();

      verifyNever(() => bloc.add(LeaveEvent.cancel(id: request.id)));
    });

    testWidgets(
      'given [cancel refused], when [error], then shows the message',
      (tester) async {
        await pump(tester, LeaveRequestRes.fake());

        await emit(
          tester,
          const _State.error(AppError(AppErrorType.leaveNotCancellable)),
        );

        expect(find.text('errors.leave_not_cancellable'), findsOneWidget);
      },
    );

    testWidgets(
      'given [pdf attachment], when [opened], then downloads and saves it',
      (tester) async {
        final request = LeaveRequestRes.fake()
          ..hasAttachment = true
          ..attachmentName = 'certificate.pdf';
        await pump(tester, request);

        await tester.tap(find.text('leave.detail.download'));
        await tester.pump();
        verify(
          () => bloc.add(
            LeaveEvent.downloadAttachment(
              id: request.id,
              name: 'certificate.pdf',
            ),
          ),
        ).called(1);

        await emit(
          tester,
          BlocState<LeaveAttachmentDto, LeaveEvent>.success(
            data: LeaveAttachmentDto.fake(),
            event: LeaveEvent.downloadAttachment(
              id: request.id,
              name: 'certificate.pdf',
            ),
          ),
        );

        expect(saved.single.name, 'certificate.pdf');
        expect(find.text('leave.detail.saved'), findsOneWidget);
      },
    );

    testWidgets(
      'given [pdf attachment], when [save cancelled], then shows no confirmation',
      (tester) async {
        final request = LeaveRequestRes.fake()..hasAttachment = true;
        saveResult = false;
        await pump(tester, request);

        await emit(
          tester,
          BlocState<LeaveAttachmentDto, LeaveEvent>.success(
            data: LeaveAttachmentDto.fake(),
            event: LeaveEvent.downloadAttachment(id: request.id, name: 'a.pdf'),
          ),
        );

        expect(saved, hasLength(1));
        expect(find.text('leave.detail.saved'), findsNothing);
      },
    );

    testWidgets(
      'given [image attachment], when [downloaded], then previews and saves on request',
      (tester) async {
        final request = LeaveRequestRes.fake()..hasAttachment = true;
        await pump(tester, request);

        await emit(
          tester,
          BlocState<LeaveAttachmentDto, LeaveEvent>.success(
            data: LeaveAttachmentDto(name: 'photo.png', bytes: _png),
            event: LeaveEvent.downloadAttachment(
              id: request.id,
              name: 'photo.png',
            ),
          ),
        );

        expect(find.text('photo.png'), findsOneWidget);
        expect(find.byType(Image), findsOneWidget);
        expect(saved, isEmpty);

        await tester.tap(find.text('leave.detail.save'));
        await tester.pumpAndSettle();

        expect(saved.single.name, 'photo.png');
        expect(find.text('leave.detail.saved'), findsOneWidget);
      },
    );

    testWidgets('given [image preview], when [closed], then saves nothing', (
      tester,
    ) async {
      final request = LeaveRequestRes.fake()..hasAttachment = true;
      await pump(tester, request);
      await emit(
        tester,
        BlocState<LeaveAttachmentDto, LeaveEvent>.success(
          data: LeaveAttachmentDto(name: 'photo.png', bytes: _png),
          event: LeaveEvent.downloadAttachment(
            id: request.id,
            name: 'photo.png',
          ),
        ),
      );

      await tester.tap(find.text('leave.detail.close'));
      await tester.pumpAndSettle();

      expect(saved, isEmpty);
      expect(find.text('photo.png'), findsNothing);
    });

    testWidgets(
      'given [broken image], when [previewed], then shows a fallback message',
      (tester) async {
        final request = LeaveRequestRes.fake()..hasAttachment = true;
        await pump(tester, request);

        await emit(
          tester,
          BlocState<LeaveAttachmentDto, LeaveEvent>.success(
            data: LeaveAttachmentDto(
              name: 'photo.jpg',
              bytes: Uint8List.fromList([1, 2, 3]),
            ),
            event: LeaveEvent.downloadAttachment(
              id: request.id,
              name: 'photo.jpg',
            ),
          ),
        );
        await tester.pump();

        expect(find.text('leave.detail.preview_failed'), findsOneWidget);
        tester.takeException();
      },
    );

    testWidgets(
      'given [unexpected payloads], when [success], then keeps the screen as is',
      (tester) async {
        final request = LeaveRequestRes.fake()..hasAttachment = true;
        await pump(tester, request);

        await emit(
          tester,
          BlocState<void, LeaveEvent>.success(
            event: LeaveEvent.findByID(id: request.id),
          ),
        );
        await emit(
          tester,
          BlocState<void, LeaveEvent>.success(
            event: LeaveEvent.downloadAttachment(id: request.id, name: 'a.pdf'),
          ),
        );

        expect(saved, isEmpty);
        expect(find.text('leave.detail.title'), findsOneWidget);
      },
    );
  });
}
