import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goon_kora/features/home/presentation/screens/home_screen.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const GoonKoraApp());
}

class GoonKoraApp extends StatelessWidget {
  const GoonKoraApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      // Size of the screen in the UI design (width, height).
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Goon Kora',
        home: child,
      ),
      child: const HomeScreen(),
    );
  }
}
