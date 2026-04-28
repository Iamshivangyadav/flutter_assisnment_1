import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'common_components.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 40),

            const Text(
              "LUXORA",
              style: TextStyle(
                fontSize: 32,
                color: Colors.amber,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text("Create Account"),

            const SizedBox(height: 30),

            Row(
              children: [
                Expanded(child: buildTextField("First Name")),
                const SizedBox(width: 10),
                Expanded(child: buildTextField("Last Name")),
              ],
            ),

            const SizedBox(height: 10),
            buildTextField("Email"),
            const SizedBox(height: 10),
            buildTextField("Phone"),
            const SizedBox(height: 10),
            buildTextField("Password", isPassword: true),

            const SizedBox(height: 10),

            Row(
              children: [
                Checkbox(value: false, onChanged: (v) {}),
                const Expanded(
                    child: Text("I agree to Terms & Privacy")),
              ],
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: () {},
              child: const Text("SIGN UP",
                  style: TextStyle(color: Colors.black)),
            ),
          ],
        ),
      ),
    );
  }
}