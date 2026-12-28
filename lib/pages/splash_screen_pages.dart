
import 'package:flutter/material.dart';
import 'package:qevent/routes/app_route.dart';
import 'package:qevent/widget/logo_widget.dart';
import 'package:qevent/pages/onboarding_page.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, AppRoute.onboardingRoute);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // App Logo
              Image.asset(
                "assets/image/QEvent logo.png",
                height: 150,
                errorBuilder: (context, error, stackTrace) => const Icon(
                  Icons.event,
                  size: 100,
                  color: Color(0xFF2563EB),
                ),
              ),
              const SizedBox(height: 24),

              Text(
                "Your next great moment starts here.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}