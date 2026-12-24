import 'dart:math' as math;

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goon_kora/core/theme/app_colors.dart';
import 'package:goon_kora/core/theme/app_styles.dart';
import 'package:material_ui/material_ui.dart';

import '../onboarding_palette.dart';
import 'onboarding_page.dart';
import 'page_parallax.dart';

/// Page 3: predictions with friends.
class PredictionsPage extends StatelessWidget {
  const PredictionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return OnboardingArtworkPage(
      palette: isDark
          ? OnboardingPalette.predictionsDark
          : OnboardingPalette.predictionsLight,
      artwork: const _Artwork(),
      title: 'توقع واغلب شلتك',
      text: 'النتيجة بالظبط 3 نقط، والفايز بس نقطة. والأخير يعزم على القهوة.',
    );
  }
}

class _Artwork extends StatelessWidget {
  const _Artwork();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 342.r,
      child: Column(
        children: [
          SizedBox(height: 8.r),
          PageParallax(
            distance: -60,
            child: Text(
              '+3',
              textDirection: TextDirection.ltr,
              style: AppStyles.display(270, lineHeight: 270)
                  .copyWith(color: AppColors.yellow),
            ),
          ),
          SizedBox(height: 4.r),
          Row(
            children: [
              const Expanded(
                child: PageParallax(
                  distance: 100,
                  child: _ScoreCard(
                    label: 'توقعك',
                    color: Colors.white,
                    textColor: AppColors.navy,
                    degrees: -3,
                  ),
                ),
              ),
              SizedBox(width: 14.r),
              const Expanded(
                child: PageParallax(
                  distance: 220,
                  child: _ScoreCard(
                    label: 'النتيجة',
                    color: AppColors.navy,
                    textColor: Colors.white,
                    degrees: 3,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ScoreCard extends StatelessWidget {
  const _ScoreCard({
    required this.label,
    required this.color,
    required this.textColor,
    required this.degrees,
  });

  final String label;
  final Color color;
  final Color textColor;
  final double degrees;

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: degrees * math.pi / 180,
      child: Container(
        padding: EdgeInsets.only(top: 14.r, bottom: 6.r),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(24.r),
        ),
        child: Column(
          children: [
            Text(
              label,
              style: AppStyles.semiBold14
                  .copyWith(color: textColor, height: 22 / 14),
            ),
            Text(
              '2 : 1',
              style: AppStyles.display(60, lineHeight: 72)
                  .copyWith(color: textColor),
            ),
          ],
        ),
      ),
    );
  }
}
