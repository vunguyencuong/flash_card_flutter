import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:tutorial_flutter/di/data_module.dart';
import 'package:tutorial_flutter/screens/common_button.dart';
import 'package:tutorial_flutter/screens/common_text_field.dart';
import 'package:tutorial_flutter/services/auth_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final auth = getIt<AuthService>();

  Future<void> login() async {
    try {
      await auth.logIn(
          email: emailController.text.trim(),
          password: passwordController.text.trim()
      );
      context.go('/home');
    } on FirebaseAuthException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message ?? 'Login failed')),
      );
    }
  }


  void _onRegisterTap() {
    context.go('/register');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Center(
        child: Stack(
          alignment: Alignment.topLeft,
          children: [
            Container(
              color: const Color(0xFF0D243D),
              width: double.infinity,
              height: double.infinity,
            ),
            Image.asset(
              'assets/images/img_triangle.png',
              width: double.infinity,
            ),
            Positioned.fill(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: const Text(
                      "Welcome, please log\nin to use the app",
                      textAlign: TextAlign.start,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 32),
                    child: CommonTextField(hint: "E-mail:",controller: emailController,),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 32),
                    child: CommonTextField(
                      hint: "Password:",
                      obscureText: true,
                      controller: passwordController,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 64),
                    child: Center(
                      child: CommonButton(
                        title: "Login",
                        onTap: () {
                          // Ví dụ: hiển thị SnackBar
                          login();
                        },
                        colorBackground: Color(0xff2E82DB),
                        colorText: Colors.white,
                        textSize: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              left: 40,
              right: 40,
              bottom: 40,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Don't have an account? ",
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () {
                      _onRegisterTap();
                    },
                    child: Text(
                      "Register",
                      style: TextStyle(
                        color: Color(0xff2e82db),
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
