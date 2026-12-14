# HR Mobile (employee app)

Flutter app for employees of the HR SaaS (PRD sections 3.1-3.5, mobile side). It talks to the Go
API in `../backend` and follows the project mobile conventions (`mobile` skill, `MO-*` rules).

## What it does

| Tab / screen | PRD | API |
|---|---|---|
| Sign in: company code + email + password; the code is remembered | 3.9, FR-1.4 | `POST /auth/login`, `/auth/refresh`, `/auth/logout` |
| Forgot password | FR-1.4 | `POST /auth/password/forgot` |
| **Today**: shift, clock in / clock out with GPS, reason prompt when out of range | FR-3.1-3.6 | `POST /attendance/clock-in`, `/attendance/clock-out`, `GET /me/attendance-days` |
| **Attendance**: monthly history with late / early / missing clock-out | FR-3.7, 3.9 | `GET /me/attendance-days` |
| Correction requests: list, cancel, new request (tap a past day) | FR-3.8 | `GET /me/attendance-corrections`, `POST /attendance-corrections`, `POST /attendance-corrections/:id/cancel` |
| **Roster**: own week with shift colours, overnight shifts, holidays, drafts | FR-4.5 | `GET /me/roster` |
| **Leave** (opens from Profile): my balances for the year (entitlement, used, pending, remaining), my requests per month with status chips, month switch, pull-to-refresh | FR-5.2, 5.3 | `GET /me/leave-balances`, `GET /me/leave-requests` |
| New leave request: type picker (active types), dates, half-day on first/last day when the type allows it, reason, PDF/JPG/PNG attachment when the type requires it; days counted by the server are shown after sending | FR-5.1, 5.3 | `GET /leave-types`, `POST /leave-requests` (JSON, or multipart with a `file` part) |
| Leave request detail: dates, per-day breakdown, status, reviewer note, attachment (image preview / save), cancel while pending | FR-5.4 (read), 5.5 | `GET /leave-requests/:id`, `GET /leave-requests/:id/attachment`, `POST /leave-requests/:id/cancel` |
| Leave calendar: my leave of the month grouped by date | FR-5.7 | `GET /leave-calendar` |
| **Overtime** (opens from Profile, next to Leave): this month's approved count and paid time (h:mm), my requests per month with status and source chips, requested vs paid time, month switch, pull-to-refresh | FR-6.1, 6.4 | `GET /me/overtime-requests`, `GET /me/overtime-summary` |
| New overtime: Request (before working) or Claim (after working, checked against attendance) with an explanation of each, date, start/end time (end at or before start = next day, hint shown), reason, company rules hint; the server's rounded paid time is shown after sending | FR-6.1, 6.3 | `GET /overtime-rules`, `POST /overtime-requests` |
| Overtime detail: date, times, requested / paid / verified minutes, status, reviewer note, cancel while pending | FR-6.2 (read), 6.1 | `GET /overtime-requests/:id`, `POST /overtime-requests/:id/cancel` |
| **Profile**: details, edit phone/address, change password, sign out | FR-2.5, FR-1.4 | `GET/PATCH /me/profile`, `POST /auth/password/change` |
| **Notifications** (bell with unread badge on Today and Profile; no 5th tab): All / Unread, paged list, pull-to-refresh, tap marks read and opens the related screen, mark all as read, count refreshed on app resume and after actions | PRD 3.7 | `GET /notifications`, `GET /notifications/unread-count`, `POST /notifications/:id/read`, `POST /notifications/read-all` |
| **Location consent**: plain-language screen shown once after sign-in (and again when a clock action needs it); the answer is cached per user on the device | PRD 3.7 | `GET /consents/me`, `POST /consents` |
| Push token registration (needs a `PushTokenSource`, see below) | PRD 3.7 | `POST /devices`, `POST /devices/unregister` |

Only accounts linked to an employee record can sign in; admin-only accounts are told to use the web
portal.

## Run

Requires Flutter 3.50 / Dart 3.14 (`sdk: ^3.10.0`). Android builds need the Android SDK (platform 36), Java 17+.

```bash
make get
make generate       # json/freezed/mockito; see "Code generation" below for DI
make run-local      # Android emulator; backend on the host at :8080
```

For an iOS simulator set `API_BASE_URL=http://localhost:8080/api/v1` in `.env.local`.

Flavors: `local`, `sit`, `uat`, `prod` (`lib/main_<flavor>.dart` + `.env.<flavor>`). Android has a
product flavor per environment; iOS schemes per flavor are not set up yet (see gaps).

Demo logins come from `../backend/db/seed/seed_dev.sql` (company code `ACME`).

## Layout

```
lib/
  main.dart, main_<flavor>.dart, app.dart, flavors.dart
  src/config/        dio clients, auth interceptor (token + single refresh), DI, local storage
  src/core/          BlocState, AppError, tokens, UI kit (App*), session + location modules
  src/entity/        API envelope: ApiResponse, PaginationResult, ApiErrorResponse
  src/enum/          app-wide enums
  src/modules/       attendance, attendance_correction, roster, profile,
                     leave, leave_type, leave_balance, leave_calendar,
                     overtime, overtime_rule, overtime_summary, notification (+ core consent, push)
  src/router/        AppRoute + metadata, per-feature routes, redirect
  src/ui/            MainShell (bottom navigation)
assets/translations/ en.json, id.json
```

Flow: widget -> BLoC -> service -> repository -> Dio (MO-ARCH-003).

## Decisions

- **Out-of-range clock-in.** The app does not decide range; the server does (Haversine). When the
  server answers `422 reason`, the app asks for a reason and retries (`AppErrorType.reasonRequired`).
- **Mock location** is sent as reported by the OS (`Position.isMocked`); the tenant policy decides.
- **Device ID** is a random UUID created once per install and kept in secure storage (used for
  device binding when the tenant enables it).
- **Tokens** live in Keychain/Keystore (`flutter_secure_storage`); the company code in shared
  preferences. Concurrent 401s share one refresh because the backend revokes all sessions when a
  used refresh token is replayed.
- **Pagination** mirrors the backend (`page` 1-based, `pageSize`, `items`, `pagination{}`), not the
  0-based `API-LIST` shape in the skill (MO-HTTP-006 deviation; the backend is the contract).
- **Network log** prints method, URL and status only, never headers or bodies, and never in prod.
- **"Today"** is the device's calendar date; night shifts that cross midnight show on the day they
  start (backend rule).
- **Leave is not a tab.** Five bottom tabs would crowd the bar and Leave is used less than clock-in,
  so it is a button on the Profile tab that opens `searchLeave` (`/search-leave`), with
  `createLeave`, `detailLeave` and `searchLeaveCalendar` pushed on top. All four routes use
  `hr.leave.*`, and `hr.leave` is in `SessionService.employeePermissions`. Approvals stay on the web.
- **Leave module split.** One module per backend resource (`leave` = requests, `leave_type`,
  `leave_balance`, `leave_calendar`), each with its own repository/service/BLoC, so every BLoC keeps
  the shared CRUD event names. The list screen composes the request and balance BLoCs.
- **Leave errors.** The backend answers every leave rule with `VALIDATION_ERROR` (422, field in
  `errors[]`) or `CONFLICT` (409), so `errors.<code>` alone cannot tell them apart.
  `LeaveService.mapCreateError` maps field (and a keyword of the message where one field has several
  rules) to `AppErrorType.leave*` members with their own `errors.leave_*` translations (EN + ID):
  overlap (409), balance changed (409), insufficient balance (`days`), no balance allocated
  (`leaveTypeId`), type unavailable (`leaveTypeId`), attachment required / invalid (`file`), no working
  days / start too early (`startDate`), bad date range (`endDate`), half day not allowed
  (`startHalfDay`/`endHalfDay`). Cancel: 409/403 -> not cancellable. This matches on backend message
  keywords (English), so a reworded backend message falls back to the generic message.
- **Attachments.** Sent as multipart/form-data with an explicit content type (the backend checks it)
  only when a file is picked, JSON otherwise. Downloaded through the authenticated Dio client as
  bytes; images are previewed in a dialog, any file can be saved through the system save dialog.
  There is no in-app PDF viewer (that would need another plugin).
- **Dependency added: `file_picker ^8.1.2`** (resolved 8.3.7). It is the smallest plugin that both picks
  PDFs (image_picker cannot) and saves downloaded bytes (`saveFile`), so no `path_provider` /
  `open_file` were needed. It is wrapped by `LeaveFilePicker`, the only file that imports it.
- **Overtime is not a tab either.** It is a button on the Profile tab, below Leave, that opens
  `searchOvertime` (`/search-overtime`) with `createOvertime` and `detailOvertime` pushed on top. The
  three routes use `hr.overtime.*` and `hr.overtime` is in `SessionService.employeePermissions`.
  Approving or rejecting stays on the web (the app never reads `canDecide` or the approver inbox).
- **Overtime module split.** `overtime` (requests: findByFilter, findByID, create, cancel),
  `overtime_rule` (`GET /overtime-rules`, `findAll`) and `overtime_summary` (`GET /me/overtime-summary`,
  one object, not paged), each with its own repository/service/BLoC. The list composes the request
  and summary BLoCs; the form composes the request and rule BLoCs.
- **Overtime date windows.** The server owns them (`requestAheadDays` / `claimBackDays` are backend
  config and are not exposed by the API). The date picker only applies rough bounds: a request from
  today to +90 days, a claim from -60 days to today (yesterday is preselected for a claim). Anything the
  server refuses comes back as `overtimeDateWindow`.
- **Overtime times.** Start and end are sent as `HH:mm` with `endTime` (the app never sends
  `durationMinutes`). An end at or before the start is the next day (the form shows a hint); an end equal
  to the start is blocked client-side because the server rejects it. The month list filters on
  `startDate`/`endDate` (work dates). The paid time shown after sending is the server's `paidMinutes`.
- **Overtime errors.** Same approach as leave: `OvertimeService.mapCreateError` matches the field plus a
  keyword of the English backend message (`overtime/request.go`, `compute.go`, `service.go`) and maps
  to `AppErrorType.overtime*` with `errors.overtime_*` translations (EN + ID):
  `endTime` -> below minimum ("at least"), rounds to zero ("zero paid"), claim not over ("not over yet"),
  request already over ("already over"); `workDate` -> daily limit, monthly limit, approved leave, outside
  the date window ("older than", "days ahead", "today or later", "in the future"), claim without a
  published shift, without approved clock-in/out, or with nothing worked beyond the shift; `startTime`
  -> overlaps the scheduled shift, claim not within the time attendance verified; 409 "overlap" ->
  overlaps another request. Cancel: 403/409 -> not cancellable. A reworded backend message falls back to
  the generic message.
- **Offline clock-in** (FR-3.10) is not implemented: the clock button needs a connection.

## Notifications, push and location consent (PRD 3.7)

**In-app inbox.** `modules/notification` (repository -> service -> `NotificationBloc`). The bell
(`NotificationBellButton`) sits on the Today header and the Profile app bar and opens
`searchNotification`. The unread count is one shared `ValueListenable` in `NotificationService`; the bell
refreshes it when it appears, when the app resumes and when the inbox closes, and the service updates it
after mark read / mark all.

**Deep links** come from one pure function, `notificationTargetFor(type)` in
`modules/notification/model/notification_target.dart`: `leave.*` -> Leave, `overtime.*` -> Overtime,
`attendance.correction_*` -> correction list, other `attendance.*` -> Attendance tab, `roster.*` -> Roster
tab, `account.*` and unknown types -> no navigation. `NotificationTarget.open(GoRouter)` pushes a screen or
`go`es to a tab. The notification payload only carries the entity id, and the detail routes need a full
object in `extra`, so the target is the module's list screen, not the detail.

**Location consent.** `core/modules/consent`. `locationPolicyVersion` (`2026-12`) and `privacyPolicyUrl`
live in `model/consent_policy.dart`. `LocationConsentGate` wraps `MainShell`: once per sign-in it asks
`ConsentService.check()` (device cache first, then `GET /consents/me`), and opens `createConsent` when no
`location` consent exists. A failed lookup is ignored. When clock in / out answers `403
LOCATION_CONSENT_REQUIRED` the app opens the same screen and retries the clock action after Accept; after
Decline the user sees "Accept the location consent to clock in or out" and stays in the app. The app has no
URL launcher dependency, so the privacy policy address is shown as selectable text.

**Push token registration** (no Firebase dependency). `core/modules/push`:
`PushTokenSource` (abstract: `currentToken()`, `onTokenRefresh`) with the default `NoopPushTokenSource`
registered in DI, and `PushRegistrationService`, started in `main.dart` after the session is restored.
It sends `POST /devices` (`platform` from `Platform.isIOS`; `appVersion` is omitted because
`package_info_plus` is not a dependency) after sign-in and on every token refresh, and calls `POST
/devices/unregister` before sign-out (a `SessionService` sign-out hook, so the request is still
authorized). Every failure is swallowed so push never breaks sign-in or sign-out. With the no-op source
nothing is sent.

### Plugging in firebase_messaging

Not done in this repo (no Firebase project, no `google-services.json`). To add it:

1. Add `firebase_core` and `firebase_messaging` to `pubspec.yaml` (needs approval, MO-CLEAN-003) and
   run `flutter pub get`.
2. Create the Firebase project and register the apps (Android package of each flavor, iOS bundle id).
   Put `google-services.json` in `android/app/` (or `android/app/src/<flavor>/`) and
   `GoogleService-Info.plist` in `ios/Runner/`; add the `com.google.gms.google-services` Gradle plugin and,
   on iOS, enable Push Notifications + Background Modes (remote notifications) and upload the APNs key to
   Firebase. Run `flutterfire configure` or call `Firebase.initializeApp()` in `runMain()`.
3. Implement the source and register it instead of the no-op (remove `@Singleton(as: PushTokenSource)` from
   `NoopPushTokenSource` and its line in `injection.config.dart`, then add the new class the same way):

   ```dart
   @Singleton(as: PushTokenSource)
   class FirebasePushTokenSource implements PushTokenSource {
     @override
     Future<String?> currentToken() async {
       await FirebaseMessaging.instance.requestPermission();
       return FirebaseMessaging.instance.getToken();
     }

     @override
     Stream<String> get onTokenRefresh => FirebaseMessaging.instance.onTokenRefresh;
   }
   ```

4. Tap to open: in `runMain()` after the router exists, send the message `type` through the same mapper:

   ```dart
   void openFromPush(RemoteMessage message) {
     final target = notificationTargetFor(message.data['type'] as String?);
     target?.open(getIt<AppRouter>().router);
   }
   FirebaseMessaging.onMessageOpenedApp.listen(openFromPush);
   final initial = await FirebaseMessaging.instance.getInitialMessage();
   if (initial != null) { openFromPush(initial); }
   ```

   The router redirect still applies, so a tap while signed out lands on sign-in. Also refresh the badge
   (`NotificationEvent.findUnreadCount`) from `FirebaseMessaging.onMessage`.

## Quality gate (latest run)

| Check | Result |
|---|---|
| `dart run build_runner build --delete-conflicting-outputs` | succeeded |
| `dart format --output=none --set-exit-if-changed .` | 0 changed |
| `flutter analyze` | no issues |
| `flutter test --test-randomize-ordering-seed=random` | 609 passed |
| Line coverage, leave files (hand-written, no generated code) | **100%** (828 of 828 lines) |
| Line coverage, overtime files (27 hand-written files in `overtime`, `overtime_rule`, `overtime_summary`) | **100%** (609 of 609 lines) |
| Line coverage (hand-written `lib/`, generated files excluded) | **81.8%** (3094 of 3783 lines) - below the 100% gate (QG-COV-001) |
| Native build (APK / iOS) | **not run** - the build machine has no Android SDK and no Xcode |

Covered: every repository, service and BLoC (success + failure), session/token refresh, interceptor,
router redirect, errors, utils, and widget tests for sign-in, the clock screen, all leave screens
(list, form, detail, calendar) and all overtime screens (list, form, detail). Not yet covered: the other screens and UI-kit widgets, flavor/env and
DI wiring, and the geolocator wrapper.

## Known gaps

- Coverage 57% vs 100% required (see above).
- Crashlytics (MO-LOG-002) not wired: no Firebase project yet. Uncaught errors go to `dart:developer` log.
- iOS flavor schemes not created; `flutter run --flavor` works on Android only.
- `faker` is used by `fake()` factories in `lib/` (MO-STRUCT-006) but lives in dev_dependencies
  (MO-CLEAN-003); `depend_on_referenced_packages` is disabled for that reason. Rule conflict to decide.
- Leave: no in-app PDF viewer, no leave-type filter or status filter on the list, no push notification
  when a request is reviewed, and the leave list does not page past 100 requests per month.
- Overtime: approval inbox is web only; no status or source filter on the list, no push notification
  when a request is reviewed, the list does not page past 100 requests per month, the picker date
  bounds are rough (server window not exposed), and the Profile overtime button has no widget test
  (the Profile screen has no tests yet).
- Profile photo upload, invite acceptance in-app and the offline queue are not built. Push delivery needs
  `firebase_messaging` plugged in (see above); token registration and the inbox are built.
- Notifications: tapping opens the module's list, not the individual item; unverified on a device and
  against a real backend.

## Code generation

`make generate` runs `build_runner` for freezed, json_serializable and mockito. The two `injectable_generator`
builders are disabled in `build.yaml` because version 3.1.4 hangs on this project, so
`lib/src/config/injection/injection.config.dart` is not regenerated: add new injectable classes to it by
hand until the generator is fixed. See `store/README.md`.

## Android release

Release signing, Play Store assets and the Play Console checklist are in `store/README.md`.
