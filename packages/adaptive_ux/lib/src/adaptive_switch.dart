import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';
import 'package:material_ui/material_ui.dart';

import 'adaptive_platform_widget.dart';

/// A switch that uses Material or Liquid Glass styling for the active platform.
final class AdaptiveSwitch extends StatelessWidget {
  final bool value;
  final Color? activeColor;
  final Color? inactiveColor;
  final FocusNode? focusNode;
  final bool? autofocus;
  final ValueChanged<bool> onChanged;

  const AdaptiveSwitch({
    super.key,

    /// Whether the switch is on.
    required this.value,

    /// The active track tint on Material and active tint on iOS.
    ///
    /// On iOS this defaults to the theme's primary color.
    this.activeColor,

    /// The inactive track tint on Material and inactive tint on iOS.
    this.inactiveColor,

    /// The node used to manage keyboard focus.
    this.focusNode,

    /// Whether the switch should receive focus automatically.
    this.autofocus,

    /// Called when the user toggles the switch.
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) => AdaptivePlatformWidget(
    cupertino: (_) => GlassSwitch(
      value: value,
      onChanged: onChanged,
      activeColor: activeColor ?? Theme.of(context).colorScheme.primary,
      inactiveColor: inactiveColor,
      focusNode: focusNode,
      autofocus: autofocus ?? false,
    ),
    material: (_) => Material(
      type: MaterialType.transparency,
      child: Switch(
        value: value,
        onChanged: onChanged,
        activeTrackColor: activeColor,
        inactiveTrackColor: inactiveColor,
        focusNode: focusNode,
        autofocus: autofocus ?? false,
      ),
    ),
  );
}
