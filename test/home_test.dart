import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:goon_kora/core/helpers/app_assets.dart';
import 'package:goon_kora/core/helpers/app_constants.dart';
import 'package:goon_kora/core/helpers/cache_helper.dart';
import 'package:goon_kora/core/theme/app_fonts.dart';
import 'package:goon_kora/features/home/presentation/widgets/match_row.dart';
import 'package:goon_kora/features/splash/presentation/screens/splash_screen.dart';
import 'package:goon_kora/main.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  // The default test font is much wider than the real ones.
  setUpAll(() async {
    await (FontLoader(AppFonts.display)
          ..addFont(rootBundle.load('assets/fonts/Lalezar-Regular.ttf')))
        .load();
    await (FontLoader(AppFonts.body)
          ..addFont(rootBundle.load('assets/fonts/ReadexPro-Variable.ttf')))
        .load();
    await AppAssets.precacheSvgs();
  });

  Future<void> openHome(
    WidgetTester tester, {
    ThemeMode mode = ThemeMode.light,
    Size size = const Size(390, 844),
  }) async {
    tester.view
      ..physicalSize = size
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({
      AppConstants.onboardingDone: true,
      AppConstants.themeMode: mode.name,
    });
    await CacheHelper().init();
    await tester.pumpWidget(const GoonKoraApp());
    await tester.pump(SplashScreen.startTimeout);
    await tester.pump(SplashScreen.displayDuration);
    await tester.pumpAndSettle();
  }

  Future<void> tapText(WidgetTester tester, String text) async {
    await tester.tap(find.text(text));
    await tester.pumpAndSettle();
  }

  testWidgets('opens on today and switches days', (tester) async {
    await openHome(tester);
    expect(find.text('لايف، الدقيقة 67'), findsOneWidget);
    expect(find.byType(MatchRow), findsNWidgets(4));

    await tapText(tester, 'امبارح');
    expect(find.text('هدف الفوز في الدقيقة 90+4'), findsOneWidget);

    await tapText(tester, 'بكرة');
    expect(find.text('الماتش الكبير'), findsOneWidget);
    expect(find.text('8:00'), findsOneWidget);
  });

  testWidgets('the home team and its score are on the right', (tester) async {
    await openHome(tester);
    double x(String text) => tester.getCenter(find.text(text)).dx;

    expect(x('نسور الدلتا'), greaterThan(x('2')));
    expect(x('2'), greaterThan(x('1')));
    expect(x('1'), greaterThan(x('بحارة إسكندرية')));
    expect(x('فرسان الصعيد'), greaterThan(x('نجوم الجيزة')));
  });

  testWidgets('the selected day survives a tab change', (tester) async {
    await openHome(tester);
    await tapText(tester, 'بكرة');
    await tapText(tester, 'الترتيب');
    expect(find.byType(MatchRow), findsNothing);

    await tapText(tester, 'الماتشات');
    expect(find.text('الماتش الكبير'), findsOneWidget);
  });

  for (final size in const [Size(320, 568), Size(844, 390), Size(1024, 1366)]) {
    testWidgets('fits a $size screen with large text', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearAllTestValues);

      // Any overflow fails the test.
      await openHome(tester, size: size);
      await tapText(tester, 'امبارح');
      await tapText(tester, 'بكرة');
    });
  }
}
