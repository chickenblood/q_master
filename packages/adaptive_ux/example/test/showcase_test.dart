import 'package:adaptive_ux/adaptive_ux.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:adaptive_ux_example/main.dart';

void main() {
  for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
    testWidgets('showcase renders and controls update on $platform', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = platform;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      tester.view.physicalSize = const Size(800, 1400);
      tester.view.devicePixelRatio = 2;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(const ShowcaseApp());
      await tester.pumpAndSettle();
      expect(find.text('One interface,\ntwo platforms.'), findsOneWidget);
      expect(find.text('Continue'), findsOneWidget);

      await tester.tap(find.text('Upcoming'));
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<AdaptiveSegmentedControl>(
              find.byType(AdaptiveSegmentedControl),
            )
            .selectedIndex,
        1,
      );

      await tester.tap(find.byType(AdaptiveSwitch));
      await tester.pumpAndSettle();
      expect(
        tester.widget<AdaptiveSwitch>(find.byType(AdaptiveSwitch)).value,
        false,
      );

      await tester.tap(find.text('Explore').first);
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<AdaptiveTabBar>(find.byType(AdaptiveTabBar))
            .selectedIndex,
        1,
      );
    });
  }
}
