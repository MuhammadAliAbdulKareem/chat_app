import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../constants.dart';
import 'login_page.dart';

class SplashScreen extends StatelessWidget {
  static const String routeName = '/splashscreen';
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedSplashScreen(
      splash: Container(
        alignment: Alignment.center,
        child:
            LottieBuilder.asset('assets/animations/Chatting Animation 1.json'),
      ),
      nextScreen: LoginPage(),
      backgroundColor: kPrimaryColor,
      splashIconSize: 2000.0,
    );
  }
}
