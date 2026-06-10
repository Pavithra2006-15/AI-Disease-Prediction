import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() =>
      _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool isLoading = false;
  bool obscurePassword = true;

  Future<void> registerUser() async {
    String name = nameController.text.trim();
    String email = emailController.text.trim();
    String password = passwordController.text.trim();

    if (name.isEmpty ||
        email.isEmpty ||
        password.isEmpty) {
      showMessage("All fields are required");
      return;
    }

    if (!RegExp(
      r'^(?=.*[A-Z])(?=.*[a-z])(?=.*[0-9]).{8,}$',
    ).hasMatch(password)) {
      showMessage(
        "Password must contain:\n"
            "• 8+ characters\n"
            "• 1 uppercase letter\n"
            "• 1 lowercase letter\n"
            "• 1 number",
      );
      return;
    }

    try {
      setState(() {
        isLoading = true;
      });

      UserCredential credential =
      await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      await FirebaseFirestore.instance
          .collection('users')
          .doc(credential.user!.uid)
          .set({
        'name': name,
        'email': email,
        'createdAt':
        FieldValue.serverTimestamp(),
      });

      showMessage("Registration Successful");

      Navigator.pop(context);
    } on FirebaseAuthException catch (e) {
      showMessage(e.message ?? "Error");
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(
      SnackBar(content: Text(message)),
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
              const SizedBox(height: 40),

              const Icon(
                Icons.icecream,
                size: 100,
                color: Colors.deepOrange,
              ),

              const SizedBox(height: 20),

              const Text(
                "Create Account",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              const SizedBox(height: 30),

              TextField(
                controller: nameController,
                decoration:
                const InputDecoration(
                  labelText: "Full Name",
                  border:
                  OutlineInputBorder(),
                  prefixIcon:
                  Icon(Icons.person),
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                controller: emailController,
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
                      : registerUser,
                  child:
                  isLoading
                      ? const CircularProgressIndicator()
                      : const Text(
                    "Register",
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}