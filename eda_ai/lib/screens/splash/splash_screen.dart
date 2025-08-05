import 'dart:async';
import 'package:eda_ai/screens/router.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Timer(const Duration(milliseconds: 1500), () {
      Navigator.pushNamedAndRemoveUntil(
        context,
        AppRouterNames.tabBoxRoute,
        (route) => false,
      );
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Text(
          "Eda Ai",
          style: TextStyle(fontSize: 50, fontWeight: FontWeight.w900),
        ),
      ),
    );
  }
}
