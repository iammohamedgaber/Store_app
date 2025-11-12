import 'package:flutter/material.dart';

class CustomTextfield extends StatelessWidget {
  CustomTextfield({
    this.textInputType,

    required this.label,
    required this.hint,
    this.onChanged,
    this.obscureText = false,
  });
  bool? obscureText;
  final String label;
  final String hint;
  Function(String)? onChanged;
  dynamic textInputType;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: textInputType,
      style: TextStyle(
        color: Colors.black,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
      obscureText: obscureText!,

      onChanged: onChanged,
      decoration: InputDecoration(
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.black),
          borderRadius: BorderRadius.circular(12),
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        label: Text(label, style: TextStyle(color: Colors.black, fontSize: 25)),
        hint: Text(hint, style: TextStyle(color: Colors.black)),
      ),
    );
  }
}
