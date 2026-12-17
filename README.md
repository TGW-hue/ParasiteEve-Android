# Parasite Eve HD — Android

Repositorio de trabajo para la aplicación Android **Parasite Eve HD**. Contiene la capa Android TGW y el código nativo compartido, junto con SDL/PsyZ y las dependencias necesarias para compilar el objetivo Android ARM64. No contiene el historial Git del repositorio de PC, cachés de compilación, APKs previas, imágenes de disco, BIOS ni partidas.

## Estado de esta copia

- Base de trabajo: `parasite-eve-pc(6).zip`.
- Identificador Android: `com.tgw.parasiteeve`.
- ABI incluida: `arm64-v8a`.
- Nombre visible: `Parasite Eve HD`.
- `android/README.md` conserva las limitaciones y pruebas pendientes del port. No debe anunciarse como versión final hasta completar las pruebas en dispositivos reales.
- Versión pública de la aplicación Android: **1.0.0** (`versionCode 10000`). La versión interna del motor se mantiene separada en `CMakeLists.txt` (**0.17.3**) y no se modifica.

## Requisitos

- JDK 21.
- Android SDK Platform 35.
- Android NDK `28.2.13676358`.
- Gradle Wrapper incluido en `android/`.
- Conectividad durante la primera compilación para que CMake descargue las dependencias declaradas con FetchContent.

## Compilar APK de depuración

Desde la raíz del repositorio:

**Windows PowerShell**

```powershell
.\android\gradlew.bat -p android :app:assembleDebug --no-daemon
```

**Linux/macOS**

```sh
./android/gradlew -p android :app:assembleDebug --no-daemon
```

La APK se genera en `android/app/build/outputs/apk/debug/app-debug.apk`.

## Compilar APK Release firmada

La compilación Debug no requiere el keystore. Para Release, la configuración bloquea el empaquetado si no se proporciona una firma privada PKCS#12 propia:

- `PE_ANDROID_KEYSTORE`
- `PE_ANDROID_KEYSTORE_PASSWORD`
- `PE_ANDROID_KEY_ALIAS`
- `PE_ANDROID_KEY_PASSWORD` (opcional si la contraseña de la clave es diferente de la del almacén)

Después ejecuta:

```sh
./android/gradlew -p android :app:assembleRelease --no-daemon
```

En Windows usa `android\gradlew.bat`. No subas el keystore, contraseñas ni claves privadas al repositorio.

La guía para generar y verificar la APK Release firmada está en [`docs/ANDROID_RELEASE.md`](docs/ANDROID_RELEASE.md). En Windows puede ejecutarse `android\build-release.ps1` desde la raíz del repositorio. La preparación del repositorio privado de GitHub está documentada en [`docs/GITHUB_PRIVATE_REPO.md`](docs/GITHUB_PRIVATE_REPO.md).

## Estructura y límites de autoría

- `android/`: aplicación, manifiesto, recursos, actividades y configuración Android.
- `src/`, `include/`, `mods/`, `localization/`, `platform/`: código compartido del motor y sus integraciones; no significa que TGW reclame autoría sobre todo ese código.
- `third_party/`: dependencias de terceros, incluida PsyZ y SDL. Se conservan sus avisos y licencias aplicables.
- `cmake/`: configuración CMake requerida por el árbol fuente.

Los límites de integración y autoría de la capa Android TGW están documentados en `docs/ANDROID_INTEGRATION.md`. Los archivos del motor contienen código upstream y modificaciones específicas; las modificaciones no transfieren la titularidad del código original.

## Licencias y distribución

Consulta `LICENSE.md` y `THIRD_PARTY_NOTICES.md`. La fuente declara que no se ha seleccionado una licencia open source para el proyecto completo. Parasite Eve y sus marcas pertenecen a sus titulares. Tener un repositorio privado no concede derechos adicionales sobre el juego ni sobre componentes de terceros. Antes de distribuir públicamente una APK o el código, deben resolverse los permisos y obligaciones de licencia correspondientes.
