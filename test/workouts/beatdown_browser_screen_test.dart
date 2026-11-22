import 'package:cupertino_ui/cupertino_ui.dart'
    show GlobalCupertinoLocalizations;
import 'package:flutter/foundation.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' as modern;
import 'package:q_master/l10n/l10n.dart';
import 'package:q_master/model/workout.dart';
import 'package:q_master/utils/shared_app_prefs.dart';
import 'package:q_master/workouts/beatdown_browser_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await SharedAppPrefs.ensureInitialized();
  });

  for (final (count, wraps, mixed, scale) in [
    (1, false, false, 1.0),
    (1, true, false, 1.0),
    (8, true, true, 1.0),
    (8, true, false, 2.0),
    (20, false, false, 1.0),
    (20, true, false, 1.0),
  ]) {
    testWidgets(
      'fits $count exercises wrapping=$wraps mixed=$mixed scale=$scale',
      (tester) async {
        debugDefaultTargetPlatformOverride = TargetPlatform.android;
        addTearDown(() => debugDefaultTargetPlatformOverride = null);
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = const Size(360, 640);
        addTearDown(tester.view.resetDevicePixelRatio);
        addTearDown(tester.view.resetPhysicalSize);
        SharedAppPrefs.instance.exercisesPerPage.value = count;

        final lines = List.generate(
          count,
          (index) => wraps && (!mixed || index.isEven)
              ? 'Exercise $index: bear crawl across the field and return to the circle\n'
                    'Repeat with mountain climbers and a long mosey\n'
                    'Finish with burpees'
              : 'Exercise $index',
        );
        await tester.pumpWidget(
          MaterialApp(
            localizationsDelegates: [
              ...L10n.localizationsDelegates,
              modern.GlobalMaterialLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: L10n.supportedLocales,
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: TextScaler.linear(scale)),
              child: modern.Theme(
                data: modern.ThemeData(platform: TargetPlatform.android),
                child: child!,
              ),
            ),
            home: BeatdownBrowser(
              workout: Workout(
                name: 'Test',
                date: DateTime(2026),
                sections: [WorkoutSection(name: 'The Thang', exercises: lines)],
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        final fitted = find.descendant(
          of: find.byType(BeatdownBrowser),
          matching: find.byType(FittedBox),
        );
        expect(fitted, findsOneWidget);
        final viewport = tester.getRect(fitted);
        for (final line in lines) {
          final text = find.descendant(of: fitted, matching: find.text(line));
          expect(text, findsOneWidget);
          final paragraph = tester.renderObject<RenderParagraph>(
            find.descendant(of: text, matching: find.byType(RichText)),
          );
          expect(paragraph.didExceedMaxLines, isFalse);
          if (line.contains('\n')) {
            final fontSize = tester.widget<Text>(text).style!.fontSize!;
            expect(
              paragraph.size.height,
              greaterThan(2 * fontSize * scale * 1.05),
            );
          }
          final topLeft = paragraph.localToGlobal(Offset.zero);
          final bottomRight = paragraph.localToGlobal(
            paragraph.size.bottomRight(Offset.zero),
          );
          expect(topLeft.dx, greaterThanOrEqualTo(viewport.left - 0.01));
          expect(topLeft.dy, greaterThanOrEqualTo(viewport.top - 0.01));
          expect(bottomRight.dx, lessThanOrEqualTo(viewport.right + 0.01));
          expect(bottomRight.dy, lessThanOrEqualTo(viewport.bottom + 0.01));
        }
        expect(tester.takeException(), isNull);
      },
    );
  }
}
