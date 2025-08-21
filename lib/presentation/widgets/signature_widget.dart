import 'package:flutter/material.dart';
import 'package:kbdsi_mobile/common/constants.dart';
import 'package:signature/signature.dart';
import 'package:wolt_modal_sheet/wolt_modal_sheet.dart';

class SignatureWidget extends StatefulWidget {
  final String department;
  const SignatureWidget({super.key, required this.department});

  @override
  State<SignatureWidget> createState() => _SignatureWidgetState();
}

class _SignatureWidgetState extends State<SignatureWidget> {
  final SignatureController _controller = SignatureController(
    penStrokeWidth: 3,
    penColor: Colors.black,
    exportBackgroundColor: Colors.white,
  );
  final scrollController = ScrollController();
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.5,
      child: SingleChildScrollView(
        controller: scrollController,
        child: Padding(
          padding: const EdgeInsets.only(left: 16, right: 16, bottom: 64),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Digital Signature", style: kHeader),
              const SizedBox(height: 5.0),
              Text(
                "Please complete the form below to proceed with your request",
                style: kContent,
              ),
              const SizedBox(height: 8.0),
              widget.department == "Aplikasi"
                  ? Row(
                      children: [
                        Text(
                          "Signature",
                          style: kContent.copyWith(color: redBold),
                        ),
                        const SizedBox(width: 8.0),
                        Text("Upload", style: kContent.copyWith(color: grey)),
                      ],
                    )
                  : Text("Signature", style: kContent.copyWith(color: redBold)),
              const SizedBox(height: 4.0),
              Container(color: redBold, width: 60, height: 3),
              const SizedBox(height: 8.0),
              Container(
                height: 200,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                ),
                child: Signature(
                  controller: _controller,
                  backgroundColor: Colors.white,
                ),
              ),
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
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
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
                      colors: [yellow, orange],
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
                      "Approve Document",
                      style: kContent.copyWith(color: Colors.white),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
