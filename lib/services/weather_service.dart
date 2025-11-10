import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:myproject/models/weather_model.dart';

class WeatherService {

static const BASE_URL = 'https://api.openweathermap.org/data/2.5/weather';

final String apiKey;

WeatherService(this.apiKey);

Future<Weather> getWeather(String cityName) async {
  final response = await http.get(Uri.parse('$BASE_URL?q=$cityName&appid=$apiKey&units=metric'));

  if (response.statusCode == 200) {
    return Weather.fromJson(jsonDecode(response.body));
  } else {
      throw Exception('Failed to load weather');
  }
}

Future<String> getCurrentCity() async{

  // get permision from the user
  LocationPermission permission = await Geolocator.checkPermission();
  if(permission == LocationPermission.denied)
  {
    permission = await Geolocator.requestPermission();
  }

  // fetch current location
  Position position = await Geolocator.getCurrentPosition(
    desiredAccuracy: LocationAccuracy.high
  );

  // convert into list of placement
  List<Placemark> placemarks = await placemarkFromCoordinates(position.latitude, position.longitude);


// extract city names from the placemarks
String? city = placemarks[0].locality;
return city ?? "";
}

}