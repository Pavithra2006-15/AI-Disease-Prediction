import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'home_page.dart';
import 'register_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() =>
      _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController =
  TextEditingController();

  final passwordController =
  TextEditingController();

  bool isLoading = false;
  bool obscurePassword = true;

  Future<void> loginUser() async {
    String email =
    emailController.text.trim();

    String password =
    passwordController.text.trim();

    if (email.isEmpty ||
        password.isEmpty) {
      showMessage(
        "Please fill all fields",
      );
      return;
    }

    try {
      setState(() {
        isLoading = true;
      });

      await FirebaseAuth.instance
          .signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder:
              (_) => const HomePage(),
        ),
      );
    } on FirebaseAuthException catch (e) {
      showMessage(
        e.message ??
            "Login failed",
      );
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  void showMessage(String msg) {
    ScaffoldMessenger.of(context)
        .showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange.shade50,
      body: SafeArea(
        child: SingleChildScrollView(
          padding:
          const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 60),

              const Icon(
                Icons.icecream,
                size: 100,
                color: Colors.deepOrange,
              ),

              const SizedBox(height: 15),

              const Text(
                "Welcome Back",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              const SizedBox(height: 40),

              TextField(
                controller:
                emailController,
                decoration:
                const InputDecoration(
                  labelText: "Email",
                  border:
                  OutlineInputBorder(),
                  prefixIcon:
                  Icon(Icons.email),
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                controller:
                passwordController,
                obscureText:
                obscurePassword,
                decoration:
                InputDecoration(
                  labelText: "Password",
                  border:
                  const OutlineInputBorder(),
                  prefixIcon:
                  const Icon(Icons.lock),
                  suffixIcon: IconButton(
                    icon: Icon(
                      obscurePassword
                          ? Icons.visibility
                          : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        obscurePassword =
                        !obscurePassword;
                      });
                    },
                  ),
                ),
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed:
                  isLoading
                      ? null
                      : loginUser,
                  child:
                  isLoading
                      ? const CircularProgressIndicator()
                      : const Text(
                    "Login",
                  ),
                ),
              ),

              const SizedBox(height: 20),

              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder:
                          (_) =>
                      const RegisterPage(),
                    ),
                  );
                },
                child: const Text(
                  "Don't have an account? Register",
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}