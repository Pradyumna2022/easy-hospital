import 'dart:async';

import 'package:easy_hospital/widgets/my_animated_background.dart';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

import 'create_new_password.dart';

class VerificationEmail extends StatefulWidget {
  const VerificationEmail({super.key});

  @override
  State<VerificationEmail> createState() => _VerificationEmailState();
}

class _VerificationEmailState extends State<VerificationEmail> {
  final pinController = TextEditingController();

  bool isButtonEnabled = false;

  int seconds = 12;

  Timer? timer;

  @override
  void initState() {
    super.initState();

    pinController.addListener(validateFields);

    startTimer();
  }

  void validateFields() {
    setState(() {
      isButtonEnabled = pinController.text.length == 4;
    });
  }

  void startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (seconds == 0) {
        timer.cancel();
      } else {
        setState(() {
          seconds--;
        });
      }
    });
  }

  @override
  void dispose() {
    timer?.cancel();

    pinController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MyAnimatedBackground(
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  const SizedBox(height: 20),

                  /// TITLE
                  const Text(
                    "Verification Email",

                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                  ),

                  const SizedBox(height: 10),

                  /// SUBTITLE
                  const Text(
                    "Confirm your email by entering the six digit code sent to: xyz@gmail.com",

                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF808080),
                    ),
                  ),

                  const SizedBox(height: 40),

                  /// ENTER CODE
                  const Text(
                    "Enter Code",

                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// PIN INPUT
                  Pinput(
                    controller: pinController,

                    length: 4,

                    defaultPinTheme: PinTheme(
                      width: 70,
                      height: 70,

                      textStyle: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                      ),

                      decoration: BoxDecoration(
                        color: Colors.white,

                        borderRadius: BorderRadius.circular(12),

                        border: Border.all(color: const Color(0xFFD0D5DD)),
                      ),
                    ),

                    focusedPinTheme: PinTheme(
                      width: 70,
                      height: 70,

                      textStyle: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                      ),

                      decoration: BoxDecoration(
                        color: Colors.white,

                        borderRadius: BorderRadius.circular(12),

                        border: Border.all(
                          color: const Color(0xff105D5E),
                          width: 2,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),

                  /// VERIFY BUTTON
                  SizedBox(
                    width: double.infinity,
                    height: 55,

                    child: ElevatedButton(
                      onPressed: isButtonEnabled
                          ? () {
                        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)=>CreateNewPassword()), (route)=>false);
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Verification Success"),
                                ),
                              );
                            }
                          : null,

                      style: ElevatedButton.styleFrom(
                        backgroundColor: isButtonEnabled
                            ? const Color(0xff105D5E)
                            : const Color(0xffD0D5DD),

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),

                      child: const Text(
                        "Verify",

                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// BACK BUTTON
                  SizedBox(
                    width: double.infinity,
                    height: 55,

                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pop(context);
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

                  const SizedBox(height: 35),

                  /// TIMER
                  Center(
                    child: Text(
                      "Resend Code available in 0:$seconds",

                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// RESEND
                  Center(
                    child: RichText(
                      text: const TextSpan(
                        text: "Can’t get the email? ",

                        style: TextStyle(
                          color: Color(0xFF808080),
                          fontSize: 14,
                        ),

                        children: [
                          TextSpan(
                            text: "Resend Code",

                            style: TextStyle(
                              color: Colors.teal,
                              decoration: TextDecoration.underline,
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
        ),
      ),
    );
  }
}
