import 'package:flutter/material.dart';
import 'package:qevent/pages/login_pages.dart';
import 'package:qevent/theme/theme_data.dart';
import 'package:qevent/widget/button_widget.dart';
import 'package:qevent/widget/textfield_widget.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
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

  void signup() {
    if (!_globalKey.currentState!.validate()) return;

    if (!isAgree) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please agree to the Terms of Service')),
      );
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
    );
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
                  const Text(
                    'NEW TO QEVENT?',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primaryBlue,
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Create your account',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'A few details. A whole world of experiences.',
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 32),
                  TextFieldWidget(
                    controller: nameController,
                    labelText: 'Full name *',
                    hintText: 'Enter your name',
                    errorText: 'Full name cannot be empty',
                    suffixIcon: const Icon(Icons.person_outline, color: Colors.grey),
                  ),
                  _gap,
                  TextFieldWidget(
                    controller: emailController,
                    labelText: 'Email address *',
                    hintText: 'Enter your email address',
                    errorText: 'Email cannot be empty',
                    keyboardType: TextInputType.emailAddress,
                    suffixIcon: const Icon(Icons.email_outlined, color: Colors.grey),
                  ),
                  _gap,
                  TextFieldWidget(
                    controller: phoneController,
                    labelText: 'Phone number *',
                    hintText: 'Enter your mobile number',
                    errorText: 'Phone number cannot be empty',
                    keyboardType: TextInputType.phone,
                    suffixIcon: const Icon(Icons.phone_outlined, color: Colors.grey),
                  ),
                  _gap,
                  TextFieldWidget(
                    controller: passwordController,
                    labelText: 'Password *',
                    hintText: '****',
                    errorText: 'Password cannot be empty',
                    isObscure: isObscure,
                    suffixIcon: IconButton(
                      icon: Icon(
                        isObscure ? Icons.visibility_off : Icons.visibility,
                        color: Colors.grey,
                      ),
                      onPressed: () => setState(() => isObscure = !isObscure),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Use 8+ characters, a number and an uppercase letter.',
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                  _gap,
                  TextFieldWidget(
                    controller: confirmPasswordController,
                    labelText: 'Confirm password *',
                    hintText: '****',
                    errorText: 'Confirm password cannot be empty',
                    isObscure: isConfirmObscure,
                    suffixIcon: IconButton(
                      icon: Icon(
                        isConfirmObscure ? Icons.visibility_off : Icons.visibility,
                        color: Colors.grey,
                      ),
                      onPressed: () =>
                          setState(() => isConfirmObscure = !isConfirmObscure),
                    ),
                  ),
                  _gap,
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 24,
                        width: 24,
                        child: Checkbox(
                          value: isAgree,
                          activeColor: AppTheme.primaryBlue,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                          ),
                          onChanged: (value) =>
                              setState(() => isAgree = value ?? false),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'I agree to the Terms of Service and Privacy Policy.',
                          style: TextStyle(color: Colors.grey[700], fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  ButtonWidget(
                    text: 'Create account',
                    icon: Icons.arrow_forward,
                    onPressed: signup,
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Already have account? ',
                          style: TextStyle(color: Colors.grey[700])),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (_) => const LoginPage()),
                          );
                        },
                        child: const Text(
                          'Log in',
                          style: TextStyle(
                            color: AppTheme.primaryBlue,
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