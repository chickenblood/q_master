import 'package:adaptive_ux/adaptive_ux.dart';
import 'package:cupertino_ui/cupertino_ui.dart' as cupertino;
import 'package:flutter/foundation.dart';
// ignore: deprecated_member_use
import 'package:flutter/cupertino.dart' as legacy_cupertino;
// ignore: deprecated_member_use
import 'package:flutter/material.dart' as legacy;
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' as material;

void main() {
  for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
    testWidgets('router and root routes inherit themes on $platform', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = platform;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      final delegate = _TestRouterDelegate();
      addTearDown(delegate.dispose);
      final mode = ValueNotifier(material.ThemeMode.light);
      addTearDown(mode.dispose);
      final lightTheme = legacy.ThemeData(
        brightness: Brightness.light,
        primaryColor: const Color(0xff123456),
      );
      final darkTheme = legacy.ThemeData(
        brightness: Brightness.dark,
        primaryColor: const Color(0xff654321),
      );
      final splitLight = material.ThemeData(
        brightness: Brightness.light,
        colorScheme: material.ColorScheme.fromSeed(
          seedColor: const Color(0xff123456),
        ),
      );
      final splitDark = material.ThemeData(
        brightness: Brightness.dark,
        colorScheme: material.ColorScheme.fromSeed(
          seedColor: const Color(0xff654321),
          brightness: Brightness.dark,
        ),
      );

      await tester.pumpWidget(
        ValueListenableBuilder<material.ThemeMode>(
          valueListenable: mode,
          builder: (_, themeMode, _) => AdaptiveApp.router(
            routerConfig: RouterConfig<Object>(routerDelegate: delegate),
            lightTheme: lightTheme,
            darkTheme: darkTheme,
            materialLightTheme: splitLight,
            materialDarkTheme: splitDark,
            themeMode: themeMode,
            title: 'Test app',
            debugShowCheckedModeBanner: false,
            builder: (_, child) =>
                KeyedSubtree(key: const ValueKey('app builder'), child: child!),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('app builder')), findsOneWidget);
      expect(
        find.byType(cupertino.CupertinoApp),
        platform == TargetPlatform.iOS ? findsOneWidget : findsNothing,
      );
      expect(
        find.byType(legacy.MaterialApp),
        platform == TargetPlatform.android ? findsOneWidget : findsNothing,
      );

      void expectTheme(String key, Brightness brightness) {
        final context = tester.element(find.byKey(ValueKey(key)));
        expect(legacy.Theme.of(context).brightness, brightness);
        expect(material.Theme.of(context).brightness, brightness);
        expect(material.Theme.of(context).platform, platform);
        expect(
          material.Theme.of(context).colorScheme.primary,
          (brightness == Brightness.dark ? splitDark : splitLight)
              .colorScheme
              .primary,
        );
        expect(material.MaterialLocalizations.of(context), isNotNull);
        expect(cupertino.CupertinoLocalizations.of(context), isNotNull);
        expect(legacy.MaterialLocalizations.of(context), isNotNull);
        expect(legacy_cupertino.CupertinoLocalizations.of(context), isNotNull);
      }

      expectTheme('home', Brightness.light);
      delegate.navigatorKey.currentState!.push<void>(
        PageRouteBuilder<void>(
          pageBuilder: (_, _, _) => const SizedBox(key: ValueKey('root route')),
        ),
      );
      await tester.pumpAndSettle();
      expectTheme('root route', Brightness.light);
      mode.value = material.ThemeMode.dark;
      await tester.pumpAndSettle();
      expectTheme('root route', Brightness.dark);
      tester.platformDispatcher.platformBrightnessTestValue = Brightness.light;
      addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
      mode.value = material.ThemeMode.system;
      await tester.pumpAndSettle();
      expectTheme('root route', Brightness.light);
      tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
      await tester.pumpAndSettle();
      expectTheme('root route', Brightness.dark);
    });
  }
  for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
    testWidgets('home constructor hosts the child on $platform', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = platform;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);

      await tester.pumpWidget(
        AdaptiveApp(
          home: Builder(
            builder: (context) => const SizedBox(key: ValueKey('home')),
          ),
          lightTheme: legacy.ThemeData(),
          darkTheme: legacy.ThemeData.dark(),
          materialLightTheme: material.ThemeData(),
          materialDarkTheme: material.ThemeData.dark(),
          themeMode: material.ThemeMode.light,
        ),
      );

      final context = tester.element(find.byKey(const ValueKey('home')));
      expect(isMaterialPlatform(context), platform == TargetPlatform.android);
      expect(material.Theme.of(context).platform, platform);
      expect(
        find.byType(cupertino.CupertinoApp),
        platform == TargetPlatform.iOS ? findsOneWidget : findsNothing,
      );
      expect(
        find.byType(legacy.MaterialApp),
        platform == TargetPlatform.android ? findsOneWidget : findsNothing,
      );
    });
  }
}

class _TestRouterDelegate extends RouterDelegate<Object>
    with ChangeNotifier, PopNavigatorRouterDelegateMixin<Object> {
  @override
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) => Navigator(
    key: navigatorKey,
    onGenerateRoute: (_) => PageRouteBuilder<void>(
      pageBuilder: (_, _, _) => const SizedBox(key: ValueKey('home')),
    ),
  );

  @override
  Future<void> setNewRoutePath(Object configuration) async {}
}
