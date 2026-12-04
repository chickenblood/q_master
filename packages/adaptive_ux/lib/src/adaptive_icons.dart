import 'dart:io' show Platform;

import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoIcons;
import 'package:material_ui/material_ui.dart';

import 'adaptive_platform.dart';

/// Platform-specific icons for common actions and app content.
///
/// Methods that accept a [BuildContext] follow the platform selected by the
/// active theme. Getters use the host platform instead.
final class AdaptiveIcons {
  /// The add icon for the active platform.
  static IconData add(
    /// The context used to determine the active platform.
    BuildContext context,
  ) => isMaterialPlatform(context) ? Icons.add : CupertinoIcons.add;

  /// The back-navigation icon for the active platform.
  static IconData back(
    /// The context used to determine the active platform.
    BuildContext context,
  ) => isMaterialPlatform(context) ? Icons.arrow_back : CupertinoIcons.back;

  /// The checkmark icon for the active platform.
  static IconData checkMark(
    /// The context used to determine the active platform.
    BuildContext context,
  ) => isMaterialPlatform(context) ? Icons.check : CupertinoIcons.check_mark;

  /// The delete icon for the active platform.
  static IconData delete(
    /// The context used to determine the active platform.
    BuildContext context,
  ) => isMaterialPlatform(context) ? Icons.delete : CupertinoIcons.delete;

  /// The edit icon for the active platform.
  static IconData edit(
    /// The context used to determine the active platform.
    BuildContext context,
  ) => isMaterialPlatform(context) ? Icons.edit : CupertinoIcons.pencil;

  /// The settings icon for the active platform.
  static IconData gearSolid(
    /// The context used to determine the active platform.
    BuildContext context,
  ) => isMaterialPlatform(context) ? Icons.settings : CupertinoIcons.gear_solid;

  /// The information icon for the active platform.
  static IconData info(
    /// The context used to determine the active platform.
    BuildContext context,
  ) => isMaterialPlatform(context) ? Icons.info : CupertinoIcons.info;

  /// The play-arrow icon for the active platform.
  static IconData playArrowSolid(
    /// The context used to determine the active platform.
    BuildContext context,
  ) => isMaterialPlatform(context)
      ? Icons.play_arrow
      : CupertinoIcons.play_arrow_solid;

  /// The play-in-a-circle icon for the active platform.
  static IconData playCircle(
    /// The context used to determine the active platform.
    BuildContext context,
  ) => isMaterialPlatform(context)
      ? Icons.play_circle_outline
      : CupertinoIcons.play_circle;

  /// The refresh icon for the active platform.
  static IconData refresh(
    /// The context used to determine the active platform.
    BuildContext context,
  ) => isMaterialPlatform(context) ? Icons.refresh : CupertinoIcons.refresh;

  /// The bold refresh icon for the active platform.
  static IconData refreshBold(
    /// The context used to determine the active platform.
    BuildContext context,
  ) =>
      isMaterialPlatform(context) ? Icons.refresh : CupertinoIcons.refresh_bold;

  /// The share icon for the active platform.
  static IconData share(
    /// The context used to determine the active platform.
    BuildContext context,
  ) => isMaterialPlatform(context) ? Icons.share : CupertinoIcons.share;

  /// The platform-specific icon for creating a new item.
  static IconData get create =>
      Platform.isIOS ? CupertinoIcons.create : Icons.note_add;

  /// The platform-specific timer icon.
  static IconData get timer =>
      Platform.isIOS ? CupertinoIcons.stopwatch : Icons.timer;

  /// The workout-history icon.
  static IconData get history =>
      /*Platform.isIOS ? CupertinoIcons.speedometer :*/ Icons.fitness_center;

  /// The sports icon.
  static IconData get sports =>
      /*Platform.isIOS ? CupertinoIcons.sportscourt :*/ Icons.sports_soccer;

  /// The platform-specific close icon.
  static IconData get close =>
      Platform.isIOS ? CupertinoIcons.xmark : Icons.close;

  /// The platform-specific more-options icon.
  static IconData get more =>
      Platform.isIOS ? CupertinoIcons.ellipsis : Icons.more_vert;

  /// The platform-specific location icon.
  static IconData get location =>
      Platform.isIOS ? CupertinoIcons.compass : Icons.location_on;

  /// The platform-specific pause-in-a-circle icon.
  static IconData get pauseCircle =>
      Platform.isIOS ? CupertinoIcons.pause_circle : Icons.pause_circle_filled;

  /// The platform-specific paste icon.
  static IconData get paste =>
      Platform.isIOS ? CupertinoIcons.doc_on_clipboard : Icons.content_paste;

  /// The platform-specific microphone icon.
  static IconData get microphone =>
      Platform.isIOS ? CupertinoIcons.mic_fill : Icons.mic;

  /// The platform-specific sparkle icon.
  static IconData get sparkles =>
      Platform.isIOS ? CupertinoIcons.sparkles : Icons.auto_awesome;

  /// The platform-specific notes icon.
  static IconData get notes =>
      Platform.isIOS ? CupertinoIcons.doc_text : Icons.description_outlined;

  /// The platform-specific file icon.
  static IconData get file =>
      Platform.isIOS ? CupertinoIcons.doc : Icons.attach_file;
}
