import 'package:flutter/material.dart';

class CommonTextField extends StatelessWidget {
  final String hint;
  final TextEditingController? controller;
  final bool obscureText;

  const CommonTextField({
    super.key,
    required this.hint,
    this.controller,
    this.obscureText = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 28),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        cursorColor: Colors.black,
        style: const TextStyle(
          fontSize: 14,
          color: Colors.black
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(
            fontSize: 14,
            color: const Color(0xff0d243d).withOpacity(0.4),
          ),
          border: InputBorder.none, // bo gach chan mac dinh
          isDense:  true,  // giam padding vertical mac dinh
          contentPadding: const EdgeInsets.symmetric(vertical: 12), // padding vertical
        ),
      ),
    );
  }



}