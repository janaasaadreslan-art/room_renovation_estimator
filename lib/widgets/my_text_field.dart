import 'package:flutter/material.dart';

class MyTextField extends StatelessWidget {
  final String hint; // holds the labelText of the TextField
  final TextEditingController controller;
  final Function(String) onChanged;

  const MyTextField({
    required this.onChanged,
    required this.controller,
    required this.hint,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: onChanged,
      controller: controller,
      style: const TextStyle(fontSize: 20),
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelStyle: const TextStyle(fontSize: 18),
        border: const OutlineInputBorder(),
        labelText: hint,
      ),
    );
  }
}
