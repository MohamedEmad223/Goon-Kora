import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:goon_kora/configs/routes/routes.dart';
import 'package:goon_kora/core/helpers/cache_helper.dart';
import 'package:goon_kora/core/models/football_match.dart';
import 'package:goon_kora/features/home/presentation/cubit/matches_cubit.dart';
import 'package:goon_kora/features/home/presentation/screens/home_screen.dart';
import 'package:goon_kora/features/match/presentation/cubit/match_cubit.dart';
import 'package:goon_kora/features/match/presentation/screens/match_screen.dart';
import 'package:goon_kora/features/onboarding/presentation/cubit/onboarding_cubit.dart';
import 'package:goon_kora/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:goon_kora/features/predictions/data/saved_predictions.dart';
import 'package:goon_kora/features/predictions/presentation/cubit/predictions_cubit.dart';
import 'package:goon_kora/features/splash/presentation/screens/splash_screen.dart';
import 'package:goon_kora/features/standings/presentation/cubit/standings_cubit.dart';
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
          MultiBlocProvider(
            providers: [
              BlocProvider(create: (_) => MatchesCubit()),
              BlocProvider(create: (_) => StandingsCubit()),
              BlocProvider(
                create: (_) =>
                    PredictionsCubit(SavedPredictions(CacheHelper())),
              ),
            ],
            child: const HomeScreen(),
          ),
        );
      case Routes.match:
        final match = routeSettings.arguments! as FootballMatch;
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (context) => BlocProvider(
            create: (_) => MatchCubit(CacheHelper(), match),
            child: const MatchScreen(),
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
