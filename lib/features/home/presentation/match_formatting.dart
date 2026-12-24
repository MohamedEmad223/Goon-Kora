import 'package:material_ui/material_ui.dart';

extension KickoffFormatting on TimeOfDay {
  /// The time on a 12-hour clock with Western digits, such as "9:30".
  String get clock => '$hourOfPeriod:${minute.toString().padLeft(2, '0')}';

  String get periodLabel => period == DayPeriod.am ? 'صباحاً' : 'مساءً';
}
