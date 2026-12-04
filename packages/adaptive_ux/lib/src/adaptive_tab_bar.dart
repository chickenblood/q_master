import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';
import 'package:material_ui/material_ui.dart';

import './adaptive_accessory_action_item.dart';
import 'adaptive_platform_widget.dart';

/// A class representing an item in the adaptive tab bar.
///
/// Each item has an optional [label], a required [icon], and an optional [id].
final class AdaptiveTabItem {
  final String? label;
  final Widget icon;
  final Object? id;
  const AdaptiveTabItem({
    /// Optional text displayed with the tab's icon.
    this.label,

    /// The icon displayed for this tab.
    required this.icon,

    /// Optional identifier associated with this item; current tab bars use
    /// list position instead.
    this.id,
  });
}

/// A tab bar that adapts to the platform (Material or Cupertino).
///
/// Supports auto-minimizing on iOS if a ScrollController is provided.
final class AdaptiveTabBar extends StatefulWidget {
  final List<AdaptiveTabItem> items;
  final int selectedIndex;
  final ValueChanged<int> onTabSelected;
  final bool visible;
  final Color? selectedIconColor;
  final Color? unselectedIconColor;
  final AdaptiveAccessoryActionItem? trailingButton;
  final ScrollController? scrollController;
  final double? iconSize;
  final TextStyle? selectedLabelStyle;
  final TextStyle? unselectedLabelStyle;

  const AdaptiveTabBar({
    super.key,

    /// The tabs displayed in the bar.
    required this.items,

    /// The index of the currently selected tab.
    this.selectedIndex = 0,

    /// Called with the index when a tab is selected.
    required this.onTabSelected,

    /// Whether the bar is visible.
    this.visible = true,

    /// The selected tab's icon color.
    this.selectedIconColor,

    /// The unselected tab icon color. Applied on Material; the iOS bar chooses
    /// its own unselected color.
    this.unselectedIconColor,

    /// The scroll controller used by the iOS bar to minimize while scrolling.
    this.scrollController,

    /// An optional trailing action. Displayed on iOS; not used by Material.
    this.trailingButton,

    /// The size of tab icons.
    this.iconSize,

    /// The text style for the selected tab's label.
    this.selectedLabelStyle,

    /// The text style for unselected tab labels.
    this.unselectedLabelStyle,
  });

  @override
  State<AdaptiveTabBar> createState() => _AdaptiveTabBarState();
}

final class _AdaptiveTabBarState extends State<AdaptiveTabBar> {
  // Handle minimizing the tab bar when scrolling down.
  final _minimizeController = GlassTabBarMinimizeController(
    behavior: .onScrollDown,
  );

  @override
  void dispose() {
    _minimizeController.dispose();
    super.dispose();
  }

  GlassTabBarTrailingButton? _buildTrailingButton(
    AdaptiveAccessoryActionItem? trailingItem, {
    GlassMorphAnchor? anchor,
  }) {
    if (trailingItem == null) return null;

    if (trailingItem.menuItems.isEmpty) {
      return GlassTabBarTrailingButton(
        icon: trailingItem.icon,
        onTap: () => trailingItem.onPressed(anchor),
      );
    } else {
      return GlassTabBarTrailingButton.menu(
        icon: trailingItem.icon,
        menuWidth: 250,
        menuItems: trailingItem.menuItems
            .map(
              (e) => GlassMenuItem(
                icon: e.icon,
                title: e.title,
                onTap: e.onPressed,
                isDestructive: e.isDestructive,
              ),
            )
            .toList(),
      );
    }
  }

  @override
  Widget build(BuildContext context) => Visibility(
    visible: widget.visible,
    child: AdaptivePlatformWidget(
      material: (_) => BottomNavigationBar(
        items: widget.items
            .map(
              (item) =>
                  BottomNavigationBarItem(icon: item.icon, label: item.label),
            )
            .toList(),
        currentIndex: widget.selectedIndex,
        onTap: widget.onTabSelected,
        selectedItemColor: widget.selectedIconColor,
        unselectedItemColor: widget.unselectedIconColor,
        iconSize: widget.iconSize ?? 24.0,
        selectedLabelStyle: widget.selectedLabelStyle,
        unselectedLabelStyle: widget.unselectedLabelStyle,
      ),
      cupertino: (_) => SafeArea(
        bottom: false,
        child: GlassMorphTrigger(
          builder: (innerContext, anchor) => GlassTabBar.minimizable(
            tabs: widget.items
                .map((item) => GlassTab(icon: item.icon, label: item.label))
                .toList(),
            selectedIndex: widget.selectedIndex,
            onTabSelected: widget.onTabSelected,
            selectedIconColor: widget.selectedIconColor,
            iconSize: widget.iconSize,
            selectedLabelStyle: widget.selectedLabelStyle,
            unselectedLabelStyle: widget.unselectedLabelStyle,
            minimizeController: _minimizeController,
            scrollController: widget.scrollController,
            onMinimizedTabTap: _minimizeController.expand,
            trailingButton: _buildTrailingButton(
              widget.trailingButton,
              anchor: anchor,
            ),
          ),
        ),
      ),
    ),
  );
}
