import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'common_components.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
          body: SafeArea(child: Center(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "LUXORA",
                      style: TextStyle(
                        fontSize: 40,
                        color: Colors.amber,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text("CREATE ACCOUNT",
                        style: TextStyle(color: Colors.grey, fontSize: 14,)),

                    const SizedBox(height: 40),

                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.3),
                          width: 1,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _stepBar(true),
                              const SizedBox(width: 8),
                              _stepBar(true),
                              const SizedBox(width: 8),
                              _stepBar(false),
                            ],
                          ),

                          const SizedBox(height: 20),

                          Center(
                            child: DottedBorder(
                              borderType: BorderType.Circle,
                              color: Colors.amber,
                              strokeWidth: 2,
                              dashPattern: const [6, 4],
                              child: Container(
                                height: 90,
                                width: 90,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Color(0xFF1C1C1C),
                                ),
                                child: const Center(
                                  child: Icon(
                                    Icons.camera_alt,
                                    color: Colors.grey,
                                    size: 30,
                                  ),
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 20),

                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text("FIRST NAME",
                                        style: TextStyle(color: Colors.grey, fontSize: 16)),
                                    const SizedBox(height: 10),
                                    buildTextField("First Name"),
                                  ],
                                ),
                              ),

                              const SizedBox(width: 10),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text("LAST NAME",
                                        style: TextStyle(color: Colors.grey, fontSize: 16)),
                                    const SizedBox(height: 10),
                                    buildTextField("Last Name"),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 20),

                          const Align(
                            alignment: Alignment.centerLeft,
                            child: Text("EMAIL",
                                style: TextStyle(color: Colors.grey, fontSize: 16,)),
                          ),
                          const SizedBox(height: 10),
                          buildTextField("Email"),

                          const SizedBox(height: 20),

                          const Align(
                            alignment: Alignment.centerLeft,
                            child: Text("PASSWORD",
                                style: TextStyle(color: Colors.grey, fontSize: 16,)),
                          ),
                          const SizedBox(height: 10),
                          buildTextField("Password", isPassword: true),

                          const SizedBox(height: 20),

                          Row(
                            children: [
                              Checkbox(
                                value: false,
                                onChanged: (v) {},
                                activeColor: Colors.amber,
                                checkColor: Colors.black,
                              ),

                              Expanded(
                                child: RichText(
                                  text: const TextSpan(
                                    style: TextStyle(color: Colors.white, fontSize: 14),
                                    children: [
                                      TextSpan(text: "I agree to "),
                                      TextSpan(
                                        text: "Terms",
                                        style: TextStyle(color: Colors.amber),
                                      ),
                                      TextSpan(text: " & "),
                                      TextSpan(
                                        text: "Privacy",
                                        style: TextStyle(color: Colors.amber),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),

                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.amber,
                              minimumSize: const Size(double.infinity, 50),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            onPressed: () {},
                            child: const Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                "SIGN UP",
                                style: TextStyle(color: Colors.black, fontSize: 22,),
                              ),
                            ),
                          ),

                          const SizedBox(height: 10),

                          Row(
                            children: [
                              Expanded(child: socialButton("G Google")),
                              const SizedBox(width: 10),
                              Expanded(child: socialButton("Apple")),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                  ],
                ),
              ),
            ),
          )
        )
    );
  }
}

Widget _stepBar(bool isActive) {
  return Container(
    width: 60,
    height: 6,
    decoration: BoxDecoration(
      color: isActive ? Colors.amber : Colors.grey[800],
      borderRadius: BorderRadius.circular(10),
    ),
  );
}