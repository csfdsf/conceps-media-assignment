import 'package:flutter/material.dart';

import '../view/auth/login_screen.dart';

class OnboardingViewModel extends ChangeNotifier {
  final PageController pageController = PageController();

  int currentIndex = 0;

  void onPageChanged(int index) {
    currentIndex = index;
    notifyListeners();
  }

  /*void nextPage() {
    if (currentIndex < 2) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.ease,
      );
    }
  }*/
  // viewmodel/onboarding_viewmodel.dart

  void nextPage(BuildContext context) {
    if (currentIndex < 2) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    } else {
      // Navigate to Login when on the last page
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    }
  }

  void disposeController() {
    pageController.dispose();
  }
}
