import 'package:flutter/foundation.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart' as legacy;
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:material_ui/material_ui.dart' as material;
import 'package:q_master/ui/simple_alert.dart';

import '../support/test_app.dart';

void main() {
  for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
    testWidgets('HTML alert follows theme changes on $platform', (
      tester,
    ) async {
      const lightText = Color(0xff123456);
      const darkText = Color(0xffabcdef);
      debugDefaultTargetPlatformOverride = platform;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      final mode = ValueNotifier(material.ThemeMode.light);
      addTearDown(mode.dispose);
      await tester.pumpWidget(
        ValueListenableBuilder<material.ThemeMode>(
          valueListenable: mode,
          builder: (_, themeMode, _) => qMasterTestApp(
            themeMode: themeMode,
            builder: (_, child) => Builder(
              builder: (context) {
                final theme = material.Theme.of(context);
                return material.Theme(
                  data: theme.copyWith(
                    colorScheme: theme.colorScheme.copyWith(
                      onSurface: themeMode == material.ThemeMode.light
                          ? lightText
                          : darkText,
                    ),
                  ),
                  child: child!,
                );
              },
            ),
            home: legacy.Scaffold(
              body: Builder(
                builder: (context) => legacy.TextButton(
                  onPressed: () => showSimpleAlert(
                    context,
                    title: 'Exercise',
                    message: '<p>Do a merkin</p>',
                  ),
                  child: const Text('Open alert'),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Open alert'));
      await tester.pumpAndSettle();

      Color? textColor() =>
          tester.widget<HtmlWidget>(find.byType(HtmlWidget)).textStyle?.color;
      expect(textColor(), lightText);
      mode.value = material.ThemeMode.dark;
      await tester.pumpAndSettle();
      expect(textColor(), darkText);

      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();
      expect(find.byType(HtmlWidget), findsNothing);
    });
  }
}
