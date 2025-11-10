import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:myproject/models/weather_model.dart';
import 'package:myproject/services/weather_service.dart';

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

// class _WeatherPageState extends State<WeatherPage> {

// // apikey
// final _weatherSearvice = WeatherService('a325a8fdfad05f1a4b493d2abf66bc1d');
// Weather? _weather;

// // fetch weather
// _featchWeather() async { 
//   // get the current city
//   String cityName = await _weatherSearvice.getCurrentCity();

// // get weather fot the city
// try{
//   final weather = await _weatherSearvice.getWeather(cityName);
//   setState(() {
//     _weather = weather;
//   });
// }
// //  any errors
// catch (e) {
//   print(e);
// }
// }

// // Weather animation
// String getWeatherCondition(String? mainCondition){
//   if(mainCondition == null)  return 'assets/Weather-sunny.json';  //default to sunny
// switch (mainCondition.toLowerCase()) {
//   // case 'Clear':
//   case 'Sunny':
//     return 'assets/Weather-sunny.json';
//   case 'Storm':
//     return 'assets/Weather-storm.json';
//   case 'Windy':
//     return 'assets/Weather-windy.json';
//   // case 'Rain':
//   case 'Rainy':
//     return 'assets/Weather-rainy.json';
//   case 'Thunder':
//     return 'assets/Weather-thunder.json';  
//   case 'Cloudy':
//     return 'assets/Weather-cloudy.json';
//   case 'Snow':
//     return 'assets/Weather-snow.json';
//   default:
//     return 'assets/Weather-sunny.json';
// }
// }

// // init state
// @override
//   void initState() {
//     super.initState();

//   // fetch weather on start
//   _featchWeather();
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[400],
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             // city name
//             Text(_weather?.cityName ?? "loading city.."),

//             // weather animation
//             Lottie.asset(getWeatherCondition(_weather?.mainCondition)),
        
//           // temperature
//           Text('${_weather?.temp.round()}°C'),
//           // change weather by condition
          
//           Text(_weather?.mainCondition ?? ""),

//           ],
//         ),
//       ),
//     );
//   }
// }


class _WeatherPageState extends State<WeatherPage> {
  final _weatherService =
      WeatherService('a325a8fdfad05f1a4b493d2abf66bc1d'); //  API key
  Weather? _weather;
  final TextEditingController _cityController = TextEditingController();
  bool _isLoading = false;

  // Fetch weather for a given city
  Future<void> _fetchWeather([String? cityName]) async {
    setState(() => _isLoading = true);

    try {
      // If no city given, use current location
      cityName ??= await _weatherService.getCurrentCity();
      final weather = await _weatherService.getWeather(cityName);

      setState(() {
        _weather = weather;
      });
    } catch (e) {
      print("Error fetching weather: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Couldn't fetch weather. Try again.")),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  // Weather animation selector
  String getWeatherAnimation(String? mainCondition) {
    if (mainCondition == null) return 'assets/Weather-sunny.json';
    switch (mainCondition.toLowerCase()) {
      case 'sunny':
      case 'clear':
        return 'assets/Weather-sunny.json';
      case 'storm':
      case 'thunderstorm':
        return 'assets/Weather-storm.json';
      case 'windy':
        return 'assets/Weather-windy.json';
      case 'rain':
      case 'rainy':
      case 'drizzle':
        return 'assets/Weather-rainy.json';
      case 'clouds':
      case 'cloudy':
        return 'assets/Weather-cloudy.json';
      case 'snow':
        return 'assets/Weather-snow.json';
      default:
        return 'assets/Weather-sunny.json';
    }
  }

  @override
  void initState() {
    super.initState();
    _fetchWeather(); // load current location weather on start
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(
        title: const Text("Weather App"),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            //  Search box
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _cityController,
                    decoration: InputDecoration(
                      hintText: "Enter city name",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () {
                    FocusScope.of(context).unfocus(); // hide keyboard
                    if (_cityController.text.isNotEmpty) {
                      _fetchWeather(_cityController.text.trim());
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Icon(Icons.search),
                ),
              ],
            ),
            const SizedBox(height: 30),

            if (_isLoading)
              const CircularProgressIndicator()
            else if (_weather == null)
              const Text("Fetching weather...",
                  style: TextStyle(fontSize: 18))
            else
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _weather!.cityName,
                    style: const TextStyle(
                        fontSize: 34, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 15),
                  Lottie.asset(
                    getWeatherAnimation(_weather!.mainCondition),
                    width: 200,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '${_weather!.temp.round()}°C',
                    style: const TextStyle(fontSize: 48),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    _weather!.mainCondition,
                    style: const TextStyle(fontSize: 24),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

