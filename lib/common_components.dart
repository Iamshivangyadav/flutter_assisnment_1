
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

Widget buildTextField(String hint, {bool isPassword = false}) {
  return TextField(
    obscureText: isPassword,
    decoration: InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: const Color(0xFF1C1C1C),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(
      color: Colors.white.withOpacity(0.05),
      width: 1,
    ),
      ),
    ),
  );
}

Widget socialButton(String text) {
  return ElevatedButton(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.grey[800],
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
    onPressed: () {},
    child: Text(
      text,
      style: TextStyle(color: Colors.grey, fontSize: 16,),
    ),
  );
}