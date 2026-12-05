import 'package:adaptive_ux/adaptive_ux.dart' as adaptive;
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' as material;

import '../l10n/l10n.dart';
import 'material_theme.dart' as modern_gloom;
import 'theme.dart' as gloom;

/// Hosts the router, or a single [home] widget, with matching legacy and
/// split-package Gloom themes.
class QMasterApp extends StatelessWidget {
  /// Creates an app that shows [home] in a navigator.
  const QMasterApp({
    super.key,
    required Widget this.home,
    required this.themeMode,
    this.builder,
    this.navigatorKey,
    this.navigatorObservers = const [],
  }) : routerConfig = null;

  /// Creates an app that navigates using [routerConfig].
  const QMasterApp.router({
    super.key,
    required RouterConfig<Object> this.routerConfig,
    required this.themeMode,
    this.builder,
  }) : home = null,
       navigatorKey = null,
       navigatorObservers = const [];

  final Widget? home;
  final RouterConfig<Object>? routerConfig;
  final GlobalKey<NavigatorState>? navigatorKey;
  final List<NavigatorObserver> navigatorObservers;
  final material.ThemeMode themeMode;
  final TransitionBuilder? builder;

  @override
  Widget build(BuildContext context) {
    final lightTheme = gloom.lightTheme();
    final darkTheme = gloom.darkTheme();
    final materialLightTheme = modern_gloom.lightTheme();
    final materialDarkTheme = modern_gloom.darkTheme();
    const title = 'Q Master';
    final router = routerConfig;
    if (router != null) {
      return adaptive.AdaptiveApp.router(
        routerConfig: router,
        lightTheme: lightTheme,
        darkTheme: darkTheme,
        materialLightTheme: materialLightTheme,
        materialDarkTheme: materialDarkTheme,
        themeMode: themeMode,
        title: title,
        localizationsDelegates: L10n.localizationsDelegates,
        supportedLocales: L10n.supportedLocales,
        debugShowCheckedModeBanner: false,
        builder: builder,
      );
    }
    return adaptive.AdaptiveApp(
      home: home,
      navigatorKey: navigatorKey,
      navigatorObservers: navigatorObservers,
      lightTheme: lightTheme,
      darkTheme: darkTheme,
      materialLightTheme: materialLightTheme,
      materialDarkTheme: materialDarkTheme,
      themeMode: themeMode,
      title: title,
      localizationsDelegates: L10n.localizationsDelegates,
      supportedLocales: L10n.supportedLocales,
      debugShowCheckedModeBanner: false,
      builder: builder,
    );
  }
}
