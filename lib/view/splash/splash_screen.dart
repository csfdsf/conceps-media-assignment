import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(context, '/onboarding');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D17),
      body: Center(
        child: Image.asset(
          "assets/images/gb_logo.png", // ✅ IMAGE PATH
          width: 86.5,   // same as Figma
          height: 60,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
