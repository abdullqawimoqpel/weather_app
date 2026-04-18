//import 'package:flutter/material.dart';
//
//class WeatherUtils {
//  static String getImage(String state) {
//    final s = state.toLowerCase();
//
//    if (s.contains('sunny') || s.contains('clear')) {
//      return 'assets/images/clear.png';
//    } else if (s.contains('snow')) {
//      return 'assets/images/snow.png';
//    } else if (s.contains('rain')) {
//      return 'assets/images/rainy.png';
//    } else if (s.contains('thunder')) {
//      return 'assets/images/thunderstorm.png';
//    } else {
//      return 'assets/images/cloudy.png';
//    }
//  }
//
//  static MaterialColor getThemeColor(String state) {
//    final s = state.toLowerCase();
//
//    if (s.contains('sunny') || s.contains('clear')) {
//      return Colors.orange;
//    } else if (s.contains('snow')) {
//      return Colors.blue;
//    } else if (s.contains('rain')) {
//      return Colors.blue;
//    } else if (s.contains('thunder')) {
//      return Colors.deepPurple;
//    } else {
//      return Colors.blueGrey;
//    }
//  }
//
//  bool isNight(String state) {
//    final s = state.toLowerCase();
//    return s.contains("night") || s.contains("clear");
//  }
//}

import 'package:flutter/material.dart';

class WeatherUtils {
  static String getImage(String state) {
    final s = state.toLowerCase();

    if (s.contains('sunny') || s.contains('clear')) {
      return 'assets/images/clear.png';
    } else if (s.contains('rain')) {
      return 'assets/images/rainy.png';
    } else if (s.contains('snow')) {
      return 'assets/images/snow.png';
    } else if (s.contains('thunder')) {
      return 'assets/images/thunderstorm.png';
    } else {
      return 'assets/images/cloudy.png';
    }
  }

  static MaterialColor getThemeColor(String state) {
    final s = state.toLowerCase();

    if (s.contains('sunny') || s.contains('clear')) {
      return Colors.orange;
    } else if (s.contains('rain')) {
      return Colors.blue;
    } else if (s.contains('snow')) {
      return Colors.lightBlue;
    } else if (s.contains('thunder')) {
      return Colors.deepPurple;
    } else {
      return Colors.blueGrey;
    }
  }
}
