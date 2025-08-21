import 'package:flutter/material.dart';
import 'package:kbdsi_mobile/common/constants.dart';
import 'package:kbdsi_mobile/common/localization.dart';

class WelcomePage extends StatelessWidget {
  static const routeName = '/WelcomeScreen';
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                "assets/welcome_pic.png",
                width: MediaQuery.of(context).size.width / 1.2,
                height: MediaQuery.of(context).size.height / 2.4,
                fit: BoxFit.fill,
              ),
              const SizedBox(
                height: 48.0,
              ),
              Text(
                AppLocalizations.of(context)!.onboarding_title,
                textAlign: TextAlign.center,
                style: sOnboarding.copyWith(color: baseYellow),
              ),
              const SizedBox(
                height: 24.0,
              ),
              SizedBox(
                width: 320,
                height: 52,
                child: ElevatedButton(
                  style: const ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(baseYellow)),
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, '/SignInScreen');
                  },
                  child: Text(
                    AppLocalizations.of(context)!.sign_in,
                    style: sOnboarding.copyWith(color: Colors.white, fontSize: 20),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
