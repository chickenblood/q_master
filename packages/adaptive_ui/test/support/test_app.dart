import 'package:cupertino_ui/cupertino_ui.dart' as cupertino;
// ignore: deprecated_member_use
import 'package:flutter/material.dart' as legacy;
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' as material;

Widget testApp({
  required TargetPlatform platform,
  required Widget child,
  Brightness brightness = Brightness.light,
}) {
  final primary = brightness == Brightness.dark
      ? const Color(0xffdd6644)
      : const Color(0xffaa3322);
  return legacy.MaterialApp(
    theme: legacy.ThemeData(platform: platform, brightness: brightness),
    localizationsDelegates: const [
      material.GlobalMaterialLocalizations.delegate,
      cupertino.GlobalCupertinoLocalizations.delegate,
    ],
    builder: (_, child) => material.Theme(
      data: material.ThemeData(
        platform: platform,
        brightness: brightness,
        colorScheme: material.ColorScheme.fromSeed(
          seedColor: primary,
          brightness: brightness,
        ).copyWith(primary: primary),
        appBarTheme: const material.AppBarTheme(
          backgroundColor: Color(0xff333333),
        ),
      ),
      child: child!,
    ),
    home: child,
  );
}
