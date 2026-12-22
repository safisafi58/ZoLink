# ZoLink

ZoLink is an Android application built with Flutter and Dart.

## Requirements

- Flutter stable
- Android SDK for Android builds

## Generate the Android platform folder

This repository keeps the initial setup lightweight. Generate the Android host project with:

```bash
flutter create --platforms=android --org com.safisafi58 .
flutter pub get
```

## Run

```bash
flutter run
```

## Build Android APK

```bash
flutter build apk --release
```

The GitHub Actions workflow is manual-only and builds an Android release APK artifact. The app's application code is written in Dart; Flutter generates the required Android host project during the build.
