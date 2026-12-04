import 'package:adaptive_ui/adaptive_ui.dart';
import 'package:cupertino_ui/cupertino_ui.dart' as cupertino;
import 'package:flutter/foundation.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart' as legacy;
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' as material;

import 'support/test_app.dart';

void main() {
  for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
    testWidgets('buttons and list tile handle taps on $platform', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = platform;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      var presses = 0;
      await tester.pumpWidget(
        testApp(
          platform: platform,
          child: legacy.Scaffold(
            body: Column(
              children: [
                AdaptiveIconButton(
                  icon: const Icon(material.Icons.edit),
                  onPressed: () => presses++,
                ),
                AdaptiveTextButton(
                  onPressed: () => presses++,
                  child: const Text('Text button'),
                ),
                AdaptiveElevatedButton(
                  color: const Color(0xffaa3322),
                  onPressed: () => presses++,
                  child: const Text('Elevated button'),
                ),
                const AdaptiveTextButton(
                  onPressed: null,
                  child: Text('Disabled'),
                ),
                AdaptiveListTile(
                  title: const Text('Exercise'),
                  trailing: const Icon(material.Icons.check),
                  onTap: () => presses++,
                ),
              ],
            ),
          ),
        ),
      );
      expect(
        find.byType(
          platform == TargetPlatform.android
              ? material.ListTile
              : cupertino.CupertinoListTile,
        ),
        findsOneWidget,
      );
      await tester.tap(find.byIcon(material.Icons.edit));
      await tester.tap(find.text('Text button'));
      await tester.tap(find.text('Elevated button'));
      await tester.tap(find.text('Disabled'));
      await tester.tap(find.text('Exercise'));
      await tester.pump(const Duration(milliseconds: 300));
      expect(presses, 4);
    });

    testWidgets('text field forwards editing and clear behavior on $platform', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = platform;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      final controller = TextEditingController();
      addTearDown(controller.dispose);
      String? changed;
      var completed = 0;
      var clearCalls = 0;
      await tester.pumpWidget(
        testApp(
          platform: platform,
          child: legacy.Scaffold(
            body: AdaptiveTextField(
              controller: controller,
              hintText: 'Exercise',
              minLines: 2,
              maxLines: 3,
              showClearButton: true,
              onChanged: (value) => changed = value,
              onEditingComplete: () => completed++,
              onMaterialClear: () {
                clearCalls++;
                controller.clear();
              },
            ),
          ),
        ),
      );
      final field = find.byType(
        platform == TargetPlatform.android
            ? material.TextField
            : cupertino.CupertinoTextField,
      );
      await tester.enterText(field, 'Merkin');
      await tester.pump();
      expect(changed, 'Merkin');

      if (platform == TargetPlatform.android) {
        await tester.tap(find.byIcon(material.Icons.clear));
        expect(clearCalls, 1);
      } else {
        await tester.tap(
          find.byIcon(cupertino.CupertinoIcons.clear_thick_circled),
        );
        expect(changed, isEmpty);
        expect(clearCalls, 0);
      }
      expect(controller.text, isEmpty);
      await tester.enterText(field, 'Burpee');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      expect(changed, 'Burpee');
      expect(completed, 1);
    });
  }
}
