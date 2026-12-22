# ZoLink

ZoLink is initialized as a Flutter application targeting **Android and iOS** from one shared Dart codebase.

## Requirements

- Flutter stable
- Android SDK for Android builds
- macOS with Xcode for iOS builds

## Generate native platform folders

This repository keeps the initial setup lightweight. Generate the Android and iOS host projects with:

```bash
flutter create --platforms=android,ios --org com.safisafi58 .
flutter pub get
```

## Run

```bash
flutter run
```

## Build Android

```bash
flutter build apk --release
```

## Build iOS

On macOS with Xcode:

```bash
flutter build ios --release
```

A distributable iPhone app requires Apple signing credentials and provisioning. The GitHub Actions workflow in this repository is manual and builds an Android APK artifact.
