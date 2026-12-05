import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';
import 'package:material_ui/material_ui.dart';

import 'adaptive_platform_widget.dart';

/// One labeled option displayed by an [AdaptiveSegmentedControl].
final class AdaptiveSegment {
  final String label;
  final Widget? icon;

  const AdaptiveSegment({
    /// The text displayed for this segment.
    required this.label,

    /// An optional icon displayed with the label.
    this.icon,
  });
}

/// A control for selecting one option from a set of [AdaptiveSegment]s.
///
/// Uses Material's segmented button or the iOS Liquid Glass segmented control.
final class AdaptiveSegmentedControl extends StatelessWidget {
  final List<AdaptiveSegment> segments;
  final int selectedIndex;
  final ValueChanged<int> onSegmentSelected;
  final Axis? direction;

  const AdaptiveSegmentedControl({
    super.key,

    /// The available segments.
    required this.segments,

    /// The index of the selected segment.
    this.selectedIndex = 0,

    /// Called with the index when a segment is selected.
    required this.onSegmentSelected,

    /// The axis along which segments are laid out. Defaults to horizontal.
    this.direction,
  });

  @override
  Widget build(BuildContext context) => AdaptivePlatformWidget(
    cupertino: (innerContext) {
      final colors = Theme.of(innerContext).colorScheme;
      return GlassSegmentedControl(
        segments: segments
            .map((e) => GlassSegment(label: e.label, icon: e.icon))
            .toList(),
        selectedIndex: selectedIndex,
        onSegmentSelected: onSegmentSelected,
        indicatorColor: colors.primary,
        selectedTextStyle: TextStyle(color: colors.onPrimary),
        selectedIconColor: colors.onPrimary,
        activeSelectedColor: colors.onPrimary,
        direction: direction ?? Axis.horizontal,
      );
    },
    material: (_) => SegmentedButton<int>(
      showSelectedIcon: false,
      segments: segments
          .asMap()
          .entries
          .map(
            (entry) => ButtonSegment<int>(
              value: entry.key,
              icon: entry.value.icon,
              label: Text(entry.value.label),
            ),
          )
          .toList(),
      selected: {selectedIndex},
      onSelectionChanged: (values) => onSegmentSelected(values.first),
      direction: direction ?? Axis.horizontal,
    ),
  );
}
