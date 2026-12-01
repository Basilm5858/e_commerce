import 'package:flutter/material.dart';

class CustomField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final IconData icon;
  bool obSecure;

  CustomField({
    super.key,
    required this.controller,
    required this.label,
    required this.icon,
    this.obSecure = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextFormField(
        validator: (value) {
          if (value == null || value.isEmpty) {
            return "please fill the field";
          } else if (value.length < 3 && label == "Name") {
            return "name must be at least 3 characters";
          } else if (value.length < 8 && label == "Password") {
            return "password must be at least 8 characters";
          } else if (!value.contains("@") && label == "Email") {
            return "enter valid email";
          }
        },
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(),
          prefixIcon: Icon(icon),
        ),
        controller: controller,
        obscureText: obSecure,
      ),
    );
  }
}
