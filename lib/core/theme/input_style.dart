import 'package:flutter/material.dart';

InputDecoration customInputDecoration(
    String label,
    IconData? icon, {
      Widget? suffixIcon,
    }) {
  return InputDecoration(
    prefixIcon: Icon(icon, color: Colors.black87,),
    suffixIcon: suffixIcon,
    labelText: label,
    labelStyle: const TextStyle(color: Colors.black87),
    filled: true,
    fillColor: Color.fromARGB(204, 206, 104, 115),
    contentPadding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide.none,
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: Colors.black87, width: 2),
    ),
  );
}