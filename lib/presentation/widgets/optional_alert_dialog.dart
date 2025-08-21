import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kbdsi_mobile/common/constants.dart';

class OptionalAlertDialog extends StatelessWidget {
  final String image;
  final String title;
  final String content;
  final Widget yesText;
  final void Function()? onYes;
  final void Function()? onNo;
  const OptionalAlertDialog({
    super.key,
    required this.image,
    required this.title,
    required this.content,
    required this.yesText,
    required this.onYes,
    required this.onNo
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: lessWhite,
          borderRadius: BorderRadius.circular(16),
        ),
        height: 250,
        width: 280,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(image, width: 76.0, height: 76.0, fit: BoxFit.contain),
            const SizedBox(height: 8.0),
            Text(
              title,
              style: GoogleFonts.inter(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              content,
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(height: 8.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ElevatedButton(
                  style: const ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(redBold),
                  ),
                  onPressed: onNo,
                  child: Text(
                    "No",
                    style: GoogleFonts.inter(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: white,
                    ),
                  ),
                ),
                ElevatedButton(
                  style: const ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(greenBold),
                  ),
                  onPressed: onYes,
                  child: yesText
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
