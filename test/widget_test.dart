import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:goon_kora/core/helpers/app_constants.dart';
import 'package:goon_kora/core/helpers/cache_helper.dart';
import 'package:goon_kora/core/theme/app_colors.dart';
import 'package:goon_kora/features/home/presentation/screens/home_screen.dart';
import 'package:goon_kora/features/splash/presentation/screens/splash_screen.dart';
import 'package:goon_kora/features/splash/presentation/widgets/dropping_ball.dart';
import 'package:goon_kora/main.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  double ballTop(WidgetTester tester) =>
      tester.getTopLeft(find.descendant(
        of: find.byType(DroppingBall),
        matching: find.byType(SvgPicture),
      )).dy;

  testWidgets('the ball drops into the letter', (tester) async {
    SharedPreferences.setMockInitialValues(
        {AppConstants.onboardingDone: true});
    await CacheHelper().init();
    await tester.pumpWidget(const GoonKoraApp());
    await tester.pump();
    final start = ballTop(tester);
    final rest = tester.getTopLeft(find.byType(DroppingBall)).dy;
    expect(start, lessThan(rest));

    await tester.pump(SplashScreen.startTimeout);
    await tester.pump();
    await tester.pump(DroppingBall.duration);
    expect(ballTop(tester), moreOrLessEquals(rest));
    await tester.pump(SplashScreen.startTimeout);
    await tester.pump(SplashScreen.displayDuration);
    await tester.pumpAndSettle();
  });

  testWidgets('the ball stays still with reduced motion', (tester) async {
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    SharedPreferences.setMockInitialValues(
        {AppConstants.onboardingDone: true});
    await CacheHelper().init();
    await tester.pumpWidget(const GoonKoraApp());
    await tester.pump();

    expect(
      ballTop(tester),
      moreOrLessEquals(tester.getTopLeft(find.byType(DroppingBall)).dy),
    );
    await tester.pump(SplashScreen.startTimeout);
    await tester.pump(SplashScreen.displayDuration);
    await tester.pumpAndSettle();
  });

  for (final (mode, background) in [
    (ThemeMode.light, AppColors.yellow),
    (ThemeMode.dark, AppColors.navyDeep),
  ]) {
    testWidgets('${mode.name} splash shows, then opens home', (tester) async {
      SharedPreferences.setMockInitialValues({
        AppConstants.themeMode: mode.name,
        AppConstants.onboardingDone: true,
      });
      await CacheHelper().init();

      await tester.pumpWidget(const GoonKoraApp());
      await tester.pump();

      final scaffold = tester.widget<Scaffold>(find.descendant(
          of: find.byType(SplashScreen), matching: find.byType(Scaffold)));
      expect(scaffold.backgroundColor, background);
      expect(find.byType(HomeScreen), findsNothing);

      await tester.pump(SplashScreen.startTimeout);
      await tester.pump(SplashScreen.displayDuration);
      await tester.pumpAndSettle();
      expect(find.byType(SplashScreen), findsNothing);
      expect(find.byType(HomeScreen), findsOneWidget);
    });
  }
}
