//import 'package:flutter/cupertino.dart';
//import 'package:weather_app/services/weather_service.dart';
//
//import '../model/weather_model.dart';
//
//class WeatherProvider extends ChangeNotifier {
//  WeatherModel? _weatherData;
//  bool _isLoading = false;
//  String? _errorMessage;
//
//  String? cityName;
//  set weatherData(WeatherModel? weather) {
//    _weatherData = weather;
//    notifyListeners();
//  }
//
//  WeatherModel? get weatherData => _weatherData;
//  bool get isLoading => _isLoading;
//  String? get errorMessage => _errorMessage;
//
//  Future<bool> fetchWeather(String cityName) async {
//    final normalizedCityName = cityName.trim();
//    if (normalizedCityName.isEmpty) {
//      _errorMessage = "Please enter a city name.";
//      notifyListeners();
//      return false;
//    }
//
//    _isLoading = true;
//    _errorMessage = null;
//    notifyListeners();
//
//    try {
//      final weather =
//          await WeatherService().getWeather(cityName: normalizedCityName);
//      _weatherData = weather;
//      this.cityName = normalizedCityName;
//      return true;
//    } catch (e) {
//      final error = e.toString().toLowerCase();
//      if (error.contains("no matching location found")) {
//        _errorMessage =
//            'The city "$normalizedCityName" was not found. Please enter the correct city name.';
//      } else {
//        _errorMessage = "Couldn't fetch weather data. Please try again.";
//      }
//      return false;
//    } finally {
//      _isLoading = false;
//      notifyListeners();
//    }
//  }
//}

import 'package:flutter/material.dart';
import 'package:weather_app/model/weather_model.dart';
//import 'package:weather_app/models/weather_model.dart';

//class WeatherProvider extends ChangeNotifier {
//  WeatherModel? _weatherData;
//  String? _cityName;
//
//  WeatherModel? get weatherData => _weatherData;
//  String? get cityName => _cityName;
//
//  void updateWeather(WeatherModel weather, String city) {
//    _weatherData = weather;
//    _cityName = city;
//    notifyListeners();
//  }
//}



class WeatherProvider extends ChangeNotifier {
  WeatherModel? _weatherData;
  String? _cityName;

  WeatherModel? get weatherData => _weatherData;
  String? get cityName => _cityName;

  bool get hasData => _weatherData != null;

  void updateWeather(WeatherModel weather, String city) {
    _weatherData = weather;
    _cityName = city;
    notifyListeners();
  }

  void clearWeather() {
    _weatherData = null;
    _cityName = null;
    notifyListeners();
  }
}
