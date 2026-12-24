import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// A colored area at the top of a screen, reaching behind the status bar.
class ScreenHeader extends StatelessWidget {
  const ScreenHeader({
    super.key,
    required this.color,
    required this.padding,
    required this.child,
  });

  final Color color;

  /// The top padding only applies where the status bar is shorter than it.
  final EdgeInsets padding;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final isDark =
        ThemeData.estimateBrightnessForColor(color) == Brightness.dark;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
      child: ColoredBox(
        color: color,
        child: SafeArea(
          bottom: false,
          minimum: EdgeInsets.only(top: padding.top),
          child: Padding(padding: padding.copyWith(top: 0), child: child),
        ),
      ),
    );
  }
}
