import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:goon_kora/core/helpers/app_constants.dart';
import 'package:goon_kora/core/helpers/cache_helper.dart';
import 'package:goon_kora/core/theme/app_colors.dart';
import 'package:goon_kora/core/theme/cubit/theme_cubit.dart';
import 'package:goon_kora/features/home/presentation/screens/home_screen.dart';
import 'package:goon_kora/features/splash/presentation/screens/splash_screen.dart';
import 'package:goon_kora/main.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues(
        {AppConstants.onboardingDone: true});
    await CacheHelper().init();
  });

  testWidgets('toggling switches the app theme and is remembered',
      (tester) async {
    await tester.pumpWidget(const GoonKoraApp());
    await tester.pump(SplashScreen.startTimeout);
    await tester.pump(SplashScreen.displayDuration);
    await tester.pumpAndSettle();

    final context = tester.element(find.byType(HomeScreen));
    final cubit = context.read<ThemeCubit>();
    Color background() => Theme.of(context).scaffoldBackgroundColor;

    expect(cubit.state, ThemeMode.system);
    expect(background(), AppColors.backgroundLight);

    await cubit.toggleTheme();
    await tester.pumpAndSettle();
    expect(background(), AppColors.backgroundDark);
    expect(ThemeCubit(CacheHelper()).state, ThemeMode.dark);

    await cubit.toggleTheme();
    await tester.pumpAndSettle();
    expect(background(), AppColors.backgroundLight);
    expect(ThemeCubit(CacheHelper()).state, ThemeMode.light);
  });
}
