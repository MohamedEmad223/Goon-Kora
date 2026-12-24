import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goon_kora/core/theme/app_styles.dart';
import 'package:material_ui/material_ui.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../onboarding_palette.dart';

class SkipButton extends StatelessWidget {
  const SkipButton({super.key, required this.color, required this.onPressed});

  final Color color;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        foregroundColor: color,
        padding: EdgeInsets.symmetric(horizontal: 12.r),
        textStyle: AppStyles.semiBold15,
      ),
      child: const Text('تخطي'),
    );
  }
}

/// Page dots and the main button.
class OnboardingControls extends StatelessWidget {
  const OnboardingControls({
    super.key,
    required this.controller,
    required this.pageCount,
    required this.palette,
    required this.label,
    required this.onPressed,
  });

  final PageController controller;
  final int pageCount;
  final OnboardingPalette palette;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ExcludeSemantics(
          child: SmoothPageIndicator(
            controller: controller,
            count: pageCount,
            effect: ExpandingDotsEffect(
              dotWidth: 12.r,
              dotHeight: 8.r,
              radius: 4.r,
              spacing: 8.r,
              expansionFactor: 32 / 12,
              dotColor: palette.dot,
              activeDotColor: palette.activeDot,
            ),
          ),
        ),
        SizedBox(height: 18.r),
        SizedBox(
          width: double.infinity,
          height: 56.r,
          child: FilledButton(
            onPressed: onPressed,
            style: FilledButton.styleFrom(
              backgroundColor: palette.button,
              foregroundColor: palette.buttonText,
              textStyle: AppStyles.bold17,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18.r),
              ),
            ),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              child: Text(
                label,
                key: ValueKey(label),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
