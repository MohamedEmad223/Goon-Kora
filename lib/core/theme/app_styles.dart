import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

/// Text styles without colors, so text follows the active theme.
///
/// These are getters because `.sp` depends on the current screen size.
class AppStyles {
  AppStyles._();

  static TextStyle get bold24 =>
      TextStyle(fontSize: 24.sp, fontWeight: FontWeight.w700);

  static TextStyle get semiBold20 =>
      TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w600);

  static TextStyle get semiBold16 =>
      TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600);

  static TextStyle get regular16 =>
      TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w400);

  static TextStyle get regular14 =>
      TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w400);

  static TextStyle get regular12 =>
      TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w400);
}
