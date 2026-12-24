import 'package:goon_kora/configs/routes/routes.dart';
import 'package:goon_kora/features/home/presentation/screens/home_screen.dart';
import 'package:material_ui/material_ui.dart';

class AppRoutes {
  Route? generateRoute(RouteSettings routeSettings) {
    switch (routeSettings.name) {
      case Routes.home:
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (context) => const HomeScreen(),
        );
    }
    return null;
  }
}
