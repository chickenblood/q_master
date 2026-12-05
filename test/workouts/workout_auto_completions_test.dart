import 'package:flutter/foundation.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart' as legacy;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' as material;
import 'package:q_master/model/exicon.dart';
import 'package:q_master/services/exicon_fetcher.dart';
import 'package:q_master/workouts/workout_auto_completions.dart';

import '../support/test_app.dart';

void main() {
  for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
    testWidgets('autocomplete selects an exercise on $platform', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = platform;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      final controller = TextEditingController();
      addTearDown(controller.dispose);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            exiconFetcherProvider.overrideWithBuild(
              (_, _) async => [
                const ExiconEntry(name: 'Merkin'),
                const ExiconEntry(name: 'Squat'),
              ],
            ),
          ],
          child: qMasterTestApp(
            themeMode: material.ThemeMode.dark,

            home: legacy.Scaffold(
              body: WorkoutAutocompleteTextField(
                textEditingController: controller,
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(EditableText), 'Mer');
      await tester.pumpAndSettle();
      expect(find.byType(material.Autocomplete<String>), findsOneWidget);
      final option = find.text('Merkin', findRichText: true);
      expect(option, findsOneWidget);
      await tester.tap(option);
      await tester.pumpAndSettle();
      expect(controller.text, 'Merkin');
      expect(controller.selection.baseOffset, 'Merkin'.length);
    });
  }
}
