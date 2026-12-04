import 'package:flutter/services.dart' show TextInputFormatter;
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';
import 'package:material_ui/material_ui.dart';

import 'adaptive_platform_widget.dart';

/// Navigation text field that adapts to iOS Liquid Glass or Material style.
///
/// Use this widget for text fields in app bars and bottom bars that need to
/// match the platform's style.
final class AdaptiveNavTextField extends StatelessWidget {
  final String? label;
  final TextEditingController? controller;
  final bool enabled;
  final EdgeInsets padding;
  final FocusNode? focusNode;
  final TextStyle? textStyle;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final bool? obscureText;
  final int? maxLines;
  final int? minLines;
  final int? maxLength;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final List<TextInputFormatter>? inputFormatters;
  final TextCapitalization? textCapitalization;
  final bool? readOnly;
  final bool? autofocus;
  final TapRegionCallback? onTapOutside;

  const AdaptiveNavTextField({
    super.key,

    /// The field's label on Material and placeholder on iOS.
    this.label,

    /// Controls the text being edited.
    this.controller,

    /// Whether the field accepts input.
    this.enabled = true,

    /// Space around the field's content.
    this.padding = EdgeInsets.zero,

    /// The node used to manage keyboard focus.
    this.focusNode,

    /// The style applied to the entered text.
    this.textStyle,

    /// An optional widget displayed before the text.
    this.prefixIcon,

    /// An optional widget displayed after the text.
    this.suffixIcon,

    /// The type of keyboard to display.
    this.keyboardType,

    /// The action button shown on the keyboard.
    this.textInputAction,

    /// Whether to obscure the text, such as for a password.
    this.obscureText,

    /// The maximum number of lines. Defaults to one.
    this.maxLines = 1,

    /// The minimum number of lines to occupy.
    this.minLines,

    /// The maximum number of characters allowed.
    this.maxLength,

    /// Called when the field's value changes.
    this.onChanged,

    /// Called when the user submits the field.
    this.onSubmitted,

    /// Formatters applied to user input.
    this.inputFormatters,

    /// How the entered text is capitalized.
    this.textCapitalization,

    /// Whether the text can be changed by the user.
    this.readOnly,

    /// Whether to focus this field automatically.
    this.autofocus,

    /// Called when a tap occurs outside the field.
    this.onTapOutside,
  });
  @override
  Widget build(BuildContext context) => AdaptivePlatformWidget(
    cupertino: (_) => GlassTextField(
      controller: controller,
      enabled: enabled,
      padding: padding,
      focusNode: focusNode,
      textStyle: textStyle,
      placeholder: label,
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      obscureText: obscureText ?? false,
      maxLines: maxLines ?? 1,
      minLines: minLines,
      maxLength: maxLength,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      inputFormatters: inputFormatters,
      textCapitalization: textCapitalization ?? TextCapitalization.none,
      readOnly: readOnly ?? false,
      autofocus: autofocus ?? false,
      onTapOutside: onTapOutside,
    ),
    material: (_) => Material(
      type: MaterialType.transparency,
      child: TextField(
        controller: controller,
        enabled: enabled,
        focusNode: focusNode,
        style: textStyle,
        keyboardType: keyboardType,
        textInputAction: textInputAction,
        obscureText: obscureText ?? false,
        maxLines: maxLines,
        minLines: minLines,
        maxLength: maxLength,
        onChanged: onChanged,
        onSubmitted: onSubmitted,
        inputFormatters: inputFormatters,
        textCapitalization: textCapitalization ?? TextCapitalization.none,
        readOnly: readOnly ?? false,
        autofocus: autofocus ?? false,
        onTapOutside: onTapOutside,
        decoration: InputDecoration(
          labelText: label,
          contentPadding: padding,
          prefixIcon: prefixIcon,
          suffixIcon: suffixIcon,
        ),
      ),
    ),
  );
}
