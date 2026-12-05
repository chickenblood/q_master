# Adaptive UX

Adaptive UX provides Flutter controls that use Material on Android and
Cupertino and Liquid Glass on iOS.

Unlike some other packages that use unstable native platform integration, this uses pure Flutter code to render Liquid Glass widgets.

## Screenshots

The same adaptive widgets on Android and iOS:

| Android | iOS |
| :---: | :---: |
| ![Adaptive controls on Android](screenshots/android.png) | ![Adaptive controls on iOS](screenshots/ios.png) |

## Features

- Navigation: adaptive scaffolds, app bars, tab bars, and button bars.
- Controls: buttons, menus, sliders, switches, segmented controls, and dialogs.
- Content: text, text fields, list tiles, activity indicators, and icons.

## Requirements

- Flutter 3.50 or newer and Dart 3.13 or newer.
- Android or iOS.

## Installation

Within this repository, add the package as a path dependency:

```yaml
dependencies:
  adaptive_ux:
    path: packages/adaptive_ux
```

Once published, add it to your app with:

```sh
flutter pub add adaptive_ux
```

## Usage

The following example supplies the split Material theme and localizations used
by the adaptive controls. It also supplies a Flutter Material theme for Liquid
Glass widgets. Add `material_ui` and `cupertino_ui` as direct dependencies if
you import them in your app.

```dart
import 'package:adaptive_ux/adaptive_ux.dart';
import 'package:cupertino_ui/cupertino_ui.dart' as cupertino;
import 'package:flutter/material.dart' as flutter;
import 'package:material_ui/material_ui.dart' as material;

void main() => flutter.runApp(const ExampleApp());

class ExampleApp extends flutter.StatelessWidget {
  const ExampleApp({super.key});

  @override
  flutter.Widget build(flutter.BuildContext context) => flutter.MaterialApp(
    localizationsDelegates: const [
      material.GlobalMaterialLocalizations.delegate,
      cupertino.GlobalCupertinoLocalizations.delegate,
    ],
    builder: (context, child) => material.Theme(
      data: material.ThemeData(
        appBarTheme: const material.AppBarTheme(
          backgroundColor: flutter.Color(0xff333333),
        ),
      ),
      child: child!,
    ),
    home: AdaptiveScaffold(
      appBar: const AdaptiveAppBar(title: flutter.Text('Adaptive UX')),
      body: flutter.Center(
        child: AdaptiveTextButton(
          onPressed: () {},
          child: const flutter.Text('Start'),
        ),
      ),
    ),
  );
}
```

Keep the Flutter and split-package themes in sync when changing brightness or
colors, and ensure pushed routes inherit them. The widgets use the active
`material_ui` theme to choose their platform-specific implementation.

For router-based apps, `AdaptiveApp.router` handles this theme setup above the
root navigator and selects a Material or Cupertino app for the platform:

```dart
AdaptiveApp.router(
  routerConfig: router,
  lightTheme: flutterLightTheme,
  darkTheme: flutterDarkTheme,
  materialLightTheme: splitLightTheme,
  materialDarkTheme: splitDarkTheme,
  themeMode: material.ThemeMode.system,
)
```

Provide corresponding Flutter and split Material themes, plus any app-specific
localization delegates and supported locales. Include Flutter localization
delegates when legacy widgets need non-English locales. On iOS and macOS, the
app also updates the system overlay style to match the active brightness.

For the full API, see the generated documentation after the package is
published.

## Used by

- [Q Master](https://github.com/chickenblood/q_master) — an F3 workout companion.

## Development

From this directory, run:

```sh
flutter pub get
flutter analyze
flutter test
```

## Licenses

MIT. See [LICENSE](LICENSE).
