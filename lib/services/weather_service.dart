//import 'dart:convert';
//
//import 'package:http/http.dart' as http;
//import 'package:weather_app/model/weather_model.dart';
//
//class WeatherService {
//  String baseUrl = 'http://api.weatherapi.com/v1';
//  String apiKey = "47b2461b16ec4d6ca17133020261804";
//
//  Future<WeatherModel> getWeather({required String cityName}) async {
//    Uri uri =
//        Uri.parse("$baseUrl/forecast.json?key=$apiKey&q=$cityName&days=7");
//    http.Response response = await http.get(uri);
//
//    if (response.statusCode != 200) {
//      final data = jsonDecode(response.body);
//      throw Exception(data['error']['message']);
//    }
//
//    Map<String, dynamic> data = jsonDecode(response.body);
//    WeatherModel weatherModel = WeatherModel.fromJson(data);
//    return weatherModel;
//  }
//}
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:weather_app/model/weather_model.dart';

//
//class WeatherService {
//  final String baseUrl = 'https://api.weatherapi.com/v1';
//  final String apiKey = "47b2461b16ec4d6ca17133020261804";
//
//  Future<WeatherModel> getWeather(String cityName) async {
//    final url = Uri.parse(
//      '$baseUrl/forecast.json?key=$apiKey&q=$cityName&days=7',
//    );
//
//    final response = await http.get(url);
//
//    if (response.statusCode != 200) {
//      final data = jsonDecode(response.body);
//      throw Exception(data['error']['message']);
//    }
//
//    final data = jsonDecode(response.body);
//    return WeatherModel.fromJson(data);
//  }
//}




class WeatherService {
  final String baseUrl = "https://api.weatherapi.com/v1";
  final String apiKey = "47b2461b16ec4d6ca17133020261804";

  Future<WeatherModel> getWeather(String city) async {
    final url = Uri.parse(
        "$baseUrl/forecast.json?key=$apiKey&q=$city&days=7");

    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception("Failed to load weather");
    }

    final data = jsonDecode(response.body);
    return WeatherModel.fromJson(data);
  }
}