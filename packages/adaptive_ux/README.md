# Adaptive UX

Flutter controls and navigation that adapt to Material on Android and
Cupertino and Liquid Glass on iOS. The package supports Android and iOS and
requires Flutter 3.50 or newer.

## Installation

Within this repository, add the package as a path dependency:

```yaml
dependencies:
  adaptive_ux:
    path: packages/adaptive_ux
```

After publication, add it with `flutter pub add adaptive_ux`.

## Usage

Import the public library and use its adaptive widgets:

```dart
import 'package:adaptive_ux/adaptive_ux.dart';
import 'package:flutter/widgets.dart';

Widget startButton(VoidCallback onStart) => AdaptiveTextButton(
  onPressed: onStart,
  child: const Text('Start'),
);
```

The controls use themes from `material_ui` and `cupertino_ui`; the Liquid Glass
controls also use `liquid_glass_widgets`. Supply the appropriate themes and
localizations in the host app. `AdaptiveScaffold`, `AdaptiveAppBar`, and
`AdaptiveTabBar` provide adaptive navigation chrome.

## Development

From this directory, run:

```sh
flutter pub get
flutter analyze
flutter test
```

## License

MIT. See [LICENSE](LICENSE).
