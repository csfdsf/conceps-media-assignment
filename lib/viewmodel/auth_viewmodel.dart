import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthViewModel extends ChangeNotifier {

  String phone = "";
  String otp = "";
  String name = "";

  bool isLoading = false;
  String? errorMessage;

  /// Send OTP
  Future<void> sendOtp(BuildContext context) async {
    if (phone.length != 10) {
      errorMessage = "Enter valid 10-digit mobile number";
      notifyListeners();
      return;
    }

    try {
      isLoading = true;
      errorMessage = null;
      notifyListeners();

      await Future.delayed(const Duration(seconds: 1));

      Navigator.pushNamed(context, '/otp');

    } catch (e) {
      errorMessage = "Failed to send OTP";
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  /// Verify OTP
  Future<void> verifyOtp(BuildContext context) async {
    if (otp.length != 6) {
      errorMessage = "Enter valid 6-digit OTP";
      notifyListeners();
      return;
    }

    try {
      isLoading = true;
      errorMessage = null;
      notifyListeners();

      await Future.delayed(const Duration(seconds: 1));

      if (otp == "123456") {

        isLoading = false;     // ✅ STOP LOADER FIRST
        notifyListeners();

        Navigator.pushNamed(context, '/name');
      } else {
        isLoading = false;     // ✅ STOP LOADER
        errorMessage = "Invalid OTP";
        notifyListeners();
      }

    } catch (e) {
      isLoading = false;       // ✅ ALWAYS STOP
      errorMessage = "Verification failed";
      notifyListeners();
    }
  }


  Future<void> saveName(BuildContext context) async {
    if (name.isEmpty) {
      errorMessage = "Name cannot be empty";
      notifyListeners();
      return;
    }

    try {
      isLoading = true;
      notifyListeners();

      /// 🔹 Save to Firestore WITHOUT FirebaseAuth
      await FirebaseFirestore.instance
          .collection('users')
          .add({
        'name': name,
        'phone': phone, // your stored phone in viewmodel
        'createdAt': FieldValue.serverTimestamp(),
      });

      /// 🔹 Save locally
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('user_name', name);

      isLoading = false;
      notifyListeners();

      Navigator.pushReplacementNamed(context, '/success');

    } catch (e) {
      isLoading = false;
      errorMessage = e.toString();
      notifyListeners();
    }
  }




}
