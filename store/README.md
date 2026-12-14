# Google Play release guide (siHR employee app)

Everything the repo can prepare is done. The items under "You must do" need your accounts, secrets
or a toolchain upgrade and are not done.

## Status

| Item                                                                                                                         | State                                                     |
| ---------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------- |
| Launcher icon (legacy + adaptive + Android 13 themed), generated from `../asset/logo`                                        | done                                                      |
| Splash: Android < 12 launch drawable, Android 12+ system splash, iOS launch screen                                           | done                                                      |
| App name `siHR` (flavors: `siHR LOCAL/SIT/UAT`), version `1.0.0+1`                                                           | done                                                      |
| Play Store icon 512x512 and feature graphic 1024x500 (`store/play/`)                                                         | done                                                      |
| Release signing from `android/key.properties`, never debug keys; R8 + resource shrinking                                     | done                                                      |
| Backup disabled (tokens are in the Keystore and cannot be restored on another device)                                        | done                                                      |
| `targetSdk = 36` (Play requirement since 2026-08-31)                                                                         | done and verified in a real release build                 |
| Toolchain upgraded to Flutter 3.50.3, AGP 9.3.1, Gradle 9.5.0, Kotlin 2.4.20, Java 17                                        | done                                                      |
| Release AAB + APK built (`prod` flavor); `aapt2` shows target 36, label `siHR`, version 1.0.0 (1); native libs 16 KB aligned | done (unsigned, see below)                                |
| Listing text EN + ID, data safety and permission answers (`store/listing/`)                                                  | done (review before submitting)                           |
| Phone screenshots                                                                                                            | **not done**: needs a running app on a device or emulator |
| Privacy policy URL, production API URL, upload keystore, Play Console setup                                                  | **you must do**                                           |

## Toolchain (resolved)

Google Play requires target API 36 for new apps and updates (since 2026-08-31) and 16 KB page size
support for updates (from 2027-02-01). The project now builds with Flutter 3.50.3 / Dart 3.14,
Android Gradle Plugin 9.3.1, Gradle 9.5.0, Kotlin 2.4.20 and Java 17, and the packages were upgraded to
current majors. Verified on this Mac with the Android SDK (platform 36, build-tools 36):

- `flutter build appbundle --release --flavor prod -t lib/main_prod.dart` succeeds (57 MB).
- In the release APK: `targetSdkVersion 36`, `application-label siHR`, `versionName 1.0.0`,
  `versionCode 1`; every native library has ELF segment alignment of at least 16 KB
  (`libflutter.so` and `libapp.so` 64 KB; plugin libs 16 KB) and `zipalign -P 16` passes.
- `flutter analyze`, `dart format` and all 463 tests pass.

Not covered by those checks: the app was not run on a device or emulator, and the bundle is unsigned.

Things the upgrade changed that you should know:

- Material widgets now come from `package:material_ui` (Flutter 3.50 deprecated
  `package:flutter/material.dart`), with `flutter_form_builder` 11.
- `dependency injection codegen`: `injectable_generator` 3.1.4 hangs (100% CPU, never finishes) in its
  config builder on this project. Its two builders are disabled in `build.yaml`, so
  `lib/src/config/injection/injection.config.dart` is **not regenerated** (it still compiles and the app
  builds). Adding a new `@injectable` / `@singleton` class needs a manual entry in that file until the
  generator is fixed or replaced (try a newer `injectable_generator`, or `lean_builder`).
- `android/build.gradle` no longer injects `project.ext.flutter` for plugin subprojects (it broke
  AGP 9 / the `jni` plugin); it now matches the Flutter 3.50 template.

## You must do

1. **Decide the application ID before the first upload.** It is `com.b8space.sihr`
   (`android/app/build.gradle`, `namespace` and `applicationId`) and can never change after publishing.
   Pick your real one (for example your company domain reversed) and rename `namespace`, `applicationId`
   and the Kotlin package of `MainActivity`.
2. **Set the production API URL** in `.env.prod` (`API_BASE_URL`, https only). It is currently a
   placeholder. Android blocks plain http in release builds (cleartext is allowed only by the debug manifest).
3. **Create the upload keystore** (keep it and its passwords in a password manager; back it up):

   ```bash
   keytool -genkeypair -v -keystore ~/upload-keystore.jks -storetype PKCS12 \
     -keyalg RSA -keysize 2048 -validity 10000 -alias upload
   # run from the mobile/ folder:
   cp android/key.properties.example android/key.properties   # then edit the paths and passwords
   # (an existing JKS keystore also works; keytool's "proprietary format" warning can be ignored or
   #  fixed with: keytool -importkeystore -srckeystore K.jks -destkeystore K.p12 -deststoretype PKCS12)
   ```

   Use Play App Signing (default for new apps): Google keeps the app signing key, you keep this
   upload key.

4. **Host a privacy policy** and give its URL in Play Console. It must cover: precise location read only
   at clock in/out, employee profile data, retention, who can see it (tenant HR), and deletion requests
   (PRD 3.7, UU PDP / GDPR).
5. **Prepare a reviewer account.** The app needs a company code, email and password. Create a
   dedicated demo tenant on production (not the dev seed users) and enter its credentials under
   App content > App access, with instructions to sign in and a note that clock-in needs a location
   (Play reviewers can use any emulator location; out-of-range clocks wait for approval).
6. **Screenshots**: at least 2 phone screenshots (16:9 to 9:16, 320-3840 px). Take them from a real
   run (sign-in, Today, Attendance, Roster, Leave). Not generated here.

## Build

```bash
cd mobile
flutter build appbundle --release --flavor prod -t lib/main_prod.dart
# output: build/app/outputs/bundle/prodRelease/app-prod-release.aab
```

Bump `version:` in `pubspec.yaml` for every upload (`1.0.0+1`: the number after `+` is the
versionCode and must increase each time). If `android/key.properties` is missing Gradle prints
`WARNING ... UNSIGNED`; Play will reject that file.

Check before uploading:

```bash
# signature
jarsigner -verify -verbose build/app/outputs/bundle/prodRelease/app-prod-release.aab | tail -3
# 16 KB alignment of native libraries (Google's script from developer.android.com/guide/practices/page-sizes)
```

Run the full app once on a physical Android 12+ and an Android 8 device from a release build
(R8 can break reflection-based plugins; the minify rules are in `android/app/proguard-rules.pro`).

## Play Console checklist

- Create app (Free, not a game), default language English; add Indonesian (id).
- Store listing: text from `store/listing/*.md`, icon `store/play/ic_launcher_512.png`, feature graphic
  `store/play/feature_graphic_1024x500.png`, screenshots (above).
- App content: privacy policy URL, App access (reviewer account), Ads (none), Content rating
  questionnaire (utility / productivity, no user-generated public content), Target audience 18+
  (employees), News app (no), Data safety (see `store/listing/data-safety.md`), Government app (no),
  Financial features (no), Health (no).
- Permissions: foreground location only (`ACCESS_FINE_LOCATION`, `ACCESS_COARSE_LOCATION`). No
  background location, so no background-location declaration is needed.
- Start with an Internal testing track, then Closed testing. A **new personal developer account** must
  run a closed test with at least 12 testers for 14 days before it can request production access;
  organization accounts are exempt. Check the current rule in Play Console.
- Release notes (en / id) for 1.0.0 are in `store/listing/release-notes.md`.

## Regenerating the icons

`python3 tool/generate_brand_assets.py` (needs Pillow) rebuilds every launcher icon, splash logo,
iOS icon and the two Play graphics from `../asset/logo`. Replace the files in `asset/logo` and rerun.
