import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' as material;
import 'package:q_master/theme/q_master_app.dart';

/// Hosts [home] in Q Master's themed [QMasterApp].
/// Set and reset debugDefaultTargetPlatformOverride in platform-specific tests.
Widget qMasterTestApp({
  required Widget home,
  material.ThemeMode themeMode = material.ThemeMode.light,
  TransitionBuilder? builder,
  GlobalKey<NavigatorState>? navigatorKey,
  List<NavigatorObserver> navigatorObservers = const [],
}) => QMasterApp(
  home: home,
  themeMode: themeMode,
  builder: builder,
  navigatorKey: navigatorKey,
  navigatorObservers: navigatorObservers,
);
