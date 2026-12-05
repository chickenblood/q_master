import 'package:adaptive_ux/adaptive_ux.dart';
import 'package:cupertino_ui/cupertino_ui.dart' as cupertino;
import 'package:flutter/foundation.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart' as legacy;
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart' as glass;
import 'package:material_ui/material_ui.dart' as material;

import 'support/test_app.dart';

void main() {
  for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
    testWidgets('controls forward interactions on $platform', (tester) async {
      debugDefaultTargetPlatformOverride = platform;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      final controller = TextEditingController();
      final brightness = ValueNotifier(Brightness.light);
      addTearDown(controller.dispose);
      addTearDown(brightness.dispose);
      double? sliderValue;
      bool? switchValue;
      int? selected;
      var buttonPresses = 0;
      String? changed;

      await tester.pumpWidget(
        ValueListenableBuilder<Brightness>(
          valueListenable: brightness,
          builder: (_, mode, _) => testApp(
            platform: platform,
            brightness: mode,
            child: legacy.Scaffold(
              body: Column(
                children: [
                  SizedBox(
                    width: 300,
                    child: AdaptiveSlider(onChanged: (v) => sliderValue = v),
                  ),
                  AdaptiveSwitch(
                    value: false,
                    onChanged: (v) => switchValue = v,
                  ),
                  AdaptiveSegmentedControl(
                    segments: const [
                      AdaptiveSegment(label: 'Light'),
                      AdaptiveSegment(label: 'Dark'),
                    ],
                    onSegmentSelected: (v) => selected = v,
                  ),
                  AdaptiveNavTextField(
                    controller: controller,
                    onChanged: (value) => changed = value,
                  ),
                  AdaptiveButtonBar(
                    items: [
                      AdaptiveButtonBarItem(
                        icon: const Icon(material.Icons.play_arrow),
                        onPressed: () => buttonPresses++,
                      ),
                    ],
                  ),
                  const AdaptiveNavContainer(child: Text('Navigation')),
                  const AdaptiveActivityIndicator(),
                ],
              ),
            ),
          ),
        ),
      );

      final slider = find.byType(
        platform == TargetPlatform.android
            ? material.Slider
            : glass.GlassSlider,
      );
      final toggle = find.byType(
        platform == TargetPlatform.android
            ? material.Switch
            : glass.GlassSwitch,
      );
      final field = find.byType(
        platform == TargetPlatform.android
            ? material.TextField
            : glass.GlassTextField,
      );
      expect(
        find.byType(
          platform == TargetPlatform.android
              ? material.CircularProgressIndicator
              : cupertino.CupertinoActivityIndicator,
        ),
        findsOneWidget,
      );
      expect(
        find.byType(glass.GlassContainer),
        platform == TargetPlatform.iOS ? findsOneWidget : findsNothing,
      );
      await tester.drag(slider, const Offset(45, 0));
      await tester.tap(toggle);
      await tester.tap(find.text('Dark'));
      await tester.enterText(field, 'Merkin');
      await tester.tap(find.byIcon(material.Icons.play_arrow));
      await tester.pump(const Duration(milliseconds: 300));
      expect(sliderValue, greaterThan(0.5));
      expect(sliderValue, lessThanOrEqualTo(1));
      expect(switchValue, isTrue);
      expect(selected, 1);
      expect(controller.text, 'Merkin');
      expect(changed, 'Merkin');
      expect(buttonPresses, 1);
      brightness.value = Brightness.dark;
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      if (platform == TargetPlatform.iOS) {
        expect(
          tester.widget<glass.GlassSlider>(slider).activeColor,
          const Color(0xffdd6644),
        );
        expect(
          tester
              .widget<glass.GlassSegmentedControl>(
                find.byType(glass.GlassSegmentedControl),
              )
              .indicatorColor,
          const Color(0xffdd6644),
        );
      } else {
        expect(
          material.Theme.of(tester.element(slider)).brightness,
          Brightness.dark,
        );
      }
    });
  }
}
