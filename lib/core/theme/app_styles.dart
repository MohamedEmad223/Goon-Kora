import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import 'app_fonts.dart';

/// Text styles without colors, so text follows the active theme.
///
/// These are getters because `.sp` depends on the current screen size.
class AppStyles {
  AppStyles._();

  /// Titles, scores and big numbers. [lineHeight] is in the same units as
  /// [size].
  static TextStyle display(double size, {required double lineHeight}) =>
      TextStyle(
        fontFamily: AppFonts.display,
        fontSize: size.sp,
        height: lineHeight / size,
        leadingDistribution: TextLeadingDistribution.even,
      );

  static TextStyle get bold24 => _body(24, FontWeight.w700);
  static TextStyle get bold17 => _body(17, FontWeight.w700);
  static TextStyle get bold16 => _body(16, FontWeight.w700);
  static TextStyle get bold15 => _body(15, FontWeight.w700);
  static TextStyle get bold14 => _body(14, FontWeight.w700);
  static TextStyle get bold13 => _body(13, FontWeight.w700);

  static TextStyle get semiBold20 => _body(20, FontWeight.w600);
  static TextStyle get semiBold16 => _body(16, FontWeight.w600);
  static TextStyle get semiBold15 => _body(15, FontWeight.w600);
  static TextStyle get semiBold14 => _body(14, FontWeight.w600);
  static TextStyle get semiBold13 => _body(13, FontWeight.w600);
  static TextStyle get semiBold12 => _body(12, FontWeight.w600);

  static TextStyle get medium14 => _body(14, FontWeight.w500);
  static TextStyle get medium12 => _body(12, FontWeight.w500);

  static TextStyle get regular16 => _body(16, FontWeight.w400);
  static TextStyle get regular14 => _body(14, FontWeight.w400);
  static TextStyle get regular13 => _body(13, FontWeight.w400);
  static TextStyle get regular12 => _body(12, FontWeight.w400);

  // The font is set here as well as in the theme because buttons don't inherit
  // the theme's font when they get their own text style.
  static TextStyle _body(double size, FontWeight weight) => TextStyle(
        fontFamily: AppFonts.body,
        fontSize: size.sp,
        fontWeight: weight,
      );
}
