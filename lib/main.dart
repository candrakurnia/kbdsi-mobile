import 'package:flutter/material.dart';
import 'package:kbdsi_mobile/api/api_service.dart';
import 'package:kbdsi_mobile/common/localization.dart';
import 'package:kbdsi_mobile/db/auth_repository.dart';
import 'package:kbdsi_mobile/presentation/pages/home_page.dart';
import 'package:kbdsi_mobile/presentation/pages/signin_page.dart';
import 'package:kbdsi_mobile/presentation/pages/splash_page.dart';
import 'package:kbdsi_mobile/presentation/pages/welcome_page.dart';
import 'package:kbdsi_mobile/providers/approval_provider.dart';
import 'package:kbdsi_mobile/providers/auth_provider.dart';
import 'package:kbdsi_mobile/providers/localizations_provider.dart';
import 'package:kbdsi_mobile/providers/login_provider.dart';
import 'package:kbdsi_mobile/providers/logout_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final authRepo = AuthRepository();
    final apiService = ApiService(authRepository: authRepo);
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => LoginProvider(apiService: apiService, authRepository: authRepo),
        ),
        ChangeNotifierProvider(
          create: (context) => LogoutProvider(apiService: apiService, authRepository: authRepo),
        ),
        ChangeNotifierProvider(
          create: (context) => AuthProvider(authRepository: AuthRepository()),
        ),
        ChangeNotifierProvider(create: (context) => ApprovalProvider()),
        ChangeNotifierProvider(
          create: (context) => LocalizationsProvider(),
          builder: (context, child) {
            final provider = Provider.of<LocalizationsProvider>(context);
            return MaterialApp(
              title: 'KBDSI Mobile',
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              locale: provider.locale,
              debugShowCheckedModeBanner: false,
              theme: ThemeData(
                colorScheme: ColorScheme.fromSeed(seedColor: Colors.black45),
                useMaterial3: true,
              ),
              initialRoute: SplashPage.routeName,
              routes: {
                SplashPage.routeName: (context) => const SplashPage(),
                SigninPage.routeName: (context) => const SigninPage(),
                WelcomePage.routeName: (context) => const WelcomePage(),
                HomePage.routeName: (context) => const HomePage(),
              },
            );
          },
        ),
      ],
    );
  }
}
