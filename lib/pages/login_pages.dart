import 'package:flutter/material.dart';
import 'package:qevent/pages/sign_up_pages.dart';
import 'package:qevent/routes/app_route.dart';
import 'package:qevent/widget/button_widget.dart';
import 'package:qevent/widget/textfield_widget.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // Variables & Controllers
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final _globalKey = GlobalKey<FormState>();

  bool isObscure = true;
  bool isRemember = false;

  final _gap = const SizedBox(height: 16);

  // Validation
  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Email cannot be empty";
    }
    if (!value.contains("@")) {
      return "Enter a valid email";
    }
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Password cannot be empty";
    }
    if (value.length < 6) {
      return "Password must be at least 6 characters";
    }
    return null;
  }

  void login() {
    if (!_globalKey.currentState!.validate()) return;
    Navigator.pushReplacementNamed(context, AppRoute.homeRoute);
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _globalKey,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),

                  Text(
                    "WELCOME BACK TO QEVENT",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF2563EB),
                      letterSpacing: 1,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    "Log in to QEvent",
                    style: TextStyle(
                      fontFamily: 'OpenSans',      
                      fontSize: 32,
                      fontWeight: FontWeight.bold,  
                      color: const Color(0xFF1E293B),
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    "Pick up where you left off.",
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.grey[600],
                    ),
                  ),

                  const SizedBox(height: 40),

                  // Email Field
                  TextFieldWidget(
                    controller: emailController,
                    labelText: "Email address",
                    hintText: "Enter your email address",
                    errorText: "Email cannot be empty",
                    keyboardType: TextInputType.emailAddress,
                    suffixIcon: Icon(Icons.email_outlined, color: Colors.grey),
                  ),

                  _gap,

                  // Password Field
                  TextFieldWidget(
                    controller: passwordController,
                    labelText: "Password",
                    hintText: "****",
                    errorText: "Password cannot be empty",
                    isObscure: isObscure,
                    suffixIcon: IconButton(
                      icon: Icon(
                        isObscure ? Icons.visibility_off : Icons.visibility,
                        color: Colors.grey,
                      ),
                      onPressed: () {
                        setState(() {
                          isObscure = !isObscure;
                        });
                      },
                    ),
                  ),

                  _gap,

                  // Remember Me & Forgot Password
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          SizedBox(
                            height: 24,
                            width: 24,
                            child: Checkbox(
                              value: isRemember,
                              activeColor: const Color(0xFF2563EB),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4),
                              ),
                              onChanged: (value) {
                                setState(() {
                                  isRemember = value!;
                                });
                              },
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            "Remember me",
                            style: TextStyle(color: Colors.grey[700]),
                          ),
                        ],
                      ),
                      TextButton(
                        onPressed: () {},
                        child: const Text(
                          "Forgot password?",
                          style: TextStyle(
                            color: Color(0xFF2563EB),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),

                  _gap,

                  // Login Button
                  ButtonWidget(
                    text: "Log in",
                    icon: Icons.arrow_forward,
                    onPressed: login,
                  ),

                  const SizedBox(height: 24),

                  // Create Account
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "New to QEvent? ",
                        style: TextStyle(color: Colors.grey[700]),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushReplacementNamed(
                              context, AppRoute.registerRoute);
                        },
                        child: const Text(
                          "Create an account",
                          style: TextStyle(
                            color: Color(0xFF2563EB),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 80),

                  // Footer
                  Center(
                    child: Column(
                      children: const [
                        Text(
                          "Secure and private, always.",
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "Access is verified against your account role.",
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}