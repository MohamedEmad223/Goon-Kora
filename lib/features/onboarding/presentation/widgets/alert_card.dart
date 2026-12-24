import 'dart:math' as math;

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:goon_kora/core/helpers/app_assets.dart';
import 'package:goon_kora/core/theme/app_colors.dart';
import 'package:goon_kora/core/theme/app_styles.dart';
import 'package:material_ui/material_ui.dart';

/// A tilted sample notification.
class AlertCard extends StatelessWidget {
  const AlertCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.trailing,
    required this.degrees,
  });

  final String title;
  final String subtitle;
  final String trailing;
  final double degrees;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Transform.rotate(
      angle: degrees * math.pi / 180,
      child: Container(
        width: 292.r,
        height: 72.r,
        padding: EdgeInsets.symmetric(horizontal: 16.r),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(20.r),
          boxShadow: [
            BoxShadow(
              color: AppColors.navy.withValues(alpha: 0.22),
              offset: Offset(0, 10.r),
              blurRadius: 24.r,
            ),
          ],
        ),
        child: Row(
          children: [
            const _AppIcon(),
            SizedBox(width: 12.r),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppStyles.bold15
                        .copyWith(color: colors.onSurface, height: 23 / 15),
                  ),
                  Text(
                    subtitle,
                    style: AppStyles.regular13.copyWith(
                      color: colors.onSurfaceVariant,
                      height: 20 / 13,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              trailing,
              style: AppStyles.display(24, lineHeight: 28)
                  .copyWith(color: colors.onSurface),
            ),
          ],
        ),
      ),
    );
  }
}

class _AppIcon extends StatelessWidget {
  const _AppIcon();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44.r,
      height: 44.r,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.yellow,
        borderRadius: BorderRadius.circular(11.r),
      ),
      child: SvgPicture.asset(AppAssets.logo, height: 29.r),
    );
  }
}
