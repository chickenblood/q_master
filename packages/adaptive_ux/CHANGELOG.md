# Changelog

## Unreleased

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
