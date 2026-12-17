# Parasite Eve HD for Android

<p align="center">
  <img src="Parasite_Eve_HD_icon_512.png" width="160" alt="Parasite Eve HD">
</p>

<p align="center">
  **Experience Parasite Eve on Android.**
</p>

<p align="center">
  <a href="https://github.com/TGW-hue/ParasiteEve-Android/releases/latest">
    <img src="https://img.shields.io/github/v/release/TGW-hue/ParasiteEve-Android?label=Latest%20release" alt="Latest release">
  </a>
  <img src="https://img.shields.io/badge/Platform-Android-brightgreen" alt="Android">
  <img src="https://img.shields.io/badge/Architecture-ARM64-blue" alt="ARM64">
</p>

**Parasite Eve HD** is an Android adaptation of the PC port of Parasite Eve, bringing its enhanced gameplay experience and configuration options to Android devices.

Built around the original game engine and adapted with a native Android application layer, the project aims to make Parasite Eve accessible on modern mobile hardware.

## Features

Parasite Eve HD retains the main features and enhancement options of the PC port, adapted for Android.

- Graphics and rendering configuration.
- Image quality and filtering options.
- Game settings and customization.
- Mod support and configuration.
- Touchscreen controls.
- Physical game controller support.
- Native Android integration.

### Differences from the PC port

The Android version does not currently include:

- Frame interpolation.
- 8× internal resolution option.

These differences are specific to the Android adaptation.

## Android compatibility

| Requirement | Specification |
|---|---|
| Operating system | Android 8.0 or newer |
| Minimum API | 26 |
| Architecture | ARM64 (arm64-v8a) |
| Application | Parasite Eve HD |
| Package ID | `com.tgw.parasiteeve` |

## Download and installation

**Latest stable release: 1.0.0**

[**Download Parasite Eve HD**](https://github.com/TGW-hue/ParasiteEve-Android/releases/latest)

1. Download the APK from the Releases page.
2. Install the application on your Android device.
3. Provide your own legally obtained game data.
4. Launch the game and configure your preferred settings.

The application does not include the original PlayStation game data or disc images.

## Screenshots

Screenshots of the Android version will be added here.

## Technical information

| Component | Details |
|---|---|
| Application version | 1.0.0 |
| Version code | 10000 |
| Internal engine version | 0.17.3 |
| Native architecture | ARM64 |
| Native integration | JNI |
| Platform layer | SDL / PsyZ |
| Languages | C / C++ / Kotlin |

### Building from source

The repository includes the Android application layer, native source code and required third-party dependencies.

Build requirements:

- JDK 21
- Android SDK Platform 35
- Android NDK 28.2.13676358
- Included Gradle Wrapper

For build instructions, signing configuration and development details, see:

- `android/README.md`
- `docs/ANDROID_RELEASE.md`
- `docs/ANDROID_INTEGRATION.md`

## Credits

- **Parasite Eve** — Original game developed by Square.
- **khasinski** — Original PC port and decompilation work.
- **PsyZ** — Engine and platform infrastructure.
- **SDL** — Cross-platform multimedia framework.
- **TGW** — Android adaptation and application integration.

Special thanks to the open-source developers and contributors whose work made this project possible.

## Disclaimer

Parasite Eve HD is an independent fan project and is not affiliated with, endorsed by or associated with Square Enix.

Parasite Eve, its characters, trademarks and original game assets belong to their respective copyright holders.

This repository does not distribute original game assets, disc images or copyrighted game content. Users must provide their own legally obtained game copy.

Third-party components remain subject to their respective licenses and notices. See `LICENSE.md` and `THIRD_PARTY_NOTICES.md` for additional information.

