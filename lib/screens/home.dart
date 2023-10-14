import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../blocs/weather_bloc/weather_bloc_bloc.dart';
import 'widgets/_widgets.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    String greetings() {
      final hour = TimeOfDay.now().hour;
      if (hour <= 12) {
        return 'Morning';
      } else if (hour <= 17) {
        return 'Afternoon';
      }
      return 'Evening';
    }

    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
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
              BlocBuilder<WeatherBlocBloc, WeatherBlocState>(
                builder: (context, state) {
                  if (state is WeatherBlocSuccess) {
                    return SizedBox(
                      width: size.width,
                      height: size.height,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            state.weather.areaName.toString(),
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
                            "Good ${greetings()}",
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: size.width * 0.050,
                              letterSpacing: 1,
                            ),
                          ),
                          WeatherIcon(
                            code: state.weather.weatherConditionCode!,
                          ),
                          Center(
                            child: Text(
                              '${state.weather.temperature!.celsius!.round()}°C',
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontSize: size.width * 0.12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          Center(
                            child: Text(
                              state.weather.weatherMain!.toUpperCase(),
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
                              DateFormat('EEEE dd -')
                                  .add_jm()
                                  .format(state.weather.date!),
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                              ),
                            ),
                          ),
                          SizedBox(
                            height: size.height * 0.030,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              ShortInfo(
                                label: 'Sunrise',
                                data: DateFormat()
                                    .add_jm()
                                    .format(state.weather.sunrise!),
                                image: 'assets/images/11.png',
                              ),
                              ShortInfo(
                                label: 'Sunset',
                                data: DateFormat()
                                    .add_jm()
                                    .format(state.weather.sunset!),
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
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              ShortInfo(
                                label: 'Temp Max',
                                data:
                                    "${state.weather.tempMax!.celsius!.round()}°C",
                                image: 'assets/images/13.png',
                              ),
                              ShortInfo(
                                label: 'Temp Min',
                                data:
                                    "${state.weather.tempMin!.celsius!.round()}°C",
                                image: 'assets/images/14.png',
                              ),
                            ],
                          )
                        ],
                      ),
                    );
                  } else {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
