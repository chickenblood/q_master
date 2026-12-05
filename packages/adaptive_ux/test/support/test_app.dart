// ignore: deprecated_member_use
import 'package:flutter/material.dart' as legacy;
import 'package:flutter/widgets.dart';
import 'package:adaptive_ux/adaptive_ux.dart';
import 'package:material_ui/material_ui.dart' as material;

/// Hosts [child] in an [AdaptiveApp] with matching Flutter and split themes.
///
/// Tests must also set `debugDefaultTargetPlatformOverride`, because
/// [AdaptiveApp] chooses its Material or Cupertino host from the platform.
Widget testApp({
  required TargetPlatform platform,
  required Widget child,
  Brightness brightness = Brightness.light,
  bool useMaterial3 = true,
}) {
  final dark = brightness == Brightness.dark;
  final primary = dark ? const Color(0xffdd6644) : const Color(0xffaa3322);
  legacy.ThemeData flutterTheme(Brightness brightness) => legacy.ThemeData(
    platform: platform,
    brightness: brightness,
    useMaterial3: useMaterial3,
  );
  material.ThemeData splitTheme(Brightness brightness) => material.ThemeData(
    platform: platform,
    brightness: brightness,
    useMaterial3: useMaterial3,
    colorScheme: material.ColorScheme.fromSeed(
      seedColor: primary,
      brightness: brightness,
    ).copyWith(primary: primary),
    appBarTheme: const material.AppBarTheme(backgroundColor: Color(0xff333333)),
  );
  return AdaptiveApp(
    home: child,
    lightTheme: flutterTheme(Brightness.light),
    darkTheme: flutterTheme(Brightness.dark),
    materialLightTheme: splitTheme(Brightness.light),
    materialDarkTheme: splitTheme(Brightness.dark),
    themeMode: dark ? material.ThemeMode.dark : material.ThemeMode.light,
  );
}
