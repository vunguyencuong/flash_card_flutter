import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:logger/logger.dart';
import 'package:tutorial_flutter/di/data_module.dart';
import 'package:tutorial_flutter/screens/common_button.dart';
import 'package:tutorial_flutter/services/auth_service.dart';

import 'common_text_field.dart';

var logger = Logger();

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<StatefulWidget> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final auth = getIt<AuthService>();

  Future<void> register() async{
    try{
      await auth.signUp(
          email: emailController.text.trim(),
          password: passwordController.text.trim()
      );
      context.go('/login');
    } on FirebaseAuthException catch (e){
      logger.d(e.message);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message ?? 'Register failed')),
      );
    }
  }

  void _onRegisterTap() {
    register();
  }

  void _onLoginTap() {
    context.go('/login');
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
                      "Welcome, please\nsign up to use the\napp",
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
                    child: CommonTextField(hint: "Full Name:",controller: fullNameController,),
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
                        title: "Register",
                        onTap: () {
                          _onRegisterTap();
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
                    "Already have an account? ",
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                  GestureDetector(
                    onTap: () {
                      _onLoginTap();
                    },
                    child: const Text(
                      "Login",
                      style: TextStyle(
                        color: Color(0xff2E82DB),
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
