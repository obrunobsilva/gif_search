import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    required this.labelText,
    required this.border,
    required this.onFieldSubmitted,
    required this.controller,
  });

  final String labelText;
  final InputBorder border;
  final Function(String) onFieldSubmitted;
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: labelText,
        labelStyle: TextStyle(color: Colors.white),
        border: border,
      ),
      style: TextStyle(color: Colors.white, fontSize: 18),
      textAlign: TextAlign.center,
      onFieldSubmitted: onFieldSubmitted,
    );
  }
}
