# App Remake (Flutter + Material Design 3)

Flutter project for remaking your product on **mobile** (Android / iOS) and **web** (desktop browser).

## What is already installed

| Item | Location / notes |
|------|------------------|
| **Flutter SDK** | `C:\src\flutter` (stable channel) |
| **Material Design 3** | Built into Flutter — `package:flutter/material.dart` |
| **Material Icons** | Enabled via `uses-material-design: true` in `pubspec.yaml` |
| **Project** | This folder — `app_remake` |

You do **not** need a separate “Material 3 library” on pub.dev for the default component set. Flutter 3.16+ uses Material 3 by default (`useMaterial3: true`).

## One-time: add Flutter to PATH (Windows)

1. Open **Settings → System → About → Advanced system settings → Environment Variables**.
2. Under **User variables**, edit **Path** and add: `C:\src\flutter\bin`
3. Restart the terminal / Cursor.

Verify:

```powershell
flutter doctor
```

## Run the Material 3 gallery

**Web (good for desktop UI review):**

```powershell
cd C:\Users\hp\Desktop\Flutter
flutter run -d chrome
```

**Android** (after installing [Android Studio](https://developer.android.com/studio) and the Android SDK):

```powershell
flutter run -d android
```

## Project structure for UI work

```
lib/
  main.dart                          # App entry
  theme/app_theme.dart               # Seed color, light/dark ColorScheme
  screens/material3_gallery_screen.dart  # Component preview catalog
```

Change the brand seed color in `lib/theme/app_theme.dart` (`seedColor`).

## Optional packages (add later if needed)

| Package | When to use |
|---------|-------------|
| [google_fonts](https://pub.dev/packages/google_fonts) | Match Figma typography to Google Fonts |
| [dynamic_color](https://pub.dev/packages/dynamic_color) | Android 12+ wallpaper-based colors |
| [flutter_adaptive_scaffold](https://pub.dev/packages/flutter_adaptive_scaffold) | Breakpoints for phone vs desktop layout |

Install any optional package with:

```powershell
flutter pub add <package_name>
```

## Designer references

- [Material 3 guidelines](https://m3.material.io/)
- [Flutter Material catalog](https://docs.flutter.dev/ui/widgets/material)
- [ThemeData / ColorScheme](https://api.flutter.dev/flutter/material/ThemeData-class.html)

## Doctor status (expected on a new machine)

- **Chrome** — ready for web
- **Android toolchain** — install Android Studio for mobile builds
- **Visual Studio** — only needed if you add **Windows desktop** as a native target (optional; web covers desktop in the browser)
