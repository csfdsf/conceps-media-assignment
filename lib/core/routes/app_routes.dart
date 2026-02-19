import 'package:conceps_media_assignment/view/widgets/SuccessScreen.dart';
import 'package:flutter/material.dart';

import '../../view/dashboard/dashboard_screen.dart';
import '../../view/splash/splash_screen.dart';
import '../../view/onboarding/onboarding_screen.dart';
import '../../view/auth/login_screen.dart';
import '../../view/auth/otp_screen.dart';
import '../../view/auth/name_screen.dart';


class AppRoutes {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {

    /// Splash
      case '/':
        return MaterialPageRoute(
            builder: (_) => const SplashScreen());

    /// Onboarding
      case '/onboarding':
        return MaterialPageRoute(
            builder: (_) => const OnboardingScreen());

    /// Login
      case '/login':
        return MaterialPageRoute(
            builder: (_) => const LoginScreen());

    /// OTP
      case '/otp':
        return MaterialPageRoute(
            builder: (_) => const OtpScreen());

    /// Name
      case '/name':
        return MaterialPageRoute(
            builder: (_) => const NameScreen());
    /// Name
      case '/success':
        return MaterialPageRoute(
            builder: (_) => const SuccessScreen());
    /// Dashboard
      case '/dashboard':
        return MaterialPageRoute(
            builder: (_) => const DashboardScreen());

      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text("No Route Found")),
          ),
        );
    }
  }
}
