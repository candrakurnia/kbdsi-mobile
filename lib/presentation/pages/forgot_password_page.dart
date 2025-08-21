import 'package:flutter/material.dart';
import 'package:kbdsi_mobile/common/constants.dart';
import 'package:kbdsi_mobile/common/localization.dart';
import 'package:kbdsi_mobile/presentation/widgets/alert_dialog.dart';
import 'package:kbdsi_mobile/presentation/widgets/textfield_widget.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final TextEditingController _emailController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          controller: _scrollController,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Image.asset(
                  "assets/auth_logo.png",
                  width: 200.0,
                  height: 200.0,
                  fit: BoxFit.cover,
                ),
                const SizedBox(height: 16.0),
                formPassword(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget formPassword(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.width / 1,
      width: MediaQuery.of(context).size.width / 1.1,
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
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const ImageIcon(
              AssetImage("assets/arrow_back.png"),
              size: 24.0,
            ),
          ),
          Text.rich(
            TextSpan(
              text: AppLocalizations.of(context)!.welcome_to_kb,
              children: [
                TextSpan(
                  text: tKbBank,
                  style: tsLoginPoppins.copyWith(color: baseYellow),
                ),
              ],
              style: tsLoginPoppins,
            ),
          ),
          Text(AppLocalizations.of(context)!.forgot_text, style: sOnboarding),
          const SizedBox(height: 8.0),
          Text(AppLocalizations.of(context)!.forgot_desc, style: htitle2),
          const SizedBox(height: 8.0),
          Text(AppLocalizations.of(context)!.email, style: tsLoginPoppins),
          const SizedBox(height: 4.0),
          TextfieldWidget(
            obscureText: true,
            textEditingController: _emailController,
            textInputType: TextInputType.emailAddress,
            hintText: "Email",
            validator: (value) {
              if (value!.isEmpty) {
                return "Email tidak boleh kosong";
              }
              return null;
            },
          ),
          const SizedBox(height: 24.0),
          SizedBox(
            height: 42,
            width: MediaQuery.of(context).size.width / 1,
            child: ElevatedButton(
              style: ButtonStyle(
                shape: WidgetStatePropertyAll(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(5),
                  ),
                ),
                backgroundColor: const WidgetStatePropertyAll(baseYellow),
              ),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => const MyAlertDialog(
                    image: "assets/ceklist.png",
                    title: "Success",
                    content: "Email sent successfully",
                  ),
                );
              },
              child: Text(
                AppLocalizations.of(context)!.verif_email,
                style: sOnboarding.copyWith(color: white, fontSize: 14),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
