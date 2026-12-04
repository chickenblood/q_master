import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoColors;
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';
import 'package:material_ui/material_ui.dart';

import 'adaptive_platform_widget.dart';

/// A slider that uses Material or Liquid Glass styling for the active platform.
final class AdaptiveSlider extends StatelessWidget {
  final double value;
  final double min;
  final double max;
  final int? divisions;
  final ValueChanged<double> onChanged;
  final ValueChanged<double>? onChangeStart;
  final ValueChanged<double>? onChangeEnd;
  final String? label;
  final Color? activeColor;
  final Color? inactiveColor;
  final Color? thumbColor;
  final FocusNode? focusNode;
  final bool? autofocus;

  const AdaptiveSlider({
    super.key,

    /// The slider's current value.
    this.value = 0.5,

    /// The smallest value the slider can select.
    this.min = 0.0,

    /// The largest value the slider can select.
    this.max = 1.0,

    /// The number of discrete intervals, or null for a continuous slider.
    this.divisions = 10,

    /// Called when the selected value changes.
    required this.onChanged,

    /// Called when the user begins changing the value.
    this.onChangeStart,

    /// Called when the user finishes changing the value.
    this.onChangeEnd,

    /// Optional text shown above the thumb while it is being moved.
    this.label,

    /// The color of the active portion of the track.
    this.activeColor,

    /// The color of the inactive portion of the track.
    this.inactiveColor,

    /// The slider thumb's color.
    this.thumbColor,

    /// The node used to manage keyboard focus.
    this.focusNode,

    /// Whether the slider should receive focus automatically.
    this.autofocus,
  });

  @override
  Widget build(BuildContext context) => AdaptivePlatformWidget(
    cupertino: (_) => GlassSlider(
      value: value,
      min: min,
      max: max,
      divisions: divisions,
      onChanged: onChanged,
      onChangeStart: onChangeStart,
      onChangeEnd: onChangeEnd,
      label: label,
      activeColor: activeColor ?? Theme.of(context).colorScheme.primary,
      inactiveColor: inactiveColor,
      thumbColor: thumbColor ?? CupertinoColors.white,
      focusNode: focusNode,
      autofocus: autofocus ?? false,
    ),
    material: (_) => Material(
      type: MaterialType.transparency,
      child: Slider(
        value: value,
        min: min,
        max: max,
        divisions: divisions,
        onChanged: onChanged,
        onChangeStart: onChangeStart,
        onChangeEnd: onChangeEnd,
        label: label,
        activeColor: activeColor,
        inactiveColor: inactiveColor,
        thumbColor: thumbColor,
        focusNode: focusNode,
        autofocus: autofocus ?? false,
      ),
    ),
  );
}
