import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoIcons;
import 'package:material_ui/material_ui.dart';

import 'adaptive_platform.dart';

/// Platform-specific icons for common actions and app content.
///
/// Methods follow the platform selected by the active theme, using Material
/// on web.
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

  /// The share icon for the active platform.
  static IconData share(
    /// The context used to determine the active platform.
    BuildContext context,
  ) => isMaterialPlatform(context) ? Icons.share : CupertinoIcons.share;

  /// The platform-specific close icon.
  static IconData close(
    /// The context used to determine the active platform.
    BuildContext context,
  ) => isMaterialPlatform(context) ? Icons.close : CupertinoIcons.xmark;

  /// The platform-specific more-options icon.
  static IconData more(
    /// The context used to determine the active platform.
    BuildContext context,
  ) => isMaterialPlatform(context) ? Icons.more_vert : CupertinoIcons.ellipsis;

  /// The platform-specific pause-in-a-circle icon.
  static IconData pauseCircle(
    /// The context used to determine the active platform.
    BuildContext context,
  ) => isMaterialPlatform(context)
      ? Icons.pause_circle_filled
      : CupertinoIcons.pause_circle;

  /// The platform-specific paste icon.
  static IconData paste(
    /// The context used to determine the active platform.
    BuildContext context,
  ) => isMaterialPlatform(context)
      ? Icons.content_paste
      : CupertinoIcons.doc_on_clipboard;

  /// The platform-specific microphone icon.
  static IconData microphone(
    /// The context used to determine the active platform.
    BuildContext context,
  ) => isMaterialPlatform(context) ? Icons.mic : CupertinoIcons.mic_fill;

  /// The platform-specific sparkle icon.
  static IconData sparkles(
    /// The context used to determine the active platform.
    BuildContext context,
  ) => isMaterialPlatform(context)
      ? Icons.auto_awesome
      : CupertinoIcons.sparkles;

  /// The platform-specific notes icon.
  static IconData notes(
    /// The context used to determine the active platform.
    BuildContext context,
  ) => isMaterialPlatform(context)
      ? Icons.description_outlined
      : CupertinoIcons.doc_text;

  /// The platform-specific file icon.
  static IconData file(
    /// The context used to determine the active platform.
    BuildContext context,
  ) => isMaterialPlatform(context) ? Icons.attach_file : CupertinoIcons.doc;
}
