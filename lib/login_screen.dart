import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assisnment/sign_up_screen.dart';

import 'common_components.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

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
                const Text("PREMIUM SHOPPING",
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
                      const Align(
                        alignment: Alignment.centerLeft,
                        child: Text("Welcome back",
                            style: TextStyle(color: Colors.white, fontSize: 25,)),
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
                            "SIGN IN",
                            style: TextStyle(color: Colors.black, fontSize: 22,),
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),
                      TextButton(
                        onPressed: () {},
                        child: const Text("Forgot password?",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.amber,
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),
                      // const Text("or",  style: TextStyle(color: Colors.grey, fontSize: 18,)),
                      Row(
                        children: [
                          Expanded(
                            child: Divider(
                              color: Colors.grey,
                              thickness: 1,
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 10),
                            child: Text(
                              "or",
                              style: TextStyle(color: Colors.grey, fontSize: 18),
                            ),
                          ),
                          Expanded(
                            child: Divider(
                              color: Colors.grey,
                              thickness: 1,
                            ),
                          ),
                        ],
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

                // TextButton(
                //   onPressed: () {
                //     Navigator.push(
                //       context,
                //       MaterialPageRoute(
                //           builder: (_) => const SignupScreen()),
                //     );
                //   },
                //   child: const Text("Create Account"),
                // )
              ],
            ),
          ),
        ),
      )
      )
    );
  }
}