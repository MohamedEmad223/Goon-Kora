import 'package:goon_kora/core/theme/app_styles.dart';
import 'package:material_ui/material_ui.dart';

/// Stands in for a tab that hasn't been built yet.
class ComingSoonView extends StatelessWidget {
  const ComingSoonView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text('قريباً', style: AppStyles.display(24, lineHeight: 30)),
    );
  }
}
