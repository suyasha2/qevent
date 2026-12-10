
import 'package:flutter/material.dart';
import 'package:qevent/widget/logo_widget.dart';
import 'package:qevent/pages/onboarding_page.dart';

class SplashPage extends StatefulWidget {
  const new({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState(){
    super.initState();

    //Timer to nagivate
    Future.delayed(Duration(seconds: 5),(){
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
      MaterialPageRoute(
        builder: (context) => OnboardingPage(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child:Padding(padding: EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //app Logo Widget
            LogoWidget(),
          ],
        ),)
      ),
    );

  }
}