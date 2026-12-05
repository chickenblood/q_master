import 'package:adaptive_ux/adaptive_ux.dart';
import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoIcons;
import 'package:material_ui/material_ui.dart';

/// Q Master-specific icons alongside the shared adaptive icon set.
extension QMasterIcons on AdaptiveIcons {
  /// The platform-specific icon for creating a new item.
  static IconData create(BuildContext context) =>
      isMaterialPlatform(context) ? Icons.note_add : CupertinoIcons.create;

  /// The platform-specific timer icon.
  static IconData timer(BuildContext context) =>
      isMaterialPlatform(context) ? Icons.timer : CupertinoIcons.stopwatch;

  /// The bold refresh icon for the active platform.
  static IconData refreshBold(BuildContext context) =>
      isMaterialPlatform(context) ? Icons.refresh : CupertinoIcons.refresh_bold;

  /// The platform-specific location icon.
  static IconData location(BuildContext context) =>
      isMaterialPlatform(context) ? Icons.location_on : CupertinoIcons.compass;

  /// The workout-history icon.
  static IconData get history => Icons.fitness_center;

  /// The sports icon.
  static IconData get sports => Icons.sports_soccer;
}
