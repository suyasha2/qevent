import 'package:flutter/material.dart';
import 'package:qevent/pages/splash_screen_pages.dart';
import 'package:qevent/theme/theme_data.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'QEvent',
      theme: AppTheme.getApplicationTheme(),
      home: const SplashPage(),
    );
  }
}