import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ShortInfo extends StatelessWidget {
  final String label;
  final String data;
  final String image;

  const ShortInfo({
    super.key,
    required this.label,
    required this.data,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Row(
      children: [
        Image.asset(
          image,
          scale: 8,
        ),
        SizedBox(
          width: size.width * 0.012,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontWeight: FontWeight.w300,
                fontSize: size.width * 0.036,
              ),
            ),
            SizedBox(
              height: size.height * 0.008,
            ),
            Text(
              data,
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: size.width * 0.034,
              ),
            ),
          ],
        )
      ],
    );
  }
}
