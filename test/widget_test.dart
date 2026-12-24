import 'package:flutter_test/flutter_test.dart';
import 'package:goon_kora/core/helpers/app_constants.dart';
import 'package:goon_kora/core/helpers/cache_helper.dart';
import 'package:goon_kora/core/theme/app_colors.dart';
import 'package:goon_kora/features/home/presentation/screens/home_screen.dart';
import 'package:goon_kora/features/splash/presentation/screens/splash_screen.dart';
import 'package:goon_kora/main.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  for (final (mode, background) in [
    (ThemeMode.light, AppColors.yellow),
    (ThemeMode.dark, AppColors.navyDeep),
  ]) {
    testWidgets('${mode.name} splash shows, then opens home', (tester) async {
      SharedPreferences.setMockInitialValues(
          {AppConstants.themeMode: mode.name});
      await CacheHelper().init();

      await tester.pumpWidget(const GoonKoraApp());
      await tester.pump();

      final scaffold = tester.widget<Scaffold>(find.descendant(
          of: find.byType(SplashScreen), matching: find.byType(Scaffold)));
      expect(scaffold.backgroundColor, background);
      expect(find.byType(HomeScreen), findsNothing);

      await tester.pump(SplashScreen.displayDuration);
      await tester.pumpAndSettle();
      expect(find.byType(SplashScreen), findsNothing);
      expect(find.byType(HomeScreen), findsOneWidget);
    });
  }
}
