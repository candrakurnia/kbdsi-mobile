import 'package:flutter/material.dart';
import 'package:kbdsi_mobile/common/constants.dart';
import 'package:step_progress/step_progress.dart';
import 'package:wolt_modal_sheet/wolt_modal_sheet.dart';

class FormPageContent extends StatefulWidget {
  final String department;
  const FormPageContent({super.key, required this.department});

  @override
  State<FormPageContent> createState() => _FormPageContentState();
}

class _FormPageContentState extends State<FormPageContent> {
  late final StepProgressController stepController;

  @override
  void initState() {
    super.initState();
    stepController = StepProgressController(totalSteps: 3);
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.5,
      child: SingleChildScrollView(
        controller: ScrollController(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 8.0),
              widget.department == "Aplikasi"
                  ? StepProgress(
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      width: MediaQuery.of(context).size.width * 0.7,
                      currentStep: 1,
                      totalSteps: 3,
                      controller: stepController,
                      nodeTitles: const ['Approved by', 'Step 2', 'Step 3'],
                      nodeSubTitles: const ['Marketing Lead'],
                      theme: const StepProgressThemeData(
                        nodeLabelAlignment: StepLabelAlignment.bottom,
                        stepLineSpacing: 1,
                        stepLineStyle: StepLineStyle(lineThickness: 2),
                        nodeLabelStyle: StepLabelStyle(
                          maxWidth: 62,
                          titleStyle: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w400,
                          ),
                          subTitleStyle: TextStyle(
                            fontSize: 8,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    )
                  : const SizedBox(),
              Text(
                "Marcokolo has applied for leave and needs approval, click for more details",
                style: kContent,
              ),
              SizedBox(height: MediaQuery.of(context).size.height * 0.4),
              SizedBox(
                height: 150,
                child: ListView(
                  children: [
                    ListTile(
                      leading: const ImageIcon(
                        NetworkImage(
                          "https://res.cloudinary.com/dotz74j1p/raw/upload/v1716045034/hq49vwdxhenajfbqwdu6.png",
                        ),
                        size: 24.0,
                      ),
                      title: Text("Suherman", style: kContent),
                      subtitle: Text("Hallo Apakabar?", style: kContent2),
                    ),
                    ListTile(
                      leading: const ImageIcon(
                        NetworkImage(
                          "https://res.cloudinary.com/dotz74j1p/raw/upload/v1716045034/hq49vwdxhenajfbqwdu6.png",
                        ),
                        size: 24.0,
                      ),
                      title: Text("Suherman Tarjo", style: kContent),
                      subtitle: Text("Hallo Apakabar?", style: kContent2),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor:
                          Colors.transparent,
                      padding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                      WoltModalSheet.of(context).showNext();
                    },
                    child: Ink(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [greenLight, greenBold],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Container(
                        alignment: Alignment.center,
                        constraints: const BoxConstraints(
                          minHeight: 42,
                          minWidth: 100,
                        ),
                        child: Text(
                          "Approve",
                          style: kContent.copyWith(color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor:
                          Colors.transparent,
                      padding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                      WoltModalSheet.of(context).showAtIndex(3);
                    },
                    child: Ink(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [redLight, redBold],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Container(
                        alignment: Alignment.center,
                        constraints: const BoxConstraints(
                          minHeight: 42,
                          minWidth: 100,
                        ),
                        child: Text(
                          "Reject",
                          style: kContent.copyWith(color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8.0),
            ],
          ),
        ),
      ),
    );
  }
}