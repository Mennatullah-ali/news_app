import 'dart:async';

import 'package:flutter/material.dart';
import 'package:news_app/core/resources/image_assets.dart';
import 'package:news_app/core/routes_manager.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Timer(Duration(seconds: 2),(){
      Navigator.pushReplacementNamed(context, RoutesManager.home);
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24),
          child: Column(
            children: [
              Spacer(),
              Image.asset(ImageAssets.newsLogo),
              Spacer(),
              Image.asset(ImageAssets.newsBranding),
            ],
          ),
        ),
      ),

    );
  }
}
