import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goon_kora/core/theme/app_styles.dart';
import 'package:material_ui/material_ui.dart';

import '../onboarding_palette.dart';
import 'page_parallax.dart';

/// Space the pages leave free for the fixed skip and next buttons.
class OnboardingInsets {
  OnboardingInsets._();

  static double get side => 24.r;
  static double get skipHeight => 44.r;
  static double get _controlsHeight => 102.r;

  static double top(BuildContext context) =>
      _atLeast(MediaQuery.paddingOf(context).top, 20.r);

  static double bottom(BuildContext context) =>
      _atLeast(MediaQuery.paddingOf(context).bottom, 32.r);

  static double belowSkip(BuildContext context) => top(context) + skipHeight;

  static double aboveControls(BuildContext context) =>
      bottom(context) + _controlsHeight;

  static double _atLeast(double value, double minimum) =>
      value < minimum ? minimum : value;
}

/// Artwork on top with a title and text below it.
class OnboardingArtworkPage extends StatelessWidget {
  const OnboardingArtworkPage({
    super.key,
    required this.palette,
    required this.artwork,
    required this.title,
    required this.text,
  });

  final OnboardingPalette palette;

  /// Shrinks when the screen is too short for it.
  final Widget artwork;
  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: OnboardingInsets.belowSkip(context),
        bottom: OnboardingInsets.aboveControls(context),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: ExcludeSemantics(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.topCenter,
                child: MediaQuery.withNoTextScaling(child: artwork),
              ),
            ),
          ),
          SizedBox(height: 12.r),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: OnboardingInsets.side),
            child: OnboardingText(
              palette: palette,
              title: title,
              text: text,
              gap: 10.r,
            ),
          ),
        ],
      ),
    );
  }
}

class OnboardingText extends StatelessWidget {
  const OnboardingText({
    super.key,
    required this.palette,
    required this.title,
    required this.text,
    required this.gap,
  });

  final OnboardingPalette palette;
  final String title;
  final String text;
  final double gap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PageParallax(
          distance: 60,
          child: Semantics(
            header: true,
            child: Text(
              title,
              style: AppStyles.display(52, lineHeight: 58)
                  .copyWith(color: palette.title),
            ),
          ),
        ),
        SizedBox(height: gap),
        PageParallax(
          distance: 120,
          child: Text(
            text,
            style: AppStyles.regular16.copyWith(
              color: palette.text,
              height: 27 / 16,
              leadingDistribution: TextLeadingDistribution.even,
            ),
          ),
        ),
      ],
    );
  }
}
