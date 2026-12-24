import 'package:material_ui/material_ui.dart';

class Team {
  const Team({
    required this.id,
    required this.name,
    required this.lightKit,
    required this.darkKit,
  });

  final String id;
  final String name;

  /// Shirt colors that stay visible on light and on dark cards.
  final TeamKit lightKit;
  final TeamKit darkKit;
}

class TeamKit {
  const TeamKit(this.shirt, this.stripe);

  final Color shirt;
  final Color stripe;
}
