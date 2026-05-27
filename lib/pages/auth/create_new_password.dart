import 'package:easy_hospital/pages/auth/password_reset_success.dart';
import 'package:easy_hospital/widgets/my_animated_background.dart';
import 'package:easy_hospital/widgets/my_text_field.dart';
import 'package:flutter/material.dart';

class CreateNewPassword extends StatefulWidget {
  const CreateNewPassword({super.key});

  @override
  State<CreateNewPassword> createState() => _CreateNewPasswordState();
}

class _CreateNewPasswordState extends State<CreateNewPassword> {
  final newPasswordController = TextEditingController();

  final confirmPasswordController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  bool isPasswordHidden = true;
  bool isConfirmPasswordHidden = true;

  bool isButtonEnabled = false;

  @override
  void initState() {
    super.initState();

    newPasswordController.addListener(validateFields);

    confirmPasswordController.addListener(validateFields);
  }

  void validateFields() {
    bool isValid =
        newPasswordController.text.length >= 6 &&
        confirmPasswordController.text.length >= 6 &&
        newPasswordController.text == confirmPasswordController.text;

    setState(() {
      isButtonEnabled = isValid;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MyAnimatedBackground(
        child: SafeArea(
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
                    const Text(
                      "Create New Password",

                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),

                    const SizedBox(height: 10),

                    /// SUBTITLE
                    const Text(
                      "Confirm proceed with the password reset process to regain access to your account",

                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF808080),
                      ),
                    ),

                    const SizedBox(height: 40),

                    /// NEW PASSWORD TITLE
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,

                      children: [
                        const Text(
                          "New Password",

                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF344054),
                          ),
                        ),

                        GestureDetector(
                          onTap: () {
                            setState(() {
                              isPasswordHidden = !isPasswordHidden;
                            });
                          },

                          child: Row(
                            children: [
                              Icon(
                                isPasswordHidden
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                                size: 18,
                              ),

                              const SizedBox(width: 4),

                              Text(
                                isPasswordHidden ? "Hide" : "Show",

                                style: const TextStyle(
                                  color: Color(0xFF344054),

                                  fontSize: 12,

                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    /// NEW PASSWORD FIELD
                    MyTextField(
                      controller: newPasswordController,

                      hintText: "Enter password",

                      prefixIcon: Icons.lock_outline,

                      obscureText: isPasswordHidden,

                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "Enter password";
                        }

                        if (value.length < 6) {
                          return "Password must be 6 characters";
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 25),

                    /// CONFIRM PASSWORD TITLE
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,

                      children: [
                        const Text(
                          "Confirm New Password",

                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF344054),
                          ),
                        ),

                        GestureDetector(
                          onTap: () {
                            setState(() {
                              isConfirmPasswordHidden =
                                  !isConfirmPasswordHidden;
                            });
                          },

                          child: Row(
                            children: [
                              Icon(
                                isConfirmPasswordHidden
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                                size: 18,
                              ),

                              const SizedBox(width: 4),

                              Text(
                                isConfirmPasswordHidden ? "Hide" : "Show",

                                style: const TextStyle(
                                  color: Color(0xFF344054),

                                  fontSize: 12,

                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    /// CONFIRM PASSWORD FIELD
                    MyTextField(
                      controller: confirmPasswordController,

                      hintText: "Enter password",

                      prefixIcon: Icons.lock_outline,

                      obscureText: isConfirmPasswordHidden,

                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "Enter password";
                        }

                        if (value != newPasswordController.text) {
                          return "Password not matched";
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 35),

                    /// RESET BUTTON
                    SizedBox(
                      width: double.infinity,
                      height: 55,

                      child: ElevatedButton(
                        onPressed: isButtonEnabled
                            ? () {
                                Navigator.pushAndRemoveUntil(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        PasswordResetSuccess(),
                                  ),
                                  (route) => false,
                                );
                                if (formKey.currentState!.validate()) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text("Password Reset Success"),
                                    ),
                                  );
                                }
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
                          "Reset Password",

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
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
