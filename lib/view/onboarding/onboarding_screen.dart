import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodel/onboarding_viewmodel.dart';
import 'collage_onboard_page.dart';
import 'onboard_page.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => OnboardingViewModel(),
      child: const _OnboardingBody(),
    );
  }
}

class _OnboardingBody extends StatelessWidget {
  const _OnboardingBody();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<OnboardingViewModel>();

    return Scaffold(
      backgroundColor: const Color(0xFF0D0D17),
      // Extend body behind the status bar for the full-screen image effect
      extendBodyBehindAppBar: true,
      body: PageView(
        controller: vm.pageController,
        onPageChanged: vm.onPageChanged,
        children: [
          const CollageOnboardPage(), // Keep your grid screen
          OnboardPage(
            image: "assets/images/onboarding_4png.png",
            title: "Play Smart.\nWin Real Money.",
            subtitle: "Pick your favorite game, enter the contest, and place your bet with confidence. Simple, fast, and secure.",
            currentIndex: vm.currentIndex,
            onNext: () => vm.nextPage(context),
          ),
          OnboardPage(
            image: "assets/images/onboarding_5.png",
            title: "Play Smart.\nWin Real Money.",
            subtitle: "Pick your favorite game, enter the contest, and place your bet with confidence. Simple, fast, and secure.",
            currentIndex: vm.currentIndex,
            onNext: () => vm.nextPage(context),
          ),
        ],
      ),
    );
  }
}

