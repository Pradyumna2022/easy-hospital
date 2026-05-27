
import 'package:easy_hospital/pages/auth/book_a_demo.dart';
import 'package:easy_hospital/pages/auth/forgot_password.dart';
import 'package:easy_hospital/widgets/my_animated_background.dart';
import 'package:easy_hospital/widgets/my_text_field.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  bool isPasswordHidden = true;
  bool isButtonEnabled = false;
  bool isRememberMe = false;

  @override
  void initState() {
    super.initState();
    emailController.addListener(validateFields);
    passwordController.addListener(validateFields);
  }

  void validateFields() {
    bool isValid =
        emailController.text.contains("@") &&
        passwordController.text.length >= 6;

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
                  //** for logo **
                  Image.asset("assets/img/logo.png", height: 80, width: 80),
                  const SizedBox(height: 20),
                  //** for Welcome to EasyHospital **
                  Text(
                    "Welcome to EasyHospital",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                  ),

                  const SizedBox(height: 40),
                  // for login
                  const Text(
                    "Login",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF344054),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // for email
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

                  const SizedBox(height: 25),

                  // for password
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    children: [
                      const Text(
                        "Password",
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
                              style: TextStyle(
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

                  //for password
                  MyTextField(
                    controller: passwordController,
                    hintText: "Enter password",
                    prefixIcon: Icons.lock_outline,
                    obscureText: isPasswordHidden,

                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return "Enter password";
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 16),

                  // for remember + forgot
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    children: [
                      Row(
                        children: [
                          Checkbox(
                            value: isRememberMe,
                            onChanged: (value) {
                              setState(() {
                                isRememberMe = value!;
                              });
                            },
                          ),

                          const Text(
                            "Remember me",
                            style: TextStyle(
                              color: Color(0xff293E33),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),

                      TextButton(
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>ForgotPassword()));
                          debugPrint("forgot clicked----------");
                        },

                        child: const Text(
                          "Forgot Password?",
                          style: TextStyle(
                            color: Color(0xff105D5E),
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // for login
                  SizedBox(
                    width: double.infinity,
                    height: 55,

                    child: ElevatedButton(
                      onPressed: isButtonEnabled
                          ? () {
                        if (formKey.currentState!.validate()) {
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
                        "Login",
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                   // for bottom
                  Center(
                    child: RichText(
                      text: TextSpan(
                        text: "New here? ",

                        style: const TextStyle(
                          color: Color(0xff293E33),
                          fontSize: 12,
                        ),

                        children: [
                          TextSpan(
                            text: "Book a personalized demo",
                            recognizer:  TapGestureRecognizer()

                              ..onTap = () {

                                debugPrint("Text Clicked");

                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => BookADemo(),
                                  ),
                                );
                              },
                            style: const TextStyle(
                              color: Color(0xff105D5E),
                              fontSize: 12,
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
      ),)
    );
  }
}
