import 'package:flutter/material.dart';

class MyTextField extends StatelessWidget {

  final TextEditingController controller;
  final String hintText;
  final IconData prefixIcon;
  final bool obscureText;
  final String? Function(String?)? validator;

  const MyTextField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.prefixIcon,
    this.obscureText = false,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {

    return TextFormField(

      controller: controller,

      obscureText: obscureText,

      validator: validator,

      decoration: InputDecoration(

        hintText: hintText,

        prefixIcon: Icon(
          prefixIcon,
          color: Colors.grey,
        ),

        filled: true,

        fillColor: Colors.white,

        contentPadding:
        const EdgeInsets.symmetric(
          vertical: 18,
        ),

        border: OutlineInputBorder(
          borderRadius:
          BorderRadius.circular(12),

          borderSide: BorderSide.none,
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius:
          BorderRadius.circular(12),

          borderSide: BorderSide(
            color: Colors.grey.shade300,
          ),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius:
          BorderRadius.circular(12),

          borderSide: const BorderSide(
            color: Color(0xff105D5E),
            width: 1.5,
          ),
        ),
        errorBorder:OutlineInputBorder(
          borderRadius:
          BorderRadius.circular(12),

      borderSide: const BorderSide(
        color: Color(0xffFF6060),
        width: 1.5,
      ),
    ),
      ),
    );
  }
}