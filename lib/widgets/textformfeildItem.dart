import 'package:flutter/material.dart';

class Textformfeilditem extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final IconData prefixIcon;
  final IconData? sufixIcon;
  final bool isObscure;

  Textformfeilditem({
    super.key,
    required this.controller,
    required this.label,
    required this.prefixIcon,
    this.sufixIcon,
    this.isObscure = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: isObscure,
      decoration: InputDecoration(
        label: Text(label),
        prefixIcon: Icon(prefixIcon),
        suffixIcon: Icon(sufixIcon),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(20)),
        ),
      ),

      validator: (value) {
        if (value == null || value.isEmpty) {
          return "please fill the gaps";
        } else if (label == "Name" && value.length < 3) {
          return "Name must be > 3";
        } else if (label == "Email" && !value.contains("@gmail.com")) {
          return "Name must be > 3";
        } else if (label == "Password" && value.length < 8) {
          return "Password must be > 7";
        }
      },
    );
  }
}
