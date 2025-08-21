import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kbdsi_mobile/common/constants.dart';

class ForgotPassDialog extends StatelessWidget {
  final String image;
  final String title;
  final String content;
  final String? subContent;
  const ForgotPassDialog({
    super.key,
    required this.image,
    required this.title,
    required this.content,
    this.subContent,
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
        height: MediaQuery.of(context).size.height * 0.4,
        width: MediaQuery.of(context).size.width * 1.5,
        child: Stack(
          children: [
            Positioned(
              top: 1,
              right: 1,
              child: IconButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                icon: const Icon(Icons.close, size: 24.0),
              ),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  image,
                  width: MediaQuery.of(context).size.width * 0.5,
                  height: 76.0,
                  fit: BoxFit.contain,
                ),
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
                Text(
                  subContent!,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 8.0),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
