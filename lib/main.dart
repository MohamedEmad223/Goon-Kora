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
    return MaterialApp(
     debugShowCheckedModeBanner: false,
      title: 'Goon Kora',
      home: const HomeScreen(),
    );
  }
}


