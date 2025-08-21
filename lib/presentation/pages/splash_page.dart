import 'dart:async';

import 'package:flutter/material.dart';
import 'package:kbdsi_mobile/providers/auth_provider.dart';
import 'package:provider/provider.dart';

class SplashPage extends StatefulWidget {
  static const routeName = '/SplashScreen';
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  startSplashscreen() async {
    var duration = const Duration(seconds: 3);
    final authProvider = Provider.of<AuthProvider>(context, listen: false);

    return Timer(duration, () {
      if (authProvider.isLoggedIn) {
        Navigator.pushReplacementNamed(context, '/HomeScreen');
      } else {
        Navigator.pushReplacementNamed(context, '/WelcomeScreen');
      }
    });
  }

  @override
  void initState() {
    super.initState();
    startSplashscreen();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Image.asset(
        "assets/splash_logo.png",
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.cover,
      ),
    );
  }
}
