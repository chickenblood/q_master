import 'package:adaptive_ux/adaptive_ux.dart';
import 'package:cupertino_ui/cupertino_ui.dart' as cupertino;
// ignore: deprecated_member_use
import 'package:flutter/material.dart' as flutter;
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' as material;

const _teal = Color(0xff006c60);
const _background = Color(0xfff4f9f7);
const _barColor = Color(0xffe5f3ef);
const _textColor = Color(0xff163d39);

void main() => runApp(const ShowcaseApp());

/// Displays the same interactive controls with each platform's appearance.
class ShowcaseApp extends StatelessWidget {
  const ShowcaseApp({super.key});

  @override
  Widget build(BuildContext context) {
    final legacyLight = flutter.ColorScheme.fromSeed(seedColor: _teal)
        .copyWith(primary: _teal, onPrimary: flutter.Colors.white);
    final splitLight = material.ColorScheme.fromSeed(seedColor: _teal)
        .copyWith(primary: _teal, onPrimary: material.Colors.white);
    return AdaptiveApp(
      title: 'Adaptive UX',
      debugShowCheckedModeBanner: false,
      themeMode: material.ThemeMode.light,
      lightTheme: flutter.ThemeData(colorScheme: legacyLight),
      darkTheme: flutter.ThemeData.dark(),
      materialLightTheme: material.ThemeData(
        colorScheme: splitLight,
        appBarTheme: const material.AppBarTheme(backgroundColor: _barColor),
      ),
      materialDarkTheme: material.ThemeData.dark(),
      home: const ShowcaseScreen(),
    );
  }
}

/// A stateful example of the controls shown in the package screenshots.
class ShowcaseScreen extends StatefulWidget {
  const ShowcaseScreen({super.key});

  @override
  State<ShowcaseScreen> createState() => _ShowcaseScreenState();
}

class _ShowcaseScreenState extends State<ShowcaseScreen> {
  final _search = TextEditingController();
  int _segment = 0;
  int _tab = 0;
  double _activity = 0.7;
  bool _notifications = true;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _reset() {
    setState(() {
      _segment = 0;
      _tab = 0;
      _activity = 0.7;
      _notifications = true;
      _search.clear();
    });
  }

  void _showMessage(String title, String message) {
    showAlertDialog<void>(
      context: context,
      title: title,
      message: message,
      actions: [
        AdaptiveDialogAction(
          title: 'OK',
          onPressed: () => Navigator.of(context, rootNavigator: true).pop(),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final materialPlatform = isMaterialPlatform(context);
    final addAction = AdaptiveAccessoryActionItem(
      icon: Icon(AdaptiveIcons.add(context)),
      foregroundColor: const Color(0xffffffff),
      backgroundColor: _teal,
      onPressed: (_) => _showMessage('Add', 'This is an adaptive action.'),
    );
    return AdaptiveScaffold(
      backgroundColor: _background,
      appBar: AdaptiveAppBar(
        title: const Text('Adaptive UX'),
        leading: [
          AdaptiveAppBarItem(
            icon: Icon(AdaptiveIcons.refresh(context)),
            onPressed: _reset,
          ),
        ],
        actions: [
          AdaptiveAppBarItem(
            icon: Icon(AdaptiveIcons.info(context)),
            onPressed: () => _showMessage(
              'Adaptive UX',
              'The same controls adapt to Android and iOS.',
            ),
          ),
        ],
      ),
      bottomBar: AdaptiveTabBar(
        selectedIndex: _tab,
        onTabSelected: (index) => setState(() => _tab = index),
        selectedIconColor: _teal,
        trailingButton: addAction,
        items: [
          AdaptiveTabItem(
            label: 'Home',
            icon: Icon(
              materialPlatform
                  ? material.Icons.home_outlined
                  : cupertino.CupertinoIcons.home,
            ),
          ),
          AdaptiveTabItem(
            label: 'Explore',
            icon: Icon(
              materialPlatform
                  ? material.Icons.explore_outlined
                  : cupertino.CupertinoIcons.compass,
            ),
          ),
          AdaptiveTabItem(
            label: 'Settings',
            icon: Icon(AdaptiveIcons.gearSolid(context)),
          ),
        ],
      ),
      floatingActionButton: addAction,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 80, 24, 120),
          child: DefaultTextStyle(
            style: const TextStyle(
              color: _textColor,
              fontSize: 16,
              decoration: TextDecoration.none,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'One interface,\ntwo platforms.',
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Familiar controls, wherever you are.',
                  style: TextStyle(color: Color(0xff5d7773)),
                ),
                const SizedBox(height: 32),
                const Text(
                  'Choose a view',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: AdaptiveSegmentedControl(
                    segments: const [
                      AdaptiveSegment(label: 'Today'),
                      AdaptiveSegment(label: 'Upcoming'),
                    ],
                    selectedIndex: _segment,
                    onSegmentSelected: (index) =>
                        setState(() => _segment = index),
                  ),
                ),
                const SizedBox(height: 28),
                const Text(
                  'Activity level',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 12),
                AdaptiveSlider(
                  value: _activity,
                  onChanged: (value) => setState(() => _activity = value),
                ),
                const SizedBox(height: 28),
                Row(
                  children: [
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Notifications',
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Stay up to date',
                            style: TextStyle(color: Color(0xff5d7773)),
                          ),
                        ],
                      ),
                    ),
                    AdaptiveSwitch(
                      value: _notifications,
                      onChanged: (value) =>
                          setState(() => _notifications = value),
                    ),
                  ],
                ),
                const SizedBox(height: 28),
                AdaptiveTextField(
                  controller: _search,
                  hintText: 'Search',
                  onMaterialClear: _search.clear,
                ),
                const SizedBox(height: 28),
                AdaptiveElevatedButton(
                  color: _teal,
                  onPressed: () => _showMessage(
                    'Continue',
                    'View: ${_segment == 0 ? 'Today' : 'Upcoming'}',
                  ),
                  child: const Text(
                    'Continue',
                    style: TextStyle(color: Color(0xffffffff)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
