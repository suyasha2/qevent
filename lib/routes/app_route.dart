import 'package:qevent/pages/dashboard_pages.dart';
import 'package:qevent/pages/login_pages.dart';
import 'package:qevent/pages/sign_up_pages.dart';
import 'package:qevent/pages/onboarding_page.dart';
import 'package:flutter/material.dart';
import 'package:qevent/pages/splash_screen_pages.dart';

class AppRoute {
  AppRoute._();

  static const String splashRoute = '/';
  static const String onboardingRoute = '/onboarding';
  static const String loginRoute = '/login';
  static const String registerRoute = '/register';
  static const String homeRoute = '/home';

  static Map<String, WidgetBuilder> getAppRoutes() {
    return {
      splashRoute: (context) => const SplashPage(),
      onboardingRoute: (context) => const OnboardingPage(),
      loginRoute: (context) => const LoginPage(),
      registerRoute: (context) => const SignupPage(),
      homeRoute: (context) => const DashboardPage(),
    };
  }
}