import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';

import '../l10n/l10n.dart';
import '../settings/settings_sheet.dart';
import '../ui/adaptive_app_bar.dart';
import '../ui/adaptive_icons.dart';
import '../ui/adaptive_scaffold.dart';

class NearMeTab extends StatefulWidget {
  const NearMeTab({super.key});

  @override
  State<NearMeTab> createState() => _NearMeTabState();
}

class _NearMeTabState extends State<NearMeTab> {
  bool _isDark = false;
  bool _invert = false;
  Color? _primaryColor;
  Color? _onPrimaryColor;

  late final WebViewController controller = WebViewController()
    ..setJavaScriptMode(.unrestricted)
    ..setNavigationDelegate(
      NavigationDelegate(
        onPageFinished: (_) {
          _applyTheme();
          // The page is Ionic and pads itself by env(safe-area-inset-top),
          // which Android WebView reports on phones with a status bar/cutout.
          // Flutter's SafeArea already accounts for it, so zero it out.
          if (defaultTargetPlatform == TargetPlatform.android) {
            controller.runJavaScript(
              "document.documentElement.style.setProperty("
              "'--ion-safe-area-top', '0px');",
            );
          }
        },
        onNavigationRequest: (NavigationRequest request) {
          if (request.url.startsWith('https://f3near.me/') ||
              request.url.startsWith('https://map.f3nation.com/') ||
              request.url.startsWith('https://f3-workout.firebaseapp.com/')) {
            return NavigationDecision.navigate;
          }
          // Don't follow external links inside the webview.
          debugPrint('Launching external URL: ${request.url}');
          launchUrl(
            Uri.parse(request.url),
            mode: LaunchMode.externalApplication,
          );
          return NavigationDecision.prevent;
        },
      ),
    )
    ..loadRequest(Uri.parse('https://f3near.me'));

  @override
  void initState() {
    super.initState();
    if (controller.platform is AndroidWebViewController) {
      (controller.platform as AndroidWebViewController)
          .setGeolocationPermissionsPromptCallbacks(
            onShowPrompt: (GeolocationPermissionsRequestParams request) async {
              return const GeolocationPermissionsResponse(
                allow: true,
                retain: true,
              );
            },
          );
    }
  }

  // The page only themes itself via `prefers-color-scheme`, i.e. the OS theme.
  // When the in-app theme differs from the OS theme, invert the page and then
  // re-invert media so photos and map tiles keep their original colors.
  void _applyTheme() {
    final primary = _primaryColor;
    final onPrimary = _onPrimaryColor;
    if (primary == null || onPrimary == null) return;

    String rgb(Color color) =>
        '${(color.r * 255).round()}, ${(color.g * 255).round()}, '
        '${(color.b * 255).round()}';

    controller.runJavaScript('''
(function() {
  if (!document.head || !document.body) return;
  var id = '__qmInvert';
  var style = document.getElementById(id);
  if (!$_invert) {
    if (style) style.remove();
  } else if (!style) {
    style = document.createElement('style');
    style.id = id;
    style.textContent =
      'html { filter: invert(1) hue-rotate(180deg); }' +
      'img, video, canvas, iframe { filter: invert(1) hue-rotate(180deg); }';
    document.head.appendChild(style);
  }
  if (location.hostname !== 'f3near.me') return;

  // Pre-compensate for the page-wide filter so the displayed colors match
  // the app theme even when the OS and app brightness differ.
  function pageColor(color) {
    if (!$_invert) return color;
    var luminance = 0.213 * color[0] + 0.715 * color[1] + 0.072 * color[2];
    return color.map(function(channel) {
      return Math.max(0, Math.min(255, Math.round(255 - 2 * luminance + channel)));
    });
  }
  function setColor(name, color) {
    color = pageColor(color);
    document.body.style.setProperty(name, 'rgb(' + color.join(',') + ')');
    document.body.style.setProperty(name + '-rgb', color.join(','));
  }
  var primary = [${rgb(primary)}];
  setColor('--ion-color-primary', primary);
  setColor('--ion-color-primary-contrast', [${rgb(onPrimary)}]);
  setColor('--ion-color-primary-shade', primary.map(function(c) { return Math.round(c * 0.88); }));
  setColor('--ion-color-primary-tint', primary.map(function(c) { return Math.round(c * 0.9 + 25.5); }));

  var colors = document.getElementById('__qmColors');
  if (!colors) {
    colors = document.createElement('style');
    colors.id = '__qmColors';
    colors.textContent = 'ion-tab-button.tab-selected {' +
      '--color-selected: var(--ion-color-primary-contrast) !important;' +
      'color: var(--ion-color-primary-contrast) !important; }';
    document.head.appendChild(colors);
  }
})();
''');
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primary = Theme.of(context).colorScheme.primary;
    final onPrimary = Theme.of(context).colorScheme.onPrimary;
    final invert =
        isDark != (MediaQuery.platformBrightnessOf(context) == .dark);
    if (isDark != _isDark) {
      _isDark = isDark;
      controller.setBackgroundColor(isDark ? Colors.black : Colors.white);
    }
    if (invert != _invert ||
        primary != _primaryColor ||
        onPrimary != _onPrimaryColor) {
      _invert = invert;
      _primaryColor = primary;
      _onPrimaryColor = onPrimary;
      _applyTheme();
    }
    return _buildScaffold(context);
  }

  Widget _buildScaffold(BuildContext context) => AdaptiveScaffold(
    appBar: AdaptiveAppBar(
      leading: [settingsGlassBarItem(id: 'left-item', context: context)],
      title: Text(
        L10n.of(context)!.nearMeTabTitle,
        style: Theme.of(context).textTheme.titleSmall
            ?.copyWith(fontWeight: FontWeight.w800),
        textScaler: MediaQuery.textScalerOf(context).clamp(maxScaleFactor: 1.6),
      ),
      actions: [
        AdaptiveAppBarItem(
          icon: Icon(AdaptiveIcons.refresh(context)),
          onPressed: () => controller.reload(),
        ),
      ],
    ),
    body: SafeArea(
      child: Padding(
        padding: adaptivePadding + const EdgeInsets.only(bottom: 4),
        child: WebViewWidget(controller: controller),
      ),
    ),
  );
}
