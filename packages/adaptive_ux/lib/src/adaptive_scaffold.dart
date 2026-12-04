import 'package:flutter/foundation.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';
import 'package:material_ui/material_ui.dart';

import './adaptive_accessory_action_item.dart';
import './adaptive_app_bar.dart';
import 'adaptive_platform_widget.dart';

/// Returns the padding that should be applied to bodies in an adaptive
/// scaffold.
///
/// This may be used as padding for simple widget bodies, but should be used
/// as headers and footers for scrollable content.
final adaptivePadding = defaultTargetPlatform == .iOS
    ? EdgeInsets.only(top: kToolbarHeight, bottom: kTextTabBarHeight)
    : EdgeInsets.zero;

/// A class representing an adaptive scaffold that works on both Material and
/// Cupertino platforms.
///
/// The scaffold can have an optional [appBar], a required [body], and an
/// optional [bottomBar].
final class AdaptiveScaffold extends StatelessWidget {
  final AdaptiveAppBar? appBar;
  final Widget body;
  final Widget? bottomBar;
  final Color? backgroundColor;
  final AdaptiveAccessoryActionItem? floatingActionButton;
  final bool? resizeToAvoidBottomInset;
  final bool? extendBody;

  const AdaptiveScaffold({
    super.key,

    /// The primary content displayed in the scaffold.
    required this.body,

    /// The app bar displayed above the body.
    this.appBar,

    /// A bar displayed along the bottom of the scaffold.
    this.bottomBar,

    /// The scaffold's background color.
    this.backgroundColor,

    /// An action button displayed over the body. Its colors are ignored by the
    /// iOS tab bar.
    this.floatingActionButton,

    /// Whether the body resizes when the keyboard appears.
    this.resizeToAvoidBottomInset,

    /// Whether the body extends behind the bottom bar.
    this.extendBody,
  });

  @override
  Widget build(BuildContext context) {
    return AdaptivePlatformWidget(
      material: (_) => Scaffold(
        appBar: appBar,
        extendBodyBehindAppBar: true,
        extendBody: extendBody ?? true,
        backgroundColor: backgroundColor,
        body: body,
        bottomNavigationBar: bottomBar,
        resizeToAvoidBottomInset: resizeToAvoidBottomInset,
        floatingActionButton: floatingActionButton != null
            ? FloatingActionButton(
                onPressed: () => floatingActionButton!.onPressed(null),
                foregroundColor: floatingActionButton!.foregroundColor,
                backgroundColor: floatingActionButton!.backgroundColor,
                heroTag: floatingActionButton!.id,
                child: floatingActionButton!.icon,
              )
            : null,
      ),
      cupertino: (_) => GlassScaffold(
        backgroundColor: backgroundColor,
        appBar: appBar,
        appBarHeight: kToolbarHeight,
        body: body,
        bottomBar: bottomBar,
        resizeToAvoidBottomInset: resizeToAvoidBottomInset,
        extendBody: extendBody ?? true,
      ),
    );
  }
}
