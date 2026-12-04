import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';
import 'package:material_ui/material_ui.dart';

/// Shows a platform-styled dialog and returns the value produced by its route.
Future<T?> showAlertDialog<T>({
  /// The context used to find the navigator and theme.
  required BuildContext context,

  /// The dialog's title.
  required String title,

  /// Optional supporting text displayed below the title.
  String? message,

  /// Optional custom content displayed in the dialog.
  Widget? content,

  /// The actions available to dismiss or respond to the dialog.
  required List<AdaptiveDialogAction> actions,
}) => (Theme.of(context).platform == TargetPlatform.iOS)
    ? GlassDialog.show(
        context: context,
        title: title,
        message: message,
        content: content,
        actions: actions
            .map(
              (e) => GlassDialogAction(
                label: e.title,
                isDestructive: e.isDestructive,
                isPrimary: e.isPrimary,
                onPressed: e.onPressed,
              ),
            )
            .toList(),
      )
    : showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(title),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [if (message != null) Text(message), ?content],
          ),
          actions: actions
              .map(
                (e) => TextButton(
                  onPressed: e.onPressed,
                  child: Text(
                    e.title,
                    style: TextStyle(
                      color: e.isDestructive ? Colors.red : null,
                    ),
                  ),
                ),
              )
              .toList(),
        ),
      );

/// A class representing a button in an alert with a title, and a callback.
///
/// Used within by [showAlertDialog] to specify the actions available in the
/// alert.
final class AdaptiveDialogAction {
  final String title;
  final bool isDestructive;
  final bool isPrimary;
  final void Function() onPressed;

  const AdaptiveDialogAction({
    /// The text shown for this action.
    required this.title,

    /// Whether this action represents a destructive choice.
    this.isDestructive = false,

    /// Whether this is the primary action. Liquid Glass emphasizes this flag;
    /// the Material dialog currently does not.
    this.isPrimary = false,

    /// Called when the action is selected.
    required this.onPressed,
  });
}
