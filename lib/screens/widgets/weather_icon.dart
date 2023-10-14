import 'package:flutter/material.dart';

class WeatherIcon extends StatelessWidget {
  final int code;

  const WeatherIcon({
    super.key,
    required this.code,
  });

  @override
  Widget build(BuildContext context) {
    return (code >= 200 && code < 300)
        ? Image.asset('assets/images/1.png')
        : (code >= 300 && code < 400)
            ? Image.asset('assets/images/2.png')
            : (code >= 500 && code < 600)
                ? Image.asset('assets/images/3.png')
                : (code >= 600 && code < 700)
                    ? Image.asset('assets/images/4.png')
                    : (code >= 700 && code < 800)
                        ? Image.asset('assets/images/5.png')
                        : (code == 800)
                            ? Image.asset('assets/images/6.png')
                            : (code > 800 && code <= 804)
                                ? Image.asset('assets/images/7.png')
                                : Image.asset('assets/images/7.png');
  }
}
