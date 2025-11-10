// import 'package:myproject/pages/weather_page.dart';

import 'dart:convert';

class Weather {
  final String cityName;
  final double temp;
  final String weatherCondition;

  Weather({
    required this.cityName,
    required this.temp,
    required this.weatherCondition,
  });

  factory Weather.fromJson(Map<String, dynamic> Json) {
    return Weather(
      cityName: Json['name'],
      // temp: Json['main']['temp'].double(),
      temp: (Json['main']['temp'] as num).toDouble(),
      weatherCondition: Json['weather'][0]['main'],
    );
  }

  // get mainCondition => null;
  String get mainCondition => weatherCondition;
}
