import 'package:adaptive_ux/adaptive_ux.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart' as glass;
import 'package:material_ui/material_ui.dart' as material;

import 'support/test_app.dart';

void main() {
  for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
    testWidgets('scaffold navigation and actions work on $platform', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = platform;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      final selected = ValueNotifier(0);
      addTearDown(selected.dispose);
      var actions = 0;
      var accessories = 0;

      await tester.pumpWidget(
        testApp(
          platform: platform,
          child: ValueListenableBuilder<int>(
            valueListenable: selected,
            builder: (_, index, _) {
              final accessory = AdaptiveAccessoryActionItem(
                icon: const Icon(material.Icons.add),
                onPressed: (_) => accessories++,
              );
              return AdaptiveScaffold(
                appBar: AdaptiveAppBar(
                  title: const Text('Title'),
                  actions: [
                    AdaptiveAppBarItem(
                      icon: const Icon(material.Icons.edit),
                      onPressed: () => actions++,
                    ),
                  ],
                ),
                body: const Center(child: Text('Body')),
                bottomBar: AdaptiveTabBar(
                  selectedIndex: index,
                  onTabSelected: (value) => selected.value = value,
                  trailingButton: accessory,
                  items: const [
                    AdaptiveTabItem(
                      label: 'First',
                      icon: Icon(material.Icons.home),
                    ),
                    AdaptiveTabItem(
                      label: 'Second',
                      icon: Icon(material.Icons.timer),
                    ),
                  ],
                ),
                floatingActionButton: accessory,
              );
            },
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Body'), findsOneWidget);
      expect(
        find.byType(
          platform == TargetPlatform.android
              ? material.Scaffold
              : glass.GlassScaffold,
        ),
        findsOneWidget,
      );
      expect(
        find.byType(
          platform == TargetPlatform.android
              ? material.BottomNavigationBar
              : glass.GlassTabBar,
        ),
        findsOneWidget,
      );

      await tester.tap(find.byIcon(material.Icons.edit));
      await tester.tap(find.text('Second').hitTestable().first);
      await tester.pumpAndSettle();
      expect(actions, 1);
      expect(selected.value, 1);
      await tester.tap(find.byIcon(material.Icons.add));
      await tester.pumpAndSettle();
      expect(accessories, 1);
    });
  }
}
