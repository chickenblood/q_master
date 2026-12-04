import 'package:adaptive_ux/adaptive_ux.dart';
import 'package:flutter/foundation.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart' as legacy;
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' as material;

import 'support/test_app.dart';

void main() {
  for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
    testWidgets('menu opens and invokes its action on $platform', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = platform;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      var presses = 0;
      await tester.pumpWidget(
        testApp(
          platform: platform,
          child: legacy.Scaffold(
            body: Center(
              child: AdaptiveMenu(
                icon: const Icon(material.Icons.more_vert),
                menuChildren: [
                  AdaptiveMenuItem(
                    icon: const Icon(material.Icons.edit),
                    title: 'Edit',
                    onPressed: () => presses++,
                  ),
                ],
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.byIcon(material.Icons.more_vert));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Edit').hitTestable().first);
      await tester.pumpAndSettle();
      expect(presses, 1);
    });

    testWidgets('alert presents content and runs its action on $platform', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = platform;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      var presses = 0;
      await tester.pumpWidget(
        testApp(
          platform: platform,
          child: legacy.Scaffold(
            body: Builder(
              builder: (context) => AdaptiveTextButton(
                onPressed: () => showAlertDialog<void>(
                  context: context,
                  title: 'Confirm',
                  message: 'Continue?',
                  content: const Text('Details'),
                  actions: [
                    AdaptiveDialogAction(
                      title: 'Proceed',
                      isPrimary: true,
                      onPressed: () {
                        presses++;
                        Navigator.of(context).pop();
                      },
                    ),
                  ],
                ),
                child: const Text('Open'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      expect(find.text('Confirm'), findsOneWidget);
      expect(find.text('Continue?'), findsOneWidget);
      expect(find.text('Details'), findsOneWidget);
      await tester.tap(find.text('Proceed'));
      await tester.pumpAndSettle();
      expect(presses, 1);
      expect(find.text('Confirm'), findsNothing);
    });
  }
}
