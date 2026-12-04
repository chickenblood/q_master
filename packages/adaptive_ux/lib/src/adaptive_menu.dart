import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';
import 'package:material_ui/material_ui.dart';

import 'adaptive_buttons.dart';
import 'adaptive_text.dart';
import 'adaptive_platform_widget.dart';

/// A class representing a menu item with an icon, an optional label, and a
/// callback.
///
/// Used within an [AdaptiveMenu] or [AdaptiveAccessoryActionItem] to define
/// individual menu options.
final class AdaptiveMenuItem {
  final Widget icon;
  final String title;
  final bool isDestructive;
  final void Function() onPressed;

  const AdaptiveMenuItem({
    /// The icon displayed beside the menu title.
    required this.icon,

    /// The text displayed for this menu option.
    required this.title,

    /// Whether this option represents a destructive action. The iOS menu
    /// styles it as destructive; the Material menu currently uses standard
    /// styling.
    this.isDestructive = false,

    /// Called when this option is selected.
    required this.onPressed,
  });
}

/// Popup menu that adopts iOS or Material native style.
final class AdaptiveMenu extends StatelessWidget {
  final Icon icon;
  final List<AdaptiveMenuItem> menuChildren;

  /// Whether the iOS trigger is drawn as a glass button. When false, only the
  /// bare icon is shown and the glass menu still morphs out of it.
  final bool glassTrigger;

  const AdaptiveMenu({
    super.key,

    /// The icon used to open the menu.
    required this.icon,

    /// The options displayed in the menu.
    required this.menuChildren,

    /// Whether the iOS trigger has a glass button appearance. This has no
    /// effect on Material.
    this.glassTrigger = true,
  });

  List<GlassMenuItem> get _glassItems => [
    ...menuChildren.map(
      (item) => GlassMenuItem(
        title: item.title,
        icon: item.icon,
        isDestructive: item.isDestructive,
        onTap: item.onPressed,
      ),
    ),
  ];

  @override
  Widget build(BuildContext context) => AdaptivePlatformWidget(
    cupertino: (context) => glassTrigger
        ? GlassPullDownButton(menuWidth: 280, icon: icon, items: _glassItems)
        : GlassMenu(
            menuWidth: 280,
            autoAdjustToScreen: true,
            menuPadding: const EdgeInsets.symmetric(horizontal: 12),
            triggerBuilder: (context, toggleMenu) => AdaptiveIconButton(
              icon: icon,
              onPressed: toggleMenu,
            ),
            items: _glassItems,
          ),
    material: (context) => MenuAnchor(
      consumeOutsideTap: true,
      builder: (context, controller, child) => AdaptiveIconButton(
        icon: icon,
        onPressed: () =>
            controller.isOpen ? controller.close() : controller.open(),
      ),
      menuChildren: menuChildren
          .map(
            (item) => MenuItemButton(
              leadingIcon: item.icon,
              onPressed: item.onPressed,
              child: AdaptiveText(
                item.title,
                style: TextTheme.of(context).titleLarge!,
              ),
            ),
          )
          .toList(),
    ),
  );
}
