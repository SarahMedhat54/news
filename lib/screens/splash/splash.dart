import 'dart:async';

import 'package:flutter/material.dart';
import 'package:news/core/app_colors.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 2), () {
      // Navigator.pushNamed(context, Onboarding.routeName);

      // Navigator.pushNamed(context, Main.routeName);
    });
  }

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Stack(
        children: [
          Column(
            children: [
              Center(child: Image.asset("assets/images/news_logo.png")),

              Positioned(
                 bottom: 0,
                right: 0,
                //top: 0,
                child: Image.asset(
                  "assets/images/news_branding.png",
                  width: 80,
                  height: 80,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
