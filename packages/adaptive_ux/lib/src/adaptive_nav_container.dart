import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';
import 'package:material_ui/material_ui.dart';

import 'adaptive_platform_widget.dart';

/// Container that adopts iOS Liquid Glass or Material native style.
///
/// For use in app bars and floating chrome.
final class AdaptiveNavContainer extends StatelessWidget {
  final double? width;
  final double? height;
  final EdgeInsets? padding;
  final AlignmentGeometry? alignment;
  final EdgeInsetsGeometry? margin;
  final Color? color;
  final Widget? child;

  const AdaptiveNavContainer({
    super.key,

    /// The container's width.
    this.width,

    /// The container's height.
    this.height,

    /// Padding applied to the child.
    this.padding,

    /// How the child is aligned within the container.
    this.alignment,

    /// Empty space around the container.
    this.margin,

    /// The container's background color.
    this.color,

    /// The widget displayed inside the container.
    this.child,
  });

  @override
  Widget build(BuildContext context) => AdaptivePlatformWidget(
    cupertino: (_) => GlassContainer(
      shape: LiquidRoundedRectangle(borderRadius: kToolbarHeight / 2),
      width: width,
      height: height,
      padding: padding,
      alignment: alignment,
      margin: margin,
      color: color,
      child: child,
    ),
    material: (_) => Container(
      width: width,
      height: height,
      padding: padding,
      alignment: alignment,
      margin: margin,
      color: color,
      child: child,
    ),
  );
}
