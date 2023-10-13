import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_weather_app/screens/widgets/short_info.dart';
import 'package:google_fonts/google_fonts.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      body: Padding(
        padding: EdgeInsets.fromLTRB(
          size.width * 0.07,
          1.2 * kToolbarHeight,
          size.width * 0.08,
          size.width * 0.07,
        ),
        child: SizedBox(
          width: size.width,
          height: size.height,
          child: Stack(
            children: [
              Align(
                alignment: const AlignmentDirectional(-1, -0.8),
                child: Container(
                  width: size.width * 0.80,
                  height: size.height * 0.50,
                  decoration: const BoxDecoration(
                    color: Colors.deepPurple,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              Align(
                alignment: const AlignmentDirectional(4, -0.8),
                child: Container(
                  width: size.width * 0.90,
                  height: size.height * 0.50,
                  decoration: const BoxDecoration(
                    color: Colors.deepPurple,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              Align(
                alignment: const AlignmentDirectional(0, -1.2),
                child: Container(
                  width: size.width,
                  height: size.height * 0.30,
                  decoration: const BoxDecoration(
                    color: Color(0xffffAB40),
                  ),
                ),
              ),
              BackdropFilter(
                filter: ImageFilter.blur(
                  sigmaX: 100.0,
                  sigmaY: 100.0,
                ),
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.transparent,
                  ),
                ),
              ),
              SizedBox(
                width: size.width,
                height: size.height,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Colombo, Sri Lanka",
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontWeight: FontWeight.w300,
                        fontSize: size.width * 0.035,
                      ),
                    ),
                    SizedBox(
                      height: size.height * 0.006,
                    ),
                    Text(
                      "Good Morning",
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: size.width * 0.050,
                        letterSpacing: 1,
                      ),
                    ),
                    Image.asset('assets/images/1.png'),
                    Center(
                      child: Text(
                        "21°C",
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: size.width * 0.12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Center(
                      child: Text(
                        "thunderstorm".toUpperCase(),
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: size.width * 0.050,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: size.height * 0.008,
                    ),
                    Center(
                      child: Text(
                        "Friday 18 - 09.45 pm",
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: size.height * 0.030,
                    ),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ShortInfo(
                          label: 'Sunrise',
                          data: '5:34 am',
                          image: 'assets/images/11.png',
                        ),
                        ShortInfo(
                          label: 'Sunset',
                          data: '5:34 am',
                          image: 'assets/images/12.png',
                        ),
                      ],
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: size.height * 0.007,
                      ),
                      child: Divider(
                        color: Colors.grey[700],
                      ),
                    ),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ShortInfo(
                          label: 'Temp Max',
                          data: '21°C',
                          image: 'assets/images/13.png',
                        ),
                        ShortInfo(
                          label: 'Temp Min',
                          data: '10°C',
                          image: 'assets/images/14.png',
                        ),
                      ],
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
