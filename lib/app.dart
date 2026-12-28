import 'package:flutter/material.dart';
import 'package:qevent/pages/splash_screen_pages.dart';
import 'package:qevent/routes/app_route.dart';
import 'package:qevent/theme/theme_data.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'QEvent',
      theme: getApplicationTheme(),
      initialRoute: AppRoute.splashRoute,
      routes: AppRoute.getAppRoutes(),
    );
  }
}