import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:goon_kora/core/helpers/app_assets.dart';
import 'package:goon_kora/core/helpers/app_constants.dart';
import 'package:goon_kora/core/helpers/cache_helper.dart';
import 'package:goon_kora/core/theme/app_fonts.dart';
import 'package:goon_kora/features/splash/presentation/screens/splash_screen.dart';
import 'package:goon_kora/main.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Loads the app's fonts, because the default test font is much wider, and its
/// artwork.
Future<void> loadAppAssets() async {
  await (FontLoader(AppFonts.display)
        ..addFont(rootBundle.load('assets/fonts/Lalezar-Regular.ttf')))
      .load();
  await (FontLoader(AppFonts.body)
        ..addFont(rootBundle.load('assets/fonts/ReadexPro-Variable.ttf')))
      .load();
  await AppAssets.precacheSvgs();
}

/// Starts the app after onboarding and waits for the home screen.
Future<void> openHome(
  WidgetTester tester, {
  ThemeMode mode = ThemeMode.light,
  Size size = const Size(390, 844),
  Map<String, Object> saved = const {},
}) async {
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  SharedPreferences.setMockInitialValues({
    AppConstants.onboardingDone: true,
    AppConstants.themeMode: mode.name,
    ...saved,
  });
  await CacheHelper().init();
  await tester.pumpWidget(const GoonKoraApp());
  await tester.pump(SplashScreen.startTimeout);
  await tester.pump(SplashScreen.displayDuration);
  await tester.pumpAndSettle();
}

Future<void> tapText(WidgetTester tester, String text) async {
  final target = find.text(text).first;
  await tester.ensureVisible(target);
  await tester.pumpAndSettle();
  await tester.tap(target);
  await tester.pumpAndSettle();
}

Future<void> tapLabel(WidgetTester tester, String label) async {
  final target = find.bySemanticsLabel(label);
  await tester.ensureVisible(target);
  await tester.pumpAndSettle();
  await tester.tap(target);
  await tester.pumpAndSettle();
}

/// Screens that text is most likely to overflow on.
const List<Size> difficultSizes = [
  Size(320, 568),
  Size(844, 390),
  Size(1024, 1366),
];

void useLargeText(WidgetTester tester) {
  tester.platformDispatcher.textScaleFactorTestValue = 2;
  addTearDown(tester.platformDispatcher.clearAllTestValues);
}
