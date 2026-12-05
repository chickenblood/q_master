import 'package:cupertino_ui/cupertino_ui.dart' as cupertino;
import 'package:flutter/foundation.dart';
// ignore: deprecated_member_use
import 'package:flutter/cupertino.dart' as legacy_cupertino;
// ignore: deprecated_member_use
import 'package:flutter/material.dart' as legacy;
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' as material;

/// Hosts a router in a platform-adaptive app with both Flutter and split themes.
///
/// Material is used on web and non-Apple platforms; iOS and macOS use a
/// Cupertino app. Supply matching light and dark themes for both theme
/// families. Both are available to routes pushed on the root navigator.
/// Material apps use Android as the theme platform, including on web.
class AdaptiveApp extends StatefulWidget {
  /// Creates an adaptive app using [routerConfig] for navigation.
  const AdaptiveApp.router({
    super.key,
    required this.routerConfig,
    required this.lightTheme,
    required this.darkTheme,
    required this.materialLightTheme,
    required this.materialDarkTheme,
    this.themeMode = material.ThemeMode.system,
    this.title = '',
    this.localizationsDelegates = const [],
    this.supportedLocales = const [Locale('en', 'US')],
    this.debugShowCheckedModeBanner = true,
    this.builder,
  });

  /// The router configuration used by the app.
  final RouterConfig<Object> routerConfig;

  /// The Flutter Material theme used in light mode.
  final legacy.ThemeData lightTheme;

  /// The Flutter Material theme used in dark mode.
  final legacy.ThemeData darkTheme;

  /// The split Material theme used in light mode.
  final material.ThemeData materialLightTheme;

  /// The split Material theme used in dark mode.
  final material.ThemeData materialDarkTheme;

  /// Whether to use the light, dark, or system-selected theme.
  final material.ThemeMode themeMode;

  /// The app's title.
  final String title;

  /// App-specific delegates, before the built-in UI localization delegates.
  ///
  /// Provide Flutter localization delegates for non-English legacy widgets.
  final Iterable<LocalizationsDelegate<dynamic>> localizationsDelegates;

  /// Locales supported by the app.
  final Iterable<Locale> supportedLocales;

  /// Whether to show the debug banner in debug mode.
  final bool debugShowCheckedModeBanner;

  /// Wraps the router's child. The returned widget inherits both themes.
  final TransitionBuilder? builder;

  @override
  State<AdaptiveApp> createState() => _AdaptiveAppState();
}

class _AdaptiveAppState extends State<AdaptiveApp> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangePlatformBrightness() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final platform = defaultTargetPlatform;
    final isCupertino =
        !kIsWeb &&
        (platform == TargetPlatform.iOS || platform == TargetPlatform.macOS);
    final isDark = switch (widget.themeMode) {
      material.ThemeMode.system =>
        View.of(context).platformDispatcher.platformBrightness ==
            Brightness.dark,
      material.ThemeMode.light => false,
      material.ThemeMode.dark => true,
    };
    final activeTheme = isDark ? widget.darkTheme : widget.lightTheme;
    if (isCupertino) {
      SystemChrome.setSystemUIOverlayStyle(
        isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
      );
    }

    Widget buildRouter(BuildContext context, Widget? child) {
      final router = widget.builder?.call(context, child) ?? child!;
      final legacyTheme = legacy.Theme.of(context);
      final splitTheme = legacyTheme.brightness == Brightness.dark
          ? widget.materialDarkTheme
          : widget.materialLightTheme;
      return material.Theme(
        data: splitTheme.copyWith(platform: legacyTheme.platform),
        child: router,
      );
    }

    final delegates = [
      ...widget.localizationsDelegates,
      material.GlobalMaterialLocalizations.delegate,
      cupertino.GlobalCupertinoLocalizations.delegate,
      legacy.DefaultMaterialLocalizations.delegate,
      legacy_cupertino.DefaultCupertinoLocalizations.delegate,
    ];
    return legacy.Theme(
      data: activeTheme,
      child: legacy.ScaffoldMessenger(
        child: isCupertino
            ? cupertino.CupertinoApp.router(
                title: widget.title,
                theme: material.MaterialBasedCupertinoThemeData(
                  materialTheme: isDark
                      ? widget.materialDarkTheme
                      : widget.materialLightTheme,
                ),
                localizationsDelegates: delegates,
                supportedLocales: widget.supportedLocales,
                routerConfig: widget.routerConfig,
                debugShowCheckedModeBanner: widget.debugShowCheckedModeBanner,
                builder: buildRouter,
              )
            : legacy.MaterialApp.router(
                title: widget.title,
                theme: widget.lightTheme.copyWith(
                  platform: TargetPlatform.android,
                ),
                darkTheme: widget.darkTheme.copyWith(
                  platform: TargetPlatform.android,
                ),
                themeMode: switch (widget.themeMode) {
                  material.ThemeMode.system => legacy.ThemeMode.system,
                  material.ThemeMode.light => legacy.ThemeMode.light,
                  material.ThemeMode.dark => legacy.ThemeMode.dark,
                },
                localizationsDelegates: delegates,
                supportedLocales: widget.supportedLocales,
                routerConfig: widget.routerConfig,
                debugShowCheckedModeBanner: widget.debugShowCheckedModeBanner,
                builder: buildRouter,
              ),
      ),
    );
  }
}
