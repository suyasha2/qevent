import 'package:flutter/material.dart';
import 'package:qevent/pages/sign_up_pages.dart';
import 'package:qevent/widget/button_widget.dart';
import 'package:qevent/widget/textfield_widget.dart';

class LoginPages extends StatefulWidget {
  const new({super.key});

    @override
  State<LoginPages> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPages> {
  // Variables & Controllers
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final _globalKey = GlobalKey<FormState>();

  bool isObscure = true;
  bool isRemember = false;

  final _gap = SizedBox(height: 16);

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

  // Login Logic
  void login() {
    if (!_globalKey.currentState!.validate()) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => DashboardPage()),
    );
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
      backgroundColor: Color(0xFFF8F9FA),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Form(
            key: _globalKey,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 20),

                  // Header Text
                  Text(
                    "WELCOME BACK TO QEVENT",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2563EB),
                      letterSpacing: 1,
                    ),
                  ),

                  SizedBox(height: 8),

                  Text(
                    "Log in to QEvent",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E293B),
                    ),
                  ),

                  SizedBox(height: 8),

                  Text(
                    "Pick up where you left off.",
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.grey[600],
                    ),
                  ),

                  SizedBox(height: 40),

                  // Email Field
                  TextFieldWidget(
                    controller: emailController,
                    labelText: "Email address",
                    hintText: "",
                    errorText: "Email cannot be empty",
                    keyboardType: TextInputType.emailAddress,
                    suffixIcon: Icon(Icons.email_outlined, color: Colors.grey),
                  ),

                  _gap,

                  // Password Field
                  TextFieldWidget(
                    controller: passwordController,
                    labelText: "Password",
                    hintText: "",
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
                              activeColor: Color(0xFF2563EB),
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
                          SizedBox(width: 8),
                          Text(
                            "Remember me",
                            style: TextStyle(color: Colors.grey[700]),
                          ),
                        ],
                      ),
                      TextButton(
                        onPressed: () {},
                        child: Text(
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

                  SizedBox(height: 24),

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
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => SignupPage(),
                            ),
                          );
                        },
                        child: Text(
                          "Create an account",
                          style: TextStyle(
                            color: Color(0xFF2563EB),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 80),

                  // Footer
                  Center(
                    child: Column(
                      children: [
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

// Temporary DashboardPage for navigation
class DashboardPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Dashboard")),
      body: Center(child: Text("Dashboard Page")),
    );
  }
}
