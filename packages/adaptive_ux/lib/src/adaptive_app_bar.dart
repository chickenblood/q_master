import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';
import 'package:material_ui/material_ui.dart';

import 'adaptive_platform_widget.dart';

const _kNavBarHeight = 54.0;

/// A class representing an item in the adaptive app bar.
///
/// Each item has an optional [label], a required [icon], an optional [id],
/// and a required [onPressed] callback.
final class AdaptiveAppBarItem {
  final String? label;
  final Widget icon;
  final Object? id;
  final VoidCallback? onPressed;
  const AdaptiveAppBarItem({
    /// Optional label associated with this item; the current app bars display
    /// its icon only.
    this.label,

    /// The icon displayed for this item.
    required this.icon,

    /// Optional identifier associated with this item; current app bars do not
    /// use it.
    this.id,

    /// Called when the item is selected. A null callback disables it.
    required this.onPressed,
  });
}

/// A class representing an adaptive app bar that works on both Material and
/// Cupertino platforms.
///
/// The app bar can have an optional [title], a list of [leading] items, a list
/// of [actions] items.
/// The bar supports Liquid Glass animations on iOS.
final class AdaptiveAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  final Widget? title;
  final List<AdaptiveAppBarItem> leading;
  final List<AdaptiveAppBarItem> actions;
  final Color? backgroundColor;
  final bool? centerTitle;
  final double? toolbarHeight;
  final PreferredSizeWidget? bottom;

  const AdaptiveAppBar({
    super.key,

    /// The widget displayed as the app bar title.
    this.title,

    /// Items displayed before the title. Only their icons are rendered.
    this.leading = const [],

    /// Items displayed after the title. Only their icons are rendered.
    this.actions = const [],

    /// The app bar's background color.
    this.backgroundColor,

    /// Whether to center the title. On iOS, the default is centered.
    this.centerTitle,

    /// The app bar's toolbar height.
    this.toolbarHeight,

    /// A widget displayed below the toolbar, such as a tab bar.
    this.bottom,
  });

  @override
  Size get preferredSize => Size.fromHeight(
    (toolbarHeight ?? kToolbarHeight) + (bottom?.preferredSize.height ?? 0),
  );

  @override
  Widget build(BuildContext context) => AdaptivePlatformWidget(
    material: (_) {
      final leadingItems = leading
          .map((item) => IconButton(icon: item.icon, onPressed: item.onPressed))
          .toList();
      final actionsItems = actions
          .map((item) => IconButton(icon: item.icon, onPressed: item.onPressed))
          .toList();
      return AppBar(
        title: title,
        leading: leadingItems.isNotEmpty ? Row(children: leadingItems) : null,
        actions: actionsItems,
        backgroundColor: backgroundColor,
        centerTitle: centerTitle,
        toolbarHeight: toolbarHeight,
        bottom: bottom,
        elevation: 0,
      );
    },
    cupertino: (_) {
      final leadingItems = leading
          .map(
            (item) => GlassBarItem.icon(
              icon: item.icon,
              enabled: item.onPressed != null,
              onTap: item.onPressed ?? () {},
            ),
          )
          .toList();
      final actionsItems = actions
          .map(
            (item) => GlassBarItem.icon(
              icon: item.icon,
              enabled: item.onPressed != null,
              onTap: item.onPressed ?? () {},
            ),
          )
          .toList();
      return GlassAppBar.pinned(
        title: title,
        leading: leadingItems,
        actions: actionsItems,
        centerTitle: centerTitle ?? true,
        backgroundColor:
            backgroundColor ?? Theme.of(context).appBarTheme.backgroundColor!,
        toolbarHeight: toolbarHeight ?? _kNavBarHeight,
        bottom: bottom,
      );
    },
  );
}
