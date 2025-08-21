// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:kbdsi_mobile/common/constants.dart';
import 'package:kbdsi_mobile/common/localization.dart';
import 'package:kbdsi_mobile/common/state_enum.dart';
import 'package:kbdsi_mobile/presentation/widgets/alert_dialog.dart';
import 'package:kbdsi_mobile/presentation/widgets/forgot_pass_dialog.dart';
import 'package:kbdsi_mobile/presentation/widgets/textfield_widget.dart';
import 'package:kbdsi_mobile/providers/auth_provider.dart';
import 'package:kbdsi_mobile/providers/login_provider.dart';
import 'package:provider/provider.dart';

class SigninPage extends StatefulWidget {
  static const routeName = '/SignInScreen';
  const SigninPage({super.key});

  @override
  State<SigninPage> createState() => _SigninPageState();
}

class _SigninPageState extends State<SigninPage> {
  final _formKey = GlobalKey<FormState>();
  String? _passwordErrorText;
  String? _nipText;
  bool _obscureText = true;
  final TextEditingController _nipController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _nipController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Consumer<LoginProvider>(
          builder: (context, provider, _) {
            return SingleChildScrollView(
              child: Center(
                child: Column(
                  children: [
                    Image.asset(
                      "assets/auth_logo.png",
                      width: 200,
                      height: 200,
                      fit: BoxFit.cover,
                    ),
                    const SizedBox(height: 16),
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 16.0),
                      height: MediaQuery.of(context).size.height * 0.47,
                      width: MediaQuery.of(context).size.width,
                      decoration: BoxDecoration(
                        color: white,
                        boxShadow: const [
                          BoxShadow(
                            color: grey,
                            blurRadius: 2,
                            spreadRadius: 1,
                            blurStyle: BlurStyle.outer,
                          ),
                        ],
                        borderRadius: BorderRadius.circular(16),
                      ),
                      padding: const EdgeInsets.symmetric(
                        vertical: 16,
                        horizontal: 20,
                      ),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text.rich(
                              TextSpan(
                                text: AppLocalizations.of(
                                  context,
                                )!.welcome_to_kb,
                                children: [
                                  TextSpan(
                                    text: tKbBank,
                                    style: tsLoginPoppins.copyWith(
                                      color: baseYellow,
                                    ),
                                  ),
                                ],
                                style: tsLoginPoppins,
                              ),
                            ),
                            Text(
                              AppLocalizations.of(context)!.sign_in,
                              style: sOnboarding,
                            ),
                            const SizedBox(height: 12),
                            Flexible(
                              child: SizedBox(
                                height:
                                    MediaQuery.of(context).size.height * 0.28,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      AppLocalizations.of(context)!.nip_text,
                                      style: tsLoginPoppins,
                                    ),
                                    const SizedBox(height: 4),
                                    Flexible(
                                      child: TextfieldWidget(
                                        obscureText: false,
                                        textEditingController: _nipController,
                                        textInputType: TextInputType.number,
                                        hintText: AppLocalizations.of(
                                          context,
                                        )!.nip_text,
                                        validator: (value) {
                                          if (_nipText != null) {
                                            final error = _nipText;
                                            _nipText = null;
                                            return error;
                                          }
                                          if (value == null || value.isEmpty) {
                                            return AppLocalizations.of(
                                              context,
                                            )!.error_nip;
                                          }
                                          return null;
                                        },
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    Text(
                                      AppLocalizations.of(context)!.enter_pass,
                                      style: tsLoginPoppins,
                                    ),
                                    const SizedBox(height: 4),
                                    Flexible(
                                      child: TextfieldWidget(
                                        obscureText: _obscureText,
                                        icon: IconButton(
                                          icon: Icon(
                                            _obscureText
                                                ? Icons.visibility
                                                : Icons.visibility_off,
                                          ),
                                          onPressed: () {
                                            setState(() {
                                              _obscureText = !_obscureText;
                                            });
                                          },
                                        ),
                                        textEditingController:
                                            _passwordController,
                                        textInputType:
                                            TextInputType.visiblePassword,
                                        hintText: "Password",
                                        validator: (value) {
                                          if (_passwordErrorText != null) {
                                            final error = _passwordErrorText;
                                            _passwordErrorText = null;
                                            return error;
                                          }
                                          if (value == null || value.isEmpty) {
                                            return AppLocalizations.of(
                                              context,
                                            )!.error_pass;
                                          }
                                          return null;
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 8.0),
                            GestureDetector(
                              onTap: () => showDialog(
                                context: context,
                                builder: (context) => const ForgotPassDialog(
                                  image: "assets/padlock.png",
                                  title: "Forgot Password",
                                  content:
                                      "If you have forgotten your password, please contact the IT Service Desk to request a password reset through the following channels:",
                                  subContent:
                                      "Website via intranet: servicedeskplus/ \n Email: service.desk@kbbank.co.id \nWhatsApp Admin: +62 851-8306-1432",
                                ),
                              ),
                              child: Text(
                                tForgotPass,
                                style: tsLoginPoppins.copyWith(
                                  color: Colors.blue[200],
                                ),
                              ),
                            ),
                            const SizedBox(height: 6),
                            SizedBox(
                              height: 42,
                              width: double.infinity,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: baseYellow,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                ),
                                onPressed: () {
                                  FocusManager.instance.primaryFocus?.unfocus();
                                  _handleLogin(context);
                                },
                                child: provider.isLoadingLogin
                                    ? const CircularProgressIndicator(
                                        color: Colors.white,
                                        strokeWidth: 2,
                                      )
                                    : Text(
                                        tSignin,
                                        style: sOnboarding.copyWith(
                                          color: white,
                                          fontSize: 14,
                                        ),
                                      ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  void _handleLogin(BuildContext context) async {
    final loginProvider = Provider.of<LoginProvider>(context, listen: false);
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final scaffoldMessenger = ScaffoldMessenger.of(context);

    final nip = _nipController.text.trim();
    final password = _passwordController.text.trim();

    if (!_formKey.currentState!.validate()) return;

    if (nip.isEmpty || password.isEmpty) {
      scaffoldMessenger.showSnackBar(
        const SnackBar(content: Text("NIP dan Password tidak boleh kosong")),
      );
      return;
    }

    await loginProvider.postLogin(nip, password);

    switch (loginProvider.requestState) {
      case RequestState.loaded:
        final token = loginProvider.loginModel.data?.accessToken;
        final name = loginProvider.loginModel.data?.profile?.fullName;
        final refresh = loginProvider.loginModel.data!.refreshToken;
        final expTime = loginProvider.loginModel.data!.expiresIn;
        if (token != null) {
          await authProvider.login(token, name ?? "", refresh, expTime);
          Navigator.pushNamedAndRemoveUntil(
            context,
            '/HomeScreen',
            ModalRoute.withName('/'),
          );
        }
        break;

      case RequestState.empty:
        setState(() {
          _passwordErrorText = "*${loginProvider.message}";
          _nipText = "*${loginProvider.message}";
        });
        _formKey.currentState!.validate();
        break;

      case RequestState.error:
        final textError = loginProvider.message;
        showDialog(
          context: context,
          builder: (context) => MyAlertDialog(
            image: "assets/failed.png",
            title: "Sign In Failed",
            content: textError,
          ),
        );
        break;

      default:
        scaffoldMessenger.showSnackBar(
          const SnackBar(content: Text("Terjadi kesalahan saat login")),
        );
        break;
    }
  }
}
