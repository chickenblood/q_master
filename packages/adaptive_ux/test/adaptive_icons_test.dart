import 'package:adaptive_ux/adaptive_ux.dart';
import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoIcons;
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import 'support/test_app.dart';

void main() {
  testWidgets('icons follow the theme platform, or Material on web', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);

    Map<String, IconData> icons = {};
    for (final platform in [
      TargetPlatform.android,
      TargetPlatform.iOS,
      TargetPlatform.macOS,
      TargetPlatform.android,
    ]) {
      await tester.pumpWidget(
        testApp(
          platform: platform,
          child: Builder(
            builder: (context) {
              icons = {
                'close': AdaptiveIcons.close(context),
                'more': AdaptiveIcons.more(context),
                'pauseCircle': AdaptiveIcons.pauseCircle(context),
                'paste': AdaptiveIcons.paste(context),
                'microphone': AdaptiveIcons.microphone(context),
                'sparkles': AdaptiveIcons.sparkles(context),
                'notes': AdaptiveIcons.notes(context),
                'file': AdaptiveIcons.file(context),
              };
              return const SizedBox();
            },
          ),
        ),
      );

      final material = kIsWeb || platform == TargetPlatform.android;
      expect(icons, {
        'close': material ? Icons.close : CupertinoIcons.xmark,
        'more': material ? Icons.more_vert : CupertinoIcons.ellipsis,
        'pauseCircle': material
            ? Icons.pause_circle_filled
            : CupertinoIcons.pause_circle,
        'paste': material
            ? Icons.content_paste
            : CupertinoIcons.doc_on_clipboard,
        'microphone': material ? Icons.mic : CupertinoIcons.mic_fill,
        'sparkles': material ? Icons.auto_awesome : CupertinoIcons.sparkles,
        'notes': material
            ? Icons.description_outlined
            : CupertinoIcons.doc_text,
        'file': material ? Icons.attach_file : CupertinoIcons.doc,
      });
    }
  });
}
