import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodel/onboarding_viewmodel.dart';

class CollageOnboardPage extends StatelessWidget {
  const CollageOnboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<OnboardingViewModel>();

    return Stack(
      children: [
        // 1. Background Color
        Container(color: const Color(0xFF0D0D17)),

        // 2. The Image Collage
        // This removes the system's automatic top padding (the status bar space)
        MediaQuery.removePadding(
          context: context,
          removeTop: true,
          child: SingleChildScrollView(
            physics: const NeverScrollableScrollPhysics(),
            child: Column(
              children: [
                // No SizedBox here - start immediately at the top
                _horizontalImageTile("onboarding_1.png"),
                const SizedBox(height: 12),
                _horizontalImageTile("onboarding_2.png"),
                const SizedBox(height: 12),
                _horizontalImageTile("onboarding_3.png"),
              ],
            ),
          ),
        ),

        // 3. Dark Gradient Overlay (Keeps top clear for the image)
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  const Color(0xFF0D0D17).withOpacity(0.0),
                  const Color(0xFF0D0D17).withOpacity(0.0),
                  const Color(0xFF0D0D17).withOpacity(0.9),
                  const Color(0xFF0D0D17),
                ],
                stops: const [0.0, 0.4, 0.7, 1.0],
              ),
            ),
          ),
        ),

        // 4. Text and Button Content
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Spacer(),
                const Text(
                  "Play Smart.\nWin Real Money.",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    height: 1.1,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  "Pick your favorite game, enter the contest, and place your bet with confidence. Simple, fast, and secure.",
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.8),
                    fontSize: 14,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 24),

                // Indicators
                Row(
                  children: List.generate(3, (index) => Container(
                    margin: const EdgeInsets.only(right: 6),
                    width: vm.currentIndex == index ? 24 : 8,
                    height: 4,
                    decoration: BoxDecoration(
                      color: vm.currentIndex == index ? Colors.white : Colors.white38,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  )),
                ),
                const SizedBox(height: 32),

                // Button
                GestureDetector(
                  onTap:() => vm.nextPage(context),
                  child: Container(
                    width: double.infinity,
                    height: 54,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFE6C35A), Color(0xFFBD9B3B)],
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    alignment: Alignment.center,
                    child: const Text(
                      "Next",
                      style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _horizontalImageTile(String assetName) {
    return Image.asset(
      "assets/images/$assetName",
      width: double.infinity,
      fit: BoxFit.fitWidth, // Uses the full width of the screen
    );
  }
}