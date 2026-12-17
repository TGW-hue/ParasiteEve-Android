# Android Release — Parasite Eve HD 1.0.0

This procedure creates a privately signed ARM64 APK. The Android application
version is `1.0.0` (`versionCode 10000`); the native engine version remains
independent at `0.17.3`.

## 1. Create and preserve the release keystore

Use a private location outside this repository. In PowerShell, run the command
below and enter the passwords when `keytool` prompts. Do not put passwords in
the command line, source files, screenshots, or Git history.

```powershell
keytool -genkeypair -v `
  -keystore "$env:USERPROFILE\Documents\ParasiteEve-HD-release.p12" `
  -storetype PKCS12 `
  -keyalg RSA -keysize 4096 -validity 10000 `
  -alias parasiteeve-release
```

Keep at least two secure backups of the `.p12` file and its passwords. Losing
the signing key prevents publishing updates that Android accepts as updates to
an installation signed with that key. Never upload the keystore to GitHub.

## 2. Configure the current PowerShell session

Use the actual path where the keystore was saved. PowerShell prompts for the
password so it is not embedded in a script or command history:

```powershell
$env:PE_ANDROID_KEYSTORE = "$env:USERPROFILE\Documents\ParasiteEve-HD-release.p12"
$secure = Read-Host 'Keystore password' -AsSecureString
$env:PE_ANDROID_KEYSTORE_PASSWORD = [Net.NetworkCredential]::new('', $secure).Password
$env:PE_ANDROID_KEY_ALIAS = 'parasiteeve-release'
# Only set this if the private-key password differs from the store password:
# $env:PE_ANDROID_KEY_PASSWORD = '...'
```

`ANDROID_SDK_ROOT` or `ANDROID_HOME` must point to the installed Android SDK.
The project requires Android SDK Platform 35 and NDK `28.2.13676358`.

## 3. Build and verify

From the repository root:

```powershell
.\android\build-release.ps1
```

The script builds `:app:assembleRelease`, verifies the APK with Android
`apksigner`, prints the signing certificate details, file size and SHA-256.
The resulting file is:

`android\app\build\outputs\apk\release\app-release.apk`

Do not distribute the APK if the build or signature verification fails.

## 4. Repository safety

The root `.gitignore` excludes local SDK paths, Gradle/CMake outputs, APKs,
keystores, PKCS#12 files, passwords/configuration files and user-owned game
data. Review `git status` before every commit. Never commit original game disc
images, BIOS files, saves, private keys or credentials.

## 5. GitHub publication

Create a **private** repository named `ParasiteEve-Android`. Push this source
repository only after reviewing all third-party notices and confirming that
its contents may be shared with the intended collaborators. A private
repository does not grant rights to redistribute Parasite Eve assets or
third-party code. Do not publish a public APK or source release until the
applicable permissions and license obligations have been resolved.
