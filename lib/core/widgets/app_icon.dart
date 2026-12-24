import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

/// An icon from the app's artwork, optionally in a single [color].
class AppIcon extends StatelessWidget {
  const AppIcon(this.asset, {super.key, required this.size, this.color});

  final String asset;

  /// Width and height in design pixels.
  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final color = this.color;
    return SvgPicture.asset(
      asset,
      width: size.r,
      height: size.r,
      colorFilter:
          color == null ? null : ColorFilter.mode(color, BlendMode.srcIn),
    );
  }
}
