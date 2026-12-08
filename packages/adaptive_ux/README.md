# Adaptive UX

Adaptive UX provides Flutter controls that use Material on Android and
Cupertino and Liquid Glass on iOS.

A modern version of the discontinued [flutter_platform_widgets](https://pub.dev/documentation/flutter_platform_widgets/latest/)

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

`AdaptiveApp` hosts your `home` in a Material app on Android and a Cupertino
app on iOS. It installs the split Material theme (the `ThemeData` from the
standalone `material_ui` package, as opposed to Flutter's built-in Material
theme) and the localizations used by the adaptive controls, and also supplies a
Flutter Material theme for Liquid Glass widgets. Add `material_ui` as a direct
dependency if you import it in your app.

```dart
import 'package:adaptive_ux/adaptive_ux.dart';
import 'package:flutter/material.dart' as flutter;
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' as material;

void main() => runApp(const ExampleApp());

class ExampleApp extends StatelessWidget {
  const ExampleApp({super.key});

  @override
  Widget build(BuildContext context) => AdaptiveApp(
    title: 'Adaptive UX',
    lightTheme: flutter.ThemeData(),
    darkTheme: flutter.ThemeData.dark(),
    materialLightTheme: material.ThemeData(),
    materialDarkTheme: material.ThemeData.dark(),
    themeMode: material.ThemeMode.system,
    home: AdaptiveScaffold(
      appBar: const AdaptiveAppBar(title: Text('Adaptive UX')),
      body: Center(
        child: AdaptiveTextButton(
          onPressed: () {},
          child: const Text('Start'),
        ),
      ),
    ),
  );
}
```

Apps with a router use `AdaptiveApp.router(routerConfig: …)` with the same
theme parameters.

Provide matching Flutter and split Material themes, and keep them in sync when
changing brightness or colors. Add any app-specific localization delegates and
supported locales, and include Flutter localization delegates when legacy
widgets need non-English locales. Routes pushed on the root navigator inherit
both themes. On iOS and macOS, the app also updates the system overlay style to
match the active brightness. The adaptive widgets use the active `material_ui`
theme to choose their platform-specific implementation.

### Padding scaffold content

`adaptivePadding` provides space for the standard app and bottom bars on iOS;
it is zero on other platforms. Use `SafeArea` separately for system insets and
the Material scaffold's body insets. The examples below accept an existing
`bottomBar`, such as an `AdaptiveTabBar`.

For a non-scrollable body, apply the padding around the content:

```dart
Widget fixedScreen(Widget bottomBar) => AdaptiveScaffold(
  appBar: const AdaptiveAppBar(title: Text('Workout')),
  bottomBar: bottomBar,
  body: SafeArea(
    child: Padding(
      padding: adaptivePadding + const EdgeInsets.all(16),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Warm-up'),
          Text('The Thang'),
        ],
      ),
    ),
  ),
);
```

For scrollable content, put the top and bottom spacing inside the scrollable
as headers and footers. This lets the content scroll behind the iOS bars
instead of shrinking the scrollable viewport:

```dart
Widget scrollableScreen(Widget bottomBar) => AdaptiveScaffold(
  appBar: const AdaptiveAppBar(title: Text('Workout')),
  bottomBar: bottomBar,
  body: SafeArea(
    child: CustomScrollView(
      slivers: [
        SliverToBoxAdapter(child: SizedBox(height: adaptivePadding.top)),
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) => Padding(
              padding: const EdgeInsets.all(16),
              child: Text('Exercise ${index + 1}'),
            ),
            childCount: 20,
          ),
        ),
        SliverToBoxAdapter(child: SizedBox(height: adaptivePadding.bottom)),
      ],
    ),
  ),
);
```

These are fixed allowances, not measurements of custom bars. Adjust the
spacing if your app uses different bar sizes or does not show both bars.

## Why two themes?

Flutter is moving Material and Cupertino out of the framework into the
standalone `material_ui` and `cupertino_ui` packages. Adaptive UX is built on
those packages, but `liquid_glass_widgets` still imports the Cupertino
library bundled with Flutter (`package:flutter/cupertino.dart`) rather than
`cupertino_ui`. The two sets of widgets read themes from different libraries,
so an app needs both:

- **Flutter theme:** `ThemeData` from `package:flutter/material.dart`, which
  drives Flutter's own app, text, and Cupertino theming that Liquid Glass and
  other legacy widgets read.
- **Split theme:** `ThemeData` from `package:material_ui`, read by the adaptive
  controls.

Defining only one leaves part of the interface unthemed or inconsistent.

This is a transitional requirement. Once `liquid_glass_widgets` depends fully on
`cupertino_ui`, the Flutter theme will no longer be needed and a single
`material_ui` theme will suffice.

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
