import 'package:flutter/material.dart';

import 'otp_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isLoading = false;
  final TextEditingController phoneController = TextEditingController();
  bool isCertified = false;
  void _validateAndRegister() async {
    String pattern = r'^(?:[+0]91)?[0-9]{10}$';
    RegExp regExp = RegExp(pattern);
    String value = phoneController.text.trim();

    if (value.isEmpty) {
      _showError("Please enter your mobile number");
    } else if (!regExp.hasMatch(value.replaceAll(' ', ''))) {
      _showError("Please enter a valid 10-digit number");
    } else if (!isCertified) {
      _showError("You must certify that you are 18+ years old");
    } else {

      setState(() => isLoading = true);  // ✅ START LOADER

      await Future.delayed(const Duration(seconds: 1)); // simulate API

      setState(() => isLoading = false); // ✅ STOP LOADER

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const OtpScreen(),
        ),
      );
    }
  }


  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.redAccent),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1C1B20),
      body: Stack(
          children: [
      SafeArea(
      child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 60),
                Image.asset("assets/images/login.png", height: 100),
                const SizedBox(height: 32),

                const Text(
                  "Just Verify & Play",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),

                SizedBox(
                  width: double.infinity,
                  child: Text(
                    "Lorem Ipsum has been the industry's standard dummy text ever since the 1500s",
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
                ),

                const SizedBox(height: 48),

                // 1. Refined Input Field
                _buildRefinedTextField(),

                const SizedBox(height: 16),

                // 2. Verification Text
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "You will receive an OTP for Verification",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                    ),
                  ),
                ),


                const SizedBox(height: 32), // Fixed gap to match Figma flow

                // 3. Checkbox Row
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 24,
                      width: 24,
                      child: Checkbox(
                        value: isCertified,
                        onChanged: (v) => setState(() => isCertified = v!),

                        // White tick
                        checkColor: Colors.white,

                        // Transparent background ALWAYS
                        fillColor: WidgetStateProperty.resolveWith<Color>((states) {
                          return Colors.white60;
                        }),

                        // White border ALWAYS (checked + unchecked)
                        side: const BorderSide(
                          color: Colors.white,
                          width: 1.5,
                        ),

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),

                    const SizedBox(width: 12),
                    const Text(
                      "I certify that I am 18 years old",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),

                  ],
                ),

                const SizedBox(height: 32),

                // 4. Gradient Button
                _buildGradientButton(),

                const SizedBox(height: 40), // Bottom padding
              ],
            ),
          ),
        ),
      ),
            if (isLoading)
              Container(
                color: Colors.black.withOpacity(0.6),
                child: const Center(
                  child: CircularProgressIndicator(
                    color: Color(0xFFE6C35A),
                  ),
                ),
              ),
          ],
      ),
    );
  }

  // --- HELPER FUNCTIONS ---

  Widget _buildRefinedTextField() {
    return Theme(
      data: Theme.of(context).copyWith(
        colorScheme: const ColorScheme.dark(primary: Color(0xFFE6C35A)),
      ),
      child: TextField(
        controller: phoneController,
        keyboardType: TextInputType.phone,
        style: const TextStyle(color: Colors.white, fontSize: 16),
        decoration: InputDecoration(
          labelText: "Mobile Number",
          labelStyle: const TextStyle(color: Colors.white),
          hintText: "",
          hintStyle: const TextStyle(color: Colors.white),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.white, width: 1.5),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFE6C35A), width: 1.5),
          ),
        ),
      ),
    );
  }

  Widget _buildGradientButton() {
    return GestureDetector(
      onTap: isLoading ? null : _validateAndRegister,
      child: Container(
        width: double.infinity,
        height: 56,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFE6C35A), Color(0xFFBD9B3B)],
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        alignment: Alignment.center,
        child: const Text(
          "Register",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    );
  }


}