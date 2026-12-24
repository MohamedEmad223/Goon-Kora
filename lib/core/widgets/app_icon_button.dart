import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import 'app_icon.dart';

/// An icon with a full-size touch target and a spoken [label].
class AppIconButton extends StatelessWidget {
  const AppIconButton({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
    this.iconSize = 24,
    this.height = 44,
    this.isToggled,
  });

  final String icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
  final double iconSize;
  final double height;

  /// Set for buttons that turn something on or off.
  final bool? isToggled;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      toggled: isToggled,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: SizedBox(
          width: 44.r,
          height: height.r,
          child: Center(child: AppIcon(icon, size: iconSize, color: color)),
        ),
      ),
    );
  }
}
