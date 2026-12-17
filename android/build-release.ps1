$ErrorActionPreference = 'Stop'

# Run from the repository root. Credentials are read only from this PowerShell
# process environment and are never written to project files.
$required = @('PE_ANDROID_KEYSTORE', 'PE_ANDROID_KEYSTORE_PASSWORD', 'PE_ANDROID_KEY_ALIAS')
foreach ($name in $required) {
    $value = [Environment]::GetEnvironmentVariable($name)
    if ([string]::IsNullOrWhiteSpace($value)) {
        throw "Missing environment variable: $name"
    }
}

$keystore = $env:PE_ANDROID_KEYSTORE
if (-not (Test-Path -LiteralPath $keystore -PathType Leaf)) {
    throw "Release keystore not found: $keystore"
}

$gradle = Join-Path $PSScriptRoot 'gradlew.bat'
if (-not (Test-Path -LiteralPath $gradle -PathType Leaf)) {
    throw "Gradle wrapper not found: $gradle"
}

Write-Host 'Building Parasite Eve HD 1.0.0 Release APK...'
& $gradle -p (Join-Path $PSScriptRoot '.') ':app:assembleRelease' '--no-daemon'
if ($LASTEXITCODE -ne 0) {
    throw "Gradle Release build failed with exit code $LASTEXITCODE"
}

$apk = Join-Path $PSScriptRoot 'app\build\outputs\apk\release\app-release.apk'
if (-not (Test-Path -LiteralPath $apk -PathType Leaf)) {
    throw "Release APK was not created: $apk"
}

$sdk = $env:ANDROID_SDK_ROOT
if ([string]::IsNullOrWhiteSpace($sdk)) { $sdk = $env:ANDROID_HOME }
if ([string]::IsNullOrWhiteSpace($sdk)) {
    throw 'Set ANDROID_SDK_ROOT or ANDROID_HOME to locate apksigner.'
}

$buildTools = Join-Path $sdk 'build-tools'
$apksigner = Get-ChildItem -Path $buildTools -Directory |
    Where-Object { Test-Path (Join-Path $_.FullName 'apksigner.bat') } |
    Sort-Object { [version]$_.Name } -Descending |
    Select-Object -First 1
if (-not $apksigner) {
    throw "apksigner.bat not found under $buildTools. Install Android SDK Build-Tools in Android Studio."
}

$signer = Join-Path $apksigner.FullName 'apksigner.bat'
$aapt = Join-Path $apksigner.FullName 'aapt.exe'
if (-not (Test-Path -LiteralPath $aapt -PathType Leaf)) {
    throw "aapt.exe not found in $($apksigner.FullName). Install Android SDK Build-Tools."
}

Write-Host 'Checking APK package and version metadata...'
$badging = & $aapt dump badging $apk
if ($LASTEXITCODE -ne 0) { throw 'Could not read APK manifest metadata.' }
$packageLine = $badging | Select-String '^package:' | Select-Object -First 1
Write-Host $packageLine.Line
if ($packageLine.Line -notmatch "name='com\.tgw\.parasiteeve'.*versionCode='10000'.*versionName='1\.0\.0'") {
    throw 'APK package/version metadata does not match com.tgw.parasiteeve 1.0.0 (10000).'
}

Write-Host 'Verifying APK signature...'
& $signer verify --verbose --print-certs $apk
if ($LASTEXITCODE -ne 0) {
    throw 'APK signature verification failed.'
}

Write-Host ''
Write-Host 'Release APK:'
Get-Item -LiteralPath $apk | Select-Object FullName, Length, LastWriteTime
Write-Host 'SHA-256:'
Get-FileHash -Algorithm SHA256 -LiteralPath $apk
