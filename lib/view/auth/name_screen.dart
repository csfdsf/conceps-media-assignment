import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../viewmodel/auth_viewmodel.dart';

class NameScreen extends StatefulWidget {
  const NameScreen({super.key});

  @override
  State<NameScreen> createState() => _NameScreenState();
}

class _NameScreenState extends State<NameScreen> {
  final TextEditingController nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<AuthViewModel>();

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
                // Badge/ID Icon from assets
                Image.asset("assets/images/name-login.png", height: 100),
                const SizedBox(height: 32),

                const Text(
                  "You're all set to Play!",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  "Lorem Ipsum has been the industry's standard dummy text ever since the 1500s",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 48),

                // Name Input Field
                TextField(
                  controller: nameController,
                  style: const TextStyle(color: Colors.white, fontSize: 16),
                  maxLength: 15, // ✅ limit 15 characters
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z ]')), // ✅ only letters & space
                  ],
                  onChanged: (v) => vm.name = v,
                  decoration: InputDecoration(
                    counterText: "", // hide counter text
                    labelText: "Enter Your Name",
                    labelStyle: const TextStyle(color: Colors.white),
                    contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Colors.white, width: 1.5),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide:
                      const BorderSide(color: Color(0xFFE6C35A), width: 1.5),
                    ),
                  ),
                ),


                const SizedBox(height: 60),

                // Save Name Button
                GestureDetector(
                  onTap: () {
                    String name = nameController.text.trim();

                    if (name.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Name cannot be empty"),
                          backgroundColor: Colors.redAccent,
                        ),
                      );
                    } else if (name.length < 3) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Name must be at least 3 characters"),
                          backgroundColor: Colors.redAccent,
                        ),
                      );
                    } else {
                      vm.name = name;
                      vm.saveName(context);
                    }
                  },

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
                      "Save Name",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
            if (vm.isLoading)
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
}