
import 'package:flutter/material.dart';
import 'package:qevent/pages/login_pages.dart';
import 'package:qevent/routes/app_route.dart';
import 'package:qevent/widget/button_widget.dart';
import 'package:qevent/widget/textfield_widget.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  // Variables & Controllers
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();
  final _globalKey = GlobalKey<FormState>();

  bool isObscure = true;
  bool isConfirmObscure = true;
  bool isAgree = false;

  final _gap = const SizedBox(height: 16);

  // Validation
  String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Full name cannot be empty";
    }
    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Email cannot be empty";
    }
    if (!value.contains("@")) {
      return "Enter a valid email";
    }
    return null;
  }

  String? validatePhone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Phone number cannot be empty";
    }
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Password cannot be empty";
    }
    if (value.length < 8) {
      return "Password must be at least 8 characters";
    }
    return null;
  }

  String? validateConfirmPassword(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Confirm password cannot be empty";
    }
    if (value != passwordController.text) {
      return "Passwords do not match";
    }
    return null;
  }

  void signup() {
    if (!_globalKey.currentState!.validate()) return;

    if (!isAgree) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please agree to the Terms of Service")),
      );
      return;
    }

    Navigator.pushReplacementNamed(context, AppRoute.loginRoute);
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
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
                    "NEW TO QEVENT?",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF2563EB),
                      letterSpacing: 1,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    "Create your account",
                    style: TextStyle(
                      fontFamily: 'OpenSans',       
                      fontSize: 32,
                      fontWeight: FontWeight.bold,   
                      color: const Color(0xFF1E293B),
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    "A few details. A whole world of experiences.",
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.grey[600],
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Full Name Field
                  TextFieldWidget(
                    controller: nameController,
                    labelText: "Full name *",
                    hintText: "Enter your name",
                    errorText: "Full name cannot be empty",
                    suffixIcon: const Icon(Icons.person_outline, color: Colors.grey),
                  ),

                  _gap,

                  // Email Field
                  TextFieldWidget(
                    controller: emailController,
                    labelText: "Email address *",
                    hintText: "Enter your email address ",
                    errorText: "Email cannot be empty",
                    keyboardType: TextInputType.emailAddress,
                    suffixIcon: const Icon(Icons.email_outlined, color: Colors.grey),
                  ),

                  _gap,

                  // Phone Field
                  TextFieldWidget(
                    controller: phoneController,
                    labelText: "Phone number *",
                    hintText: "Enter your mobile number",
                    errorText: "Phone number cannot be empty",
                    keyboardType: TextInputType.phone,
                    suffixIcon: const Icon(Icons.phone_outlined, color: Colors.grey),
                  ),

                  _gap,

                  // Password Field
                  TextFieldWidget(
                    controller: passwordController,
                    labelText: "Password *",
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

                  const SizedBox(height: 8),

                  Text(
                    "Use 8+ characters, a number and an uppercase letter.",
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),

                  _gap,

                  // Confirm Password Field
                  TextFieldWidget(
                    controller: confirmPasswordController,
                    labelText: "Confirm password *",
                    hintText: "****",
                    errorText: "Confirm password cannot be empty",
                    isObscure: isConfirmObscure,
                    suffixIcon: IconButton(
                      icon: Icon(
                        isConfirmObscure ? Icons.visibility_off : Icons.visibility,
                        color: Colors.grey,
                      ),
                      onPressed: () {
                        setState(() {
                          isConfirmObscure = !isConfirmObscure;
                        });
                      },
                    ),
                  ),

                  _gap,

                  // Terms and Conditions
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 24,
                        width: 24,
                        child: Checkbox(
                          value: isAgree,
                          activeColor: const Color(0xFF2563EB),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                          ),
                          onChanged: (value) {
                            setState(() {
                              isAgree = value!;
                            });
                          },
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          "I agree to the Terms of Service and Privacy Policy.",
                          style: TextStyle(color: Colors.grey[700], fontSize: 13),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Create Account Button
                  ButtonWidget(
                    text: "Create account",
                    icon: Icons.arrow_forward,
                    onPressed: signup,
                  ),

                  const SizedBox(height: 24),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Already have account? ",
                        style: TextStyle(color: Colors.grey[700]),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushReplacementNamed(
                              context, AppRoute.loginRoute);
                        },
                        child: const Text(
                          "Log in",
                          style: TextStyle(
                            color: Color(0xFF2563EB),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}