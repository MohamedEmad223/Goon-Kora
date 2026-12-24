import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:goon_kora/configs/routes/routes.dart';
import 'package:goon_kora/core/helpers/cache_helper.dart';
import 'package:goon_kora/features/home/presentation/cubit/matches_cubit.dart';
import 'package:goon_kora/features/home/presentation/screens/home_screen.dart';
import 'package:goon_kora/features/onboarding/presentation/cubit/onboarding_cubit.dart';
import 'package:goon_kora/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:goon_kora/features/splash/presentation/screens/splash_screen.dart';
import 'package:material_ui/material_ui.dart';

class AppRoutes {
  Route? generateRoute(RouteSettings routeSettings) {
    switch (routeSettings.name) {
      case Routes.splash:
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (context) => const SplashScreen(),
        );
      case Routes.onboarding:
        return _fadeRoute(
          routeSettings,
          BlocProvider(
            create: (_) => OnboardingCubit(CacheHelper()),
            child: const OnboardingScreen(),
          ),
        );
      case Routes.home:
        return _fadeRoute(
          routeSettings,
          BlocProvider(
            create: (_) => MatchesCubit(),
            child: const HomeScreen(),
          ),
        );
    }
    return null;
  }

  Route _fadeRoute(RouteSettings settings, Widget screen) {
    return PageRouteBuilder(
      settings: settings,
      transitionDuration: const Duration(milliseconds: 450),
      pageBuilder: (_, _, _) => screen,
      transitionsBuilder: (_, animation, _, child) => FadeTransition(
        opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
        child: child,
      ),
    );
  }
}
