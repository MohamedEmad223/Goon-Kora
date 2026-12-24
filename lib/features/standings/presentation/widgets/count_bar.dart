import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goon_kora/core/theme/app_palette.dart';
import 'package:material_ui/material_ui.dart';

/// A bar filled from the right by [fraction], from 0 to 1.
class CountBar extends StatelessWidget {
  const CountBar({super.key, required this.fraction});

  final double fraction;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 90.r,
      height: 12.r,
      decoration: _decoration(Theme.of(context).colorScheme.outline),
      child: FractionallySizedBox(
        alignment: AlignmentDirectional.centerStart,
        widthFactor: fraction,
        child: DecoratedBox(
          decoration: _decoration(AppPalette.of(context).bar),
        ),
      ),
    );
  }

  BoxDecoration _decoration(Color color) =>
      BoxDecoration(color: color, borderRadius: BorderRadius.circular(3.r));
}
