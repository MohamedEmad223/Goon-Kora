import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:goon_kora/core/helpers/app_assets.dart';
import 'package:material_ui/material_ui.dart';

import '../onboarding_palette.dart';
import 'alert_card.dart';
import 'onboarding_page.dart';
import 'page_parallax.dart';

/// Page 1: goal alerts.
class AlertsPage extends StatelessWidget {
  const AlertsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return OnboardingArtworkPage(
      palette: isDark
          ? OnboardingPalette.alertsDark
          : OnboardingPalette.alertsLight,
      artwork: const _Artwork(),
      title: 'الجول يوصلك\nوإنت مكانك',
      text: 'مين جاب، ومين صنع، والنتيجة بقت كام.',
    );
  }
}

class _Artwork extends StatelessWidget {
  const _Artwork();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 390.r,
      height: 410.r,
      child: Stack(
        // The ball runs off the left edge and up behind the skip button.
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: -110.r,
            top: -24.r,
            child: PageParallax(
              distance: -80,
              child: SvgPicture.asset(
                AppAssets.ball,
                width: 430.r,
                height: 430.r,
              ),
            ),
          ),
          Positioned(
            top: 96.r,
            right: 24.r,
            child: const PageParallax(
              distance: 80,
              child: AlertCard(
                title: 'جول! علي رمزي',
                subtitle: 'أسيست: كريم الشامي',
                trailing: '2 : 1',
                degrees: -3,
              ),
            ),
          ),
          Positioned(
            top: 204.r,
            right: 58.r,
            child: const PageParallax(
              distance: 180,
              child: AlertCard(
                title: 'مروان عادل عادلها',
                subtitle: 'أسيست: سيف الجندي',
                trailing: '1 : 1',
                degrees: 2,
              ),
            ),
          ),
          Positioned(
            top: 312.r,
            right: 30.r,
            child: const PageParallax(
              distance: 280,
              child: AlertCard(
                title: 'التشكيل نزل',
                subtitle: 'نسور الدلتا جاهزين',
                trailing: '8:00',
                degrees: -1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
