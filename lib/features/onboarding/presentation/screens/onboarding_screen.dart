import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:goon_kora/configs/routes/routes.dart';
import 'package:material_ui/material_ui.dart';

import '../cubit/onboarding_cubit.dart';
import '../onboarding_palette.dart';
import '../widgets/alerts_page.dart';
import '../widgets/onboarding_controls.dart';
import '../widgets/onboarding_page.dart';
import '../widgets/page_parallax.dart';
import '../widgets/predictions_page.dart';
import '../widgets/team_page.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static const List<Widget> _pages = [
    AlertsPage(),
    TeamPage(),
    PredictionsPage(),
  ];

  final PageController _controller = PageController();

  /// Scroll position in pages, for example 0.5 halfway to the second page.
  double get _position =>
      _controller.hasClients && _controller.position.haveDimensions
          ? _controller.page!
          : _controller.initialPage.toDouble();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onNextPressed() {
    final cubit = context.read<OnboardingCubit>();
    final nextPage = cubit.state.pageIndex + 1;

    if (nextPage == _pages.length) {
      cubit.finish();
    } else if (MediaQuery.disableAnimationsOf(context)) {
      _controller.jumpToPage(nextPage);
    } else {
      _controller.animateToPage(
        nextPage,
        duration: const Duration(milliseconds: 550),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  String _buttonLabel(OnboardingState state) => switch (state.pageIndex) {
        0 => 'اللي بعده',
        1 => 'أنا مع ${state.selectedTeam.name}',
        _ => 'يلا نبدأ',
      };

  @override
  Widget build(BuildContext context) {
    return BlocListener<OnboardingCubit, OnboardingState>(
      listenWhen: (previous, current) => !previous.isDone && current.isDone,
      listener: (context, _) =>
          Navigator.of(context).pushReplacementNamed(Routes.home),
      child: MediaQuery.withClampedTextScaling(
        maxScaleFactor: 1.3,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, pageView) => _buildScreen(context, pageView!),
          child: _buildPageView(),
        ),
      ),
    );
  }

  Widget _buildScreen(BuildContext context, Widget pageView) {
    final palette = OnboardingPalette.at(
      _position,
      isDark: Theme.of(context).brightness == Brightness.dark,
    );
    final isDarkBackground =
        ThemeData.estimateBrightnessForColor(palette.background) ==
            Brightness.dark;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: isDarkBackground
          ? SystemUiOverlayStyle.light
          : SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: palette.background,
        body: Stack(
          children: [
            Positioned.fill(child: pageView),
            PositionedDirectional(
              top: OnboardingInsets.top(context),
              end: OnboardingInsets.side,
              height: OnboardingInsets.skipHeight,
              child: SkipButton(
                color: palette.text,
                onPressed: context.read<OnboardingCubit>().skip,
              ),
            ),
            Positioned(
              left: OnboardingInsets.side,
              right: OnboardingInsets.side,
              bottom: OnboardingInsets.bottom(context),
              child: BlocBuilder<OnboardingCubit, OnboardingState>(
                builder: (context, state) => OnboardingControls(
                  controller: _controller,
                  pageCount: _pages.length,
                  palette: palette,
                  label: _buttonLabel(state),
                  onPressed: _onNextPressed,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPageView() {
    return PageView.builder(
      controller: _controller,
      onPageChanged: context.read<OnboardingCubit>().changePage,
      itemCount: _pages.length,
      itemBuilder: (context, index) => AnimatedBuilder(
        animation: _controller,
        builder: (context, page) =>
            PageOffset(value: _position - index, child: page!),
        child: _pages[index],
      ),
    );
  }
}
