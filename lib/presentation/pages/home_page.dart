// ignore_for_file: use_build_context_synchronously

import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kbdsi_mobile/common/constants.dart';
import 'package:kbdsi_mobile/common/localization.dart';
import 'package:kbdsi_mobile/common/state_enum.dart';
import 'package:kbdsi_mobile/presentation/widgets/alert_dialog.dart';
import 'package:kbdsi_mobile/presentation/widgets/form_widget.dart';
import 'package:kbdsi_mobile/presentation/widgets/optional_alert_dialog.dart';
import 'package:kbdsi_mobile/presentation/widgets/signature_widget.dart';
import 'package:kbdsi_mobile/providers/approval_provider.dart';
import 'package:kbdsi_mobile/providers/auth_provider.dart';
import 'package:kbdsi_mobile/providers/localizations_provider.dart';
import 'package:kbdsi_mobile/providers/logout_provider.dart';
import 'package:provider/provider.dart';
import 'package:wolt_modal_sheet/wolt_modal_sheet.dart';

class HomePage extends StatefulWidget {
  static const routeName = '/HomeScreen';
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    final approvalProvider = context.read<ApprovalProvider>();
    Future.microtask(() async => approvalProvider.getListApproval());
  }

  bool isSelected = false;

  void toggleSwitch(bool value) {
    setState(() {
      isSelected = !isSelected;
    });
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Image.asset(
                        "assets/header_logo.png",
                        height: 100.0,
                        width: 140,
                        fit: BoxFit.fill,
                      ),
                      const SizedBox(width: 16.0),
                      Flexible(
                        child: Consumer<LocalizationsProvider>(
                          builder: (context, provider, child) {
                            final isSelected =
                                provider.locale.languageCode == 'en';
                            return switchLanguage(isSelected, provider);
                          },
                        ),
                      ),
                      const SizedBox(width: 4.0),
                      Consumer<LogoutProvider>(
                        builder: (context, value, child) {
                          return Expanded(
                            child: ElevatedButton(
                              style: ButtonStyle(
                                shape: WidgetStatePropertyAll(
                                  BeveledRectangleBorder(
                                    borderRadius: BorderRadius.circular(3),
                                  ),
                                ),
                                backgroundColor: const WidgetStatePropertyAll(
                                  baseYellow,
                                ),
                              ),
                              onPressed: () async {
                                showDialog(
                                  context: context,
                                  builder: (context) => OptionalAlertDialog(
                                    image: "assets/question.png",
                                    title: 'Sign Out',
                                    content: "Do you want to Sign Out ?",
                                    yesText: value.isLoading
                                        ? const CircularProgressIndicator()
                                        : Text(
                                            "Yes",
                                            style: GoogleFonts.inter(
                                              fontSize: 18,
                                              fontWeight: FontWeight.w600,
                                              color: white,
                                            ),
                                          ),
                                    onNo: () => Navigator.pop(context),
                                    onYes: () async {
                                      final authProvider = context
                                          .read<AuthProvider>();
                                      await value.postLogout(authProvider.token!);
                                      if (value.requestState ==
                                          RequestState.loaded) {
                                        authProvider.logout();
                                        Navigator.pushNamedAndRemoveUntil(
                                          context,
                                          '/SignInScreen',
                                          ModalRoute.withName('/'),
                                        );
                                      } else if (value.requestState ==
                                          RequestState.error) {
                                        Navigator.pop(context);
                                        showDialog(
                                          context: context,
                                          builder: (context) => MyAlertDialog(
                                            image: "assets/failed.png",
                                            title: "Error",
                                            content: value.message,
                                          ),
                                        );
                                      }
                                    },
                                  ),
                                );
                              },
                              child: Text(
                                AppLocalizations.of(context)!.log_out,
                                style: hbutton,
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            AppLocalizations.of(context)!.greeting_text,
                            style: htitle2,
                          ),
                          SizedBox(
                            width: MediaQuery.of(context).size.width * 0.5,
                            child: Text(
                              authProvider.name ?? "No Name",
                              style: htitle,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      const Icon(Icons.search, size: 24.0),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16.0),
            Container(
              height: 50,
              width: double.infinity,
              decoration: const BoxDecoration(color: baseYellow),
              child: Center(
                child: Text(
                  AppLocalizations.of(context)!.approval_text,
                  style: htitle.copyWith(color: white),
                ),
              ),
            ),
            const SizedBox(height: 16.0),
            Consumer<ApprovalProvider>(
              builder: (context, value, child) {
                if (value.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (value.requestState == RequestState.empty) {
                  return const Text("Sedang Error");
                } else {
                  return Flexible(
                    child: ListView.builder(
                      itemCount: value.approvals.length,
                      itemBuilder: (context, index) {
                        final items = value.approvals[index];
                        final department = items.department!;
                        final formattedTime = items.applyTime != null
                            ? "${items.applyTime!.day.toString().padLeft(2, '0')}-${items.applyTime!.month.toString().padLeft(2, '0')}-${items.applyTime!.year} ${items.applyTime!.hour.toString().padLeft(2, '0')}:${items.applyTime!.minute.toString().padLeft(2, '0')}"
                            : "-";
                        return GestureDetector(
                          onTap: () => _showApprovalSheet(context, department),
                          child: Container(
                            padding: const EdgeInsets.all(10),
                            margin: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: const BoxDecoration(
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey,
                                  blurRadius: 3,
                                  spreadRadius: 1,
                                  blurStyle: BlurStyle.outer,
                                ),
                              ],
                              color: Colors.white,
                              borderRadius: BorderRadius.all(
                                Radius.circular(8),
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      items.nameUser ?? "No Name",
                                      style: cardtitle,
                                    ),
                                    Container(
                                      padding: const EdgeInsets.all(5),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(5),
                                        color: const Color(0xffFEEDED),
                                      ),
                                      child: Text(
                                        items.status ?? "Undefined",
                                        style: cardcontent.copyWith(
                                          color: redBold,
                                          fontSize: 10,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 5.0),
                                Text(
                                  items.description ?? "undefined",
                                  style: cardcontent,
                                ),
                                Text(formattedTime, style: cardsubtitle),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget switchLanguage(bool isSelected, LocalizationsProvider provider) {
    return SizedBox(
      width: 100,
      child: AnimatedToggleSwitch<bool>.dual(
        current: isSelected,
        first: false,
        second: true,
        height: 45,
        style: const ToggleStyle(borderColor: Colors.transparent),
        borderWidth: 5.0,
        onChanged: (b) {
          final newLocale = b ? const Locale('en') : const Locale('id');
          provider.setLocale(newLocale);
        },
        styleBuilder: (b) => ToggleStyle(
          backgroundColor: baseYellow,
          indicatorColor: white,
          borderRadius: BorderRadius.circular(30),
          indicatorBorderRadius: BorderRadius.circular(40),
        ),
        iconBuilder: (value) => Image.asset(
          value ? 'assets/english_flag.png' : 'assets/indo_flag.png',
          width: 24,
          height: 24,
          fit: BoxFit.fill,
        ),
        textBuilder: (value) => value
            ? Center(child: Text('ENG', style: hbutton))
            : Center(child: Text('IND', style: hbutton)),
      ),
    );
  }

  void _showApprovalSheet(BuildContext context, String department) {
    WoltModalSheet.show(
      context: context,
      pageListBuilder: (context) {
        if (department == "Aplikasi") {
          return [
            formPage(context, department),
            signPage(context, department),
            accPage(context),
            rejectPage(context),
          ];
        }
        return [
          formPage(context, department),
          signPage(context, department),
          accPage(context),
          rejectPage(context),
        ];
      },
    );
  }

  SliverWoltModalSheetPage formPage(BuildContext context, String department) {
    return WoltModalSheetPage(
      enableDrag: true,
      pageTitle: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Ibu Kita Kartini", style: kSubTitle),
            Container(
              padding: const EdgeInsets.all(5),
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(5)),
                color: Color(0xffFEEDED),
              ),
              child: Text("Urgent", style: kContent.copyWith(color: redBold)),
            ),
          ],
        ),
      ),
      child: FormPageContent(department: department),
    );
  }

  SliverWoltModalSheetPage signPage(BuildContext context, String department) {
    return WoltModalSheetPage(
      leadingNavBarWidget: IconButton(
        onPressed: () {
          WoltModalSheet.of(context).showPrevious();
        },
        icon: const Icon(Icons.arrow_back, size: 24.0),
      ),
      child: SignatureWidget(department: department),
    );
  }

  SliverWoltModalSheetPage accPage(BuildContext context) {
    return WoltModalSheetPage(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: SizedBox(
          width: double.infinity,
          height: 350,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text("Thank You", style: kSubTitle),
              Text(
                "has confirmed the approval that has been filled in",
                style: kContent,
              ),
              ElevatedButton(
                style: const ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(redBold),
                ),
                onPressed: () {},
                child: Text(
                  "Oke",
                  style: kContent.copyWith(color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  SliverWoltModalSheetPage rejectPage(BuildContext context) {
    return WoltModalSheetPage(
      leadingNavBarWidget: IconButton(
        onPressed: () {
          WoltModalSheet.of(context).showAtIndex(0);
        },
        icon: const Icon(Icons.arrow_back, size: 24.0),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: SizedBox(
          width: double.infinity,
          height: MediaQuery.of(context).size.height * 0.5,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text("Reject", style: kSubTitle),
              Text("Provide a reason why it was rejected", style: kContent),
              const SizedBox(height: 8.0),
              TextFormField(
                maxLines: 5,
                decoration: const InputDecoration(
                  hintText: 'Comment',
                  hintStyle: TextStyle(color: Colors.blueGrey),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blueGrey),
                  ),
                ),
                onChanged: (value) {},
              ),
              const SizedBox(height: 8.0),
              ElevatedButton(
                style: const ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(redBold),
                ),
                onPressed: () {},
                child: Text(
                  "Oke",
                  style: kContent.copyWith(color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
