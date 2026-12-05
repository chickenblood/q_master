import 'package:adaptive_ux/adaptive_ux.dart' as adaptive;
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' as material;

import '../l10n/l10n.dart';
import 'material_theme.dart' as modern_gloom;
import 'theme.dart' as gloom;

/// Hosts the router with matching legacy and split-package Gloom themes.
class QMasterApp extends StatelessWidget {
  const QMasterApp({
    super.key,
    required this.routerConfig,
    required this.themeMode,
    this.builder,
  });

  final RouterConfig<Object> routerConfig;
  final material.ThemeMode themeMode;
  final TransitionBuilder? builder;

  @override
  Widget build(BuildContext context) => adaptive.AdaptiveApp.router(
    routerConfig: routerConfig,
    lightTheme: gloom.lightTheme(),
    darkTheme: gloom.darkTheme(),
    materialLightTheme: modern_gloom.lightTheme(),
    materialDarkTheme: modern_gloom.darkTheme(),
    themeMode: themeMode,
    title: 'Q Master',
    localizationsDelegates: L10n.localizationsDelegates,
    supportedLocales: L10n.supportedLocales,
    debugShowCheckedModeBanner: false,
    builder: builder,
  );
}
