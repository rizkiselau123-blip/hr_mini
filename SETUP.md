# Setup HR Mini

## Persyaratan

Proyek memakai Flutter stable dan null safety. Versi SDK/Dart yang dipakai dicatat di `pubspec.yaml` pada bagian `environment`; cek versi lokal dengan `flutter --version`.

## Menyiapkan proyek

```sh
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test --coverage
```

## Signing Android lokal

Buat keystore di mesin lokal melalui Android Studio atau `keytool`. Simpan keystore secara privat, lalu buat `android/key.properties` dengan nilai lokal berikut. Ganti placeholder dengan nilai milik Anda dan jangan commit file ini.

```properties
storeFile=app/upload-keystore.jks
storePassword=ISI_PASSWORD_KEYSTORE_LOKAL
keyPassword=ISI_PASSWORD_KEY_LOKAL
keyAlias=ISI_ALIAS_KEY_LOKAL
```

Tanpa `android/key.properties`, build release memakai debug signing untuk memudahkan build lokal. Sebelum mendistribusikan APK, siapkan keystore rilis dan ganti `nim123456` pada `applicationId` dengan NIM yang sesuai.

Ikon dan splash dapat dibuat setelah gambar tersedia di `assets/icon/app_icon.png` dan `assets/splash/splash_logo.png`:

```sh
dart run flutter_launcher_icons
dart run flutter_native_splash:create
```
