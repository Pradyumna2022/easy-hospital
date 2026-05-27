import 'dart:async';

import 'package:easy_hospital/pages/auth/login_page.dart';
import 'package:flutter/material.dart';

class PasswordResetSuccess extends StatefulWidget {
  const PasswordResetSuccess({super.key});

  @override
  State<PasswordResetSuccess> createState() => _PasswordResetSuccessState();
}

class _PasswordResetSuccessState extends State<PasswordResetSuccess> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Timer(
      const Duration(seconds: 5),

          () {

        Navigator.pushAndRemoveUntil(

          context,

          MaterialPageRoute(
            builder: (context) => const LoginPage(),
          ),

              (route) => false,
        );
      },
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: const Color(0xFFEFEFEF),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Icon(
                Icons.gpp_good, // Built-in alternative
                color: Color(0xFF56BA62), // Matches the green shield
                size: 140,
              ),

              const SizedBox(height: 32),

              // MAIN HEADING: "Password Reset"
              const Text(
                "Password Reset",
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF293E33), // Dark greenish-grey
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 8),

              // SUBHEADING: "Successfully"
              const Text(
                "Successfully",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF009A6E), // Tealish green
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 48),

              // YOUR PROVIDED BACK BUTTON CODE
              /// BACK BUTTON
              SizedBox(
                width: double.infinity,
                height: 55,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => LoginPage()),
                      (route) => false,
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.teal, width: 1.5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.arrow_back,
                        color: Colors.teal,
                        size: 28,
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        "Back to Login",
                        style: TextStyle(
                          color: Colors.teal,
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
