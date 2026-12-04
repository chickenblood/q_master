import 'package:flutter/widgets.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';

import 'adaptive_menu.dart';

/// A class representing an action button with an icon and a callback.
///
/// Used for a GlassTabBarTrailingButton on iOS and a FloatingActionButton on
/// Android.
/// The colors will be ignored on iOS as the trailing button will use the style
/// of the tab bar.
final class AdaptiveAccessoryActionItem {
  static void _noOp(GlassMorphAnchor? _) {}

  final Widget icon;
  final List<AdaptiveMenuItem> menuItems;
  // GlassMorphAnchor is used for the iOS trailing button tap callback.
  final Function(GlassMorphAnchor? glassAnchor) onPressed;
  final Object? id;
  final Color? foregroundColor;
  final Color? backgroundColor;

  /// Creates a standard action item with an icon and a callback.
  const AdaptiveAccessoryActionItem({
    /// The icon displayed for this action.
    required this.icon,

    /// Optional identifier used as the Material floating action button's hero
    /// tag.
    this.id,

    /// The icon color on Material. Liquid Glass chooses its own foreground
    /// color.
    this.foregroundColor,

    /// The button color on Material. Liquid Glass chooses its own background
    /// color.
    this.backgroundColor,

    /// Called when the action is selected. On iOS, receives the Glass morph
    /// anchor; on Material, the anchor is null.
    required this.onPressed,
  }) : menuItems = const [];

  /// Creates an action item that invokes a menu when tapped.
  const AdaptiveAccessoryActionItem.menu({
    /// The icon displayed for the menu trigger.
    required this.icon,

    /// The menu options shown when the trigger is selected.
    required this.menuItems,

    /// Optional identifier associated with the action.
    this.id,

    /// The icon color on Material. Liquid Glass chooses its own foreground
    /// color.
    this.foregroundColor,

    /// The button color on Material. Liquid Glass chooses its own background
    /// color.
    this.backgroundColor,
  }) : onPressed = _noOp,
       assert(
         menuItems != const <AdaptiveMenuItem>[],
         'Menu items cannot be empty',
       );
}
