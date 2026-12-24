import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:goon_kora/configs/routes/routes.dart';
import 'package:goon_kora/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  static const Duration displayDuration = Duration(seconds: 2);

  static const String _logoLight = 'assets/images/logo_light.svg';
  static const String _logoDark = 'assets/images/logo_dark.svg';
  static const String _wordmark = 'assets/images/wordmark.svg';
  static const String _tagline = 'assets/images/tagline.svg';

  /// Loads the artwork ahead of time so it doesn't pop in after launch.
  static Future<void> precacheArtwork() async {
    await Future.wait([
      for (final asset in [_logoLight, _logoDark, _wordmark, _tagline])
        _precache(SvgAssetLoader(asset)),
    ]);
  }

  static Future<void> _precache(SvgAssetLoader loader) => svg.cache
      .putIfAbsent(loader.cacheKey(null), () => loader.loadBytes(null));

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  // Size of the splash design. Everything below is positioned inside it, and
  // the whole canvas is scaled to fit the screen.
  static const Size _designSize = Size(390, 844);

  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(SplashScreen.displayDuration, () {
      Navigator.of(context).pushReplacementNamed(Routes.home);
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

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
                      isDark
                          ? SplashScreen._logoDark
                          : SplashScreen._logoLight,
                      top: 190,
                      height: 299,
                    ),
                    _artwork(
                      SplashScreen._wordmark,
                      top: 535,
                      height: 80,
                      color: isDark ? AppColors.yellow : AppColors.navy,
                    ),
                    _artwork(
                      SplashScreen._tagline,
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
    Color? color,
  }) {
    return Positioned(
      top: top,
      left: 0,
      right: 0,
      height: height,
      child: SvgPicture.asset(
        asset,
        excludeFromSemantics: true,
        colorFilter:
            color == null ? null : ColorFilter.mode(color, BlendMode.srcIn),
      ),
    );
  }
}
