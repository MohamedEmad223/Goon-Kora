import 'package:goon_kora/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Colors of one onboarding page.
class OnboardingPalette {
  const OnboardingPalette({
    required this.background,
    required this.title,
    required this.text,
    required this.dot,
    required this.activeDot,
    required this.button,
    required this.buttonText,
  });

  final Color background;
  final Color title;
  final Color text;
  final Color dot;
  final Color activeDot;
  final Color button;
  final Color buttonText;

  static const _dark = OnboardingPalette(
    background: AppColors.navyDeep,
    title: AppColors.yellow,
    text: AppColors.offWhite,
    dot: Color(0xFF2A3463),
    activeDot: AppColors.yellow,
    button: AppColors.yellow,
    buttonText: AppColors.navy,
  );

  static const alertsLight = OnboardingPalette(
    background: AppColors.yellow,
    title: AppColors.navy,
    text: AppColors.navy,
    dot: Color(0xFFD99F00),
    activeDot: AppColors.navy,
    button: AppColors.navy,
    buttonText: Colors.white,
  );
  static const alertsDark = _dark;

  static const teamLight = OnboardingPalette(
    background: AppColors.backgroundLight,
    title: AppColors.navy,
    text: AppColors.navy,
    dot: Color(0xFFC5CBDD),
    activeDot: AppColors.navy,
    button: AppColors.yellow,
    buttonText: AppColors.navy,
  );
  static const teamDark = _dark;

  static const predictionsLight = OnboardingPalette(
    background: AppColors.blue,
    title: Colors.white,
    text: Colors.white,
    dot: Color(0xFF8E9DFF),
    activeDot: AppColors.yellow,
    button: AppColors.yellow,
    buttonText: AppColors.navy,
  );
  static const predictionsDark = OnboardingPalette(
    background: AppColors.blueDeep,
    title: Colors.white,
    text: Colors.white,
    dot: Color(0xFF5468E0),
    activeDot: AppColors.yellow,
    button: AppColors.yellow,
    buttonText: AppColors.navy,
  );

  static List<OnboardingPalette> pages({required bool isDark}) => isDark
      ? const [alertsDark, teamDark, predictionsDark]
      : const [alertsLight, teamLight, predictionsLight];

  /// The colors at a scroll [position] such as 0.5, halfway between two pages.
  static OnboardingPalette at(double position, {required bool isDark}) {
    final palettes = pages(isDark: isDark);
    final page = position.clamp(0.0, palettes.length - 1.0);
    return _lerp(palettes[page.floor()], palettes[page.ceil()], page % 1);
  }

  static OnboardingPalette _lerp(
    OnboardingPalette a,
    OnboardingPalette b,
    double t,
  ) {
    return OnboardingPalette(
      background: Color.lerp(a.background, b.background, t)!,
      title: Color.lerp(a.title, b.title, t)!,
      text: Color.lerp(a.text, b.text, t)!,
      dot: Color.lerp(a.dot, b.dot, t)!,
      activeDot: Color.lerp(a.activeDot, b.activeDot, t)!,
      button: Color.lerp(a.button, b.button, t)!,
      buttonText: Color.lerp(a.buttonText, b.buttonText, t)!,
    );
  }
}
