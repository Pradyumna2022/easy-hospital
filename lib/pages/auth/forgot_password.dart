
import 'package:easy_hospital/pages/auth/verification_email.dart';
import 'package:easy_hospital/widgets/my_animated_background.dart';
import 'package:flutter/material.dart';

import '../../widgets/my_text_field.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  final emailController = TextEditingController();

  final formKey = GlobalKey<FormState>();
  bool isButtonEnabled = false;

  @override
  void initState() {
    super.initState();
    emailController.addListener(validateFields);
  }

  void validateFields() {
    bool isValid =
        emailController.text.contains("@");

    setState(() {
      isButtonEnabled = isValid;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: MyAnimatedBackground(child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),

              child: Form(
                key: formKey,

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    const SizedBox(height: 20),
                    /// TITLE
                    Text(
                      "Forgot Password",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),

                    const SizedBox(height: 10),

                    /// LOGIN TEXT
                    const Text(
                      "Don’t  worry it happens to most of us, enter your email to reset your password",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF808080),
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      "Email",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF344054),
                      ),
                    ),
                    const SizedBox(height: 12),
                    MyTextField(
                      controller: emailController,
                      hintText: "Enter name or email address",
                      prefixIcon: Icons.person_outline,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty || !value.contains("@")) {
                          return "Enter email";
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 12),

                    /// SEND BUTTON
                    SizedBox(
                      width: double.infinity,
                      height: 55,

                      child: ElevatedButton(
                        onPressed: isButtonEnabled
                            ? () {
                          if (formKey.currentState!.validate()) {
                            Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)=>VerificationEmail()), (route)=>false);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Login Success"),
                              ),
                            );
                          }
                        }
                            : null,

                        style: ElevatedButton.styleFrom(
                          backgroundColor: isButtonEnabled
                              ? Color(0xff105D5E)
                              : Color(0xffD0D5DD),

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),

                        child: const Text(
                          "Send",
                          style: TextStyle(fontSize: 18, color: Colors.white),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      height: 55,

                      child: OutlinedButton(

                        onPressed: () {

                          Navigator.pop(context);
                        },

                        style: OutlinedButton.styleFrom(

                          side: const BorderSide(
                            color: Colors.teal,
                            width: 1.5,
                          ),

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
                    )
                  ],
                ),
              ),
            ),
          ),
        ),)
    );
  }
}
