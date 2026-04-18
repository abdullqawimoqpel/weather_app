//import 'package:flutter/material.dart';
//import 'package:provider/provider.dart';
//import 'package:weather_app/pages/home_page.dart';
//import 'package:weather_app/provder/weather_proivder.dart';
//
//void main() {
//  runApp(ChangeNotifierProvider(
//      create: (context) {
//        return WeatherProvider();
//      },
//      child: WeatherApp()));
//}
//
//class WeatherApp extends StatelessWidget {
//
//
//  // This widget is the root of your application.
//  @override
//  Widget build(BuildContext context) {
//    return MaterialApp(
//      title: 'Weather App',
//      debugShowCheckedModeBanner: false,
//      theme: ThemeData(
//        primarySwatch: Provider.of<WeatherProvider>(context).weatherData == null ?  Colors.blue : Provider.of<WeatherProvider>(context).weatherData!.getThemeColor()  ,
//      ),
//      home: HomePage(),
//    );
//  }
//}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'pages/home_page.dart';
import 'provder/weather_proivder.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => WeatherProvider(),
      child: const WeatherApp(),
    ),
  );
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Weather App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: HomePage(),
    );
  }
}
