import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:goon_kora/configs/routes/routes.dart';
import 'package:goon_kora/core/helpers/app_assets.dart';
import 'package:goon_kora/core/helpers/app_constants.dart';
import 'package:goon_kora/core/helpers/cache_helper.dart';
import 'package:goon_kora/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

import '../widgets/dropping_ball.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  static const Duration displayDuration = Duration(milliseconds: 2400);

  /// The longest wait for the first frame to reach the screen.
  static const Duration startTimeout = Duration(seconds: 1);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  // Size of the splash design. Everything below is positioned inside it, and
  // the whole canvas is scaled to fit the screen.
  static const Size _designSize = Size(390, 844);

  // Where the ball rests inside the letter.
  static final Rect _ballRect = Rect.fromCircle(
    center: const Offset(244.6, 370.2),
    radius: 47,
  );

  Timer? _timer;
  bool _hasStarted = false;

  @override
  void initState() {
    super.initState();
    _start();
  }

  /// Waits until the splash is really on screen, so a slow launch doesn't hide
  /// the start of the animation.
  Future<void> _start() async {
    await WidgetsBinding.instance.waitUntilFirstFrameRasterized
        .timeout(SplashScreen.startTimeout, onTimeout: () {});
    if (!mounted) return;
    setState(() => _hasStarted = true);
    _timer = Timer(SplashScreen.displayDuration, _openNextScreen);
  }

  void _openNextScreen() {
    final onboardingDone =
        CacheHelper().getData(key: AppConstants.onboardingDone) == true;
    Navigator.of(context).pushReplacementNamed(
      onboardingDone ? Routes.home : Routes.onboarding,
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final logoColor = isDark ? AppColors.yellow : AppColors.navy;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: isDark ? AppColors.navyDeep : AppColors.yellow,
        body: Semantics(
          label: 'جووون، كل جول، ومين عمله',
          textDirection: TextDirection.rtl,
          image: true,
          child: SizedBox.expand(
            child: FittedBox(
              child: SizedBox.fromSize(
                size: _designSize,
                child: Stack(
                  children: [
                    _artwork(
                      AppAssets.logoLetter,
                      top: 190,
                      height: 299,
                      color: logoColor,
                    ),
                    Positioned.fromRect(
                      rect: _ballRect,
                      child: DroppingBall(isDropping: _hasStarted),
                    ),
                    _artwork(
                      AppAssets.wordmark,
                      top: 535,
                      height: 80,
                      color: logoColor,
                    ),
                    _artwork(
                      AppAssets.tagline,
                      top: 764,
                      height: 23,
                      color: isDark ? AppColors.offWhite : AppColors.navy,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _artwork(
    String asset, {
    required double top,
    required double height,
    required Color color,
  }) {
    return Positioned(
      top: top,
      left: 0,
      right: 0,
      height: height,
      child: SvgPicture.asset(
        asset,
        excludeFromSemantics: true,
        colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
      ),
    );
  }
}
