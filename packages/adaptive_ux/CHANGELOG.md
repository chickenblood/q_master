# Changelog

## Unreleased

- `AdaptiveApp` gains a default constructor taking `home` (plus `navigatorKey` and `navigatorObservers`) for apps and tests that don't need a router; `AdaptiveApp.router` remains for router-based apps.
- Raised dependency constraints to `cupertino_ui` ^1.1.7,
  `liquid_glass_widgets` ^1.25.2, and `material_ui` ^1.12.0.
- Breaking: platform-dependent `AdaptiveIcons` getters now take a
  `BuildContext` as methods and follow the active theme (Material on web).
- Breaking: removed the app-specific `create`, `timer`, `history`, `sports`,
  `refreshBold`, and `location` icons from `AdaptiveIcons`.

- Fix: `AdaptiveSwitch` on iOS now defaults its active color to the theme's
  primary color instead of the default iOS green.

- Fix: the selected `AdaptiveSegmentedControl` segment on iOS now uses the
  theme's `onPrimary` color for its label and icon.

## 0.1.0

- Initial release of adaptive controls and navigation for Android and iOS.
