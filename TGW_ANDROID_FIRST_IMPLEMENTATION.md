# TGW Parasite Eve Android — first implementation

This patch creates the first TGW-owned Android application layer while retaining the upstream native game engine.

## What changed

- Android application ID and Java namespace are now `com.tgw.parasiteeve`.
- JNI entry points in `src/main/boot/main.c` were renamed to match `GameActivity`'s new package. This is required for native touch controls to continue working.
- The Android launcher was redesigned as a native Java UI using TGW's dark navy / blue visual identity.
- Existing disc import, disc selection, game launch, save import/export and diagnostic report flows are retained.
- App label is `TGW Parasite Eve`; Android version suffix is `-tgw-alpha`.
- Instrumentation package/process references and one source-snapshot test path were updated.

## Ownership boundary

TGW-authored Android layer:
- `android/app/src/main/java/com/tgw/parasiteeve/TgwUi.java`
- `android/app/src/main/java/com/tgw/parasiteeve/LauncherActivity.java` (TGW launcher presentation around retained upstream workflows)
- package/build/manifest integration and matching JNI symbol updates

Upstream game engine and SDL/PsyZ remain third-party components. This patch does not claim authorship of the decompiled game logic.

## Apply

Extract this patch at the repository root, preserving folder paths and allowing overwrite. It is intended for the complete `parasite-eve-pc` checkout.

## Build

From repository root, with JDK 21, Android SDK 35 and NDK 28.2.13676358 installed:

```powershell
.\android\gradlew.bat --stop
.\android\gradlew.bat -p android :app:assembleDebug --no-daemon
```

APK:

`android/app/build/outputs/apk/debug/app-debug.apk`

New application ID: `com.tgw.parasiteeve`. It installs alongside the upstream app rather than replacing it.

## Validation still required

The patch was source-reviewed, but not built in this environment because the Android SDK/NDK are not installed here. After building, test:
- launcher start and dark TGW styling;
- disc import and launch;
- touch controls (JNI package rename is essential);
- physical controller input;
- save import/export and diagnostic report.

Before distributing a derivative APK, obtain the necessary permission/rights and satisfy all applicable upstream and third-party license terms. The upstream project currently does not declare a project-wide open-source license.
