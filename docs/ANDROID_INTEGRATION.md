# Android integration and validation notes

## Ownership boundary

The TGW-authored Android application layer is separate from the original game engine. `TgwUi.java` and the TGW launcher presentation are part of the Android integration. `LauncherActivity.java` also retains/adapts upstream disc, save and diagnostic workflows. `GameActivity.java` is the Android activity/native bridge and must be treated as integrated code, not as a claim of ownership over the native engine. JNI symbol changes in `src/main/boot/main.c` are integration changes within a shared upstream source file.

The game engine, decompiled game logic, PsyZ and SDL remain upstream/third-party components. Do not describe the entire repository as TGW-original code. Preserve all upstream and third-party notices.

## Current source checks

- `CMakeLists.txt` declares `project(parasite-eve-pc VERSION 0.17.3 ...)`.
- `android/app/build.gradle` derives `versionCode` and `versionName` from that CMake version.
- `src/main/boot/settings_overlay.h` contains the Android Settings typography using `DrawTextBold` at `38.0f * s` for the title and setting rows.
- `src/main/boot/main.c` has the closing brace for the preceding event handler before the `Host_Settings` declaration; the previous nested-function syntax error is not present at that location in this snapshot.
- The supplied full ZIP contains a previously built `app-debug.apk` (14,077,954 bytes; archive timestamp 2026-12-17 10:59:16). The current `AndroidManifest.xml` is timestamped 2026-12-17 13:27:46, so that APK predates the current manifest and is not a valid final candidate. It is excluded from this clean source repository.

## Validation still required

This working environment does not have Android SDK/NDK or `adb`, so a fresh APK build and device installation could not be run here. The prior archive contains historical emulator-test notes in `android/README.md`; they are retained as project records, not presented as tests rerun during this cleanup.

A source archive and a successful compile are not proof of full gameplay compatibility. Follow the test guidance in `android/README.md`, then test installation/update signing, launcher, disc import, launch, touch controls, physical controller, settings, Mods, save import/export, diagnostic export, suspend/resume and continuous gameplay on real devices.
