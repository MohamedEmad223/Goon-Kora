import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goon_kora/configs/routes/app_routes.dart';
import 'package:goon_kora/configs/routes/routes.dart';
import 'package:goon_kora/core/helpers/cache_helper.dart';
import 'package:goon_kora/core/theme/app_theme.dart';
import 'package:goon_kora/core/theme/cubit/theme_cubit.dart';
import 'package:goon_kora/features/splash/presentation/screens/splash_screen.dart';
import 'package:material_ui/material_ui.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CacheHelper().init();
  await SplashScreen.precacheArtwork();
  runApp(const GoonKoraApp());
}

class GoonKoraApp extends StatelessWidget {
  const GoonKoraApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ThemeCubit(CacheHelper()),
      child: ScreenUtilInit(
        // Size of the screen in the UI design (width, height).
        designSize: const Size(375, 812),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) => BlocBuilder<ThemeCubit, ThemeMode>(
          builder: (context, themeMode) => MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Goon Kora',
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: themeMode,
            initialRoute: Routes.splash,
            onGenerateRoute: AppRoutes().generateRoute,
          ),
        ),
      ),
    );
  }
}
