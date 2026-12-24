import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:goon_kora/core/helpers/app_constants.dart';
import 'package:goon_kora/core/helpers/cache_helper.dart';
import 'package:goon_kora/core/theme/app_fonts.dart';
import 'package:goon_kora/features/home/presentation/screens/home_screen.dart';
import 'package:goon_kora/features/onboarding/presentation/screens/onboarding_screen.dart';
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
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await CacheHelper().init();
  });

  Future<void> openOnboarding(WidgetTester tester) async {
    await tester.pumpWidget(const GoonKoraApp());
    await tester.pump(SplashScreen.startTimeout);
    await tester.pump(SplashScreen.displayDuration);
    await tester.pumpAndSettle();
    expect(find.byType(OnboardingScreen), findsOneWidget);
  }

  Future<void> tapText(WidgetTester tester, String text) async {
    await tester.tap(find.text(text));
    await tester.pumpAndSettle();
  }

  Object? saved(String key) => CacheHelper().getData(key: key);

  testWidgets('finishing saves the chosen team and opens home',
      (tester) async {
    await openOnboarding(tester);

    await tapText(tester, 'اللي بعده');
    expect(find.text('أنا مع نسور الدلتا'), findsOneWidget);

    await tapText(tester, 'نجوم الجيزة');
    await tapText(tester, 'أنا مع نجوم الجيزة');
    await tapText(tester, 'يلا نبدأ');

    expect(find.byType(HomeScreen), findsOneWidget);
    expect(saved(AppConstants.favoriteTeamId), 'giza');
    expect(saved(AppConstants.onboardingDone), true);
  });

  testWidgets('skipping opens home without saving a team', (tester) async {
    await openOnboarding(tester);
    await tapText(tester, 'تخطي');

    expect(find.byType(HomeScreen), findsOneWidget);
    expect(saved(AppConstants.favoriteTeamId), isNull);
    expect(saved(AppConstants.onboardingDone), true);
  });

  testWidgets('pages can be swiped right to left', (tester) async {
    await openOnboarding(tester);
    await tester.fling(find.byType(PageView), const Offset(400, 0), 1000);
    await tester.pumpAndSettle();
    expect(find.text('أنا مع نسور الدلتا'), findsOneWidget);
  });

  for (final size in const [Size(320, 568), Size(844, 390), Size(1024, 1366)]) {
    testWidgets('fits a $size screen with large text', (tester) async {
      tester.view
        ..physicalSize = size
        ..devicePixelRatio = 1
        ..padding = const FakeViewPadding(top: 47, bottom: 34);
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearAllTestValues);

      // Any overflow fails the test.
      await openOnboarding(tester);
      await tapText(tester, 'اللي بعده');
      await tapText(tester, 'أنا مع نسور الدلتا');
      expect(find.text('يلا نبدأ'), findsOneWidget);
    });
  }
}
