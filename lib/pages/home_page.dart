//
//import 'package:flutter/material.dart';
//import 'package:provider/provider.dart';
//import 'package:weather_app/model/weather_model.dart';
//import 'package:weather_app/pages/search_page.dart';
//import 'package:weather_app/utils/weather_utils.dart';
//
//import '../provder/weather_proivder.dart';
//
//class HomePage extends StatefulWidget{
//  @override
//  State<StatefulWidget> createState() =>_HomePageState();
//
//}
//class _HomePageState extends State<HomePage>{
//   WeatherModel? weatherData;
//  @override
//  Widget build(BuildContext context) {
//    final weatherProvider = Provider.of<WeatherProvider>(context);
//    final weatherData = weatherProvider.weatherData;
//    final color = WeatherUtils.getThemeColor(weatherData!.weatherStateName);
//    // TODO: implement build
//    return Scaffold(
//
//      appBar: AppBar(
//        actions: [
//          IconButton(onPressed: (){
//            Navigator.push(context, MaterialPageRoute(builder: (context){
//              return SearchPage();
//            }));
//          }, icon: Icon(Icons.search))
//        ],
//        title: Text("Weather App"),
//      ),
//      body:Provider.of<WeatherProvider>(context).weatherData ==null?
//     const Center(
//        child: Column(
//          mainAxisSize: MainAxisSize.min,
//          children: [
//            Text("there is no weather 😔 start ",
//            style: TextStyle(fontSize: 30),),
//            Text('searching now 🔍',
//            style: TextStyle(fontSize: 30),)
//          ],
//        ),
//      ):Container(
//        decoration: BoxDecoration(
//            gradient: LinearGradient(
//                  colors: [
//                    color,
//                    color[300]!,
//                    color[100]!,
//                  ],
//                  begin: Alignment.topCenter,
//                  end: Alignment.bottomCenter,
//                ),
//            ),
//        child: Column(
//          mainAxisAlignment: MainAxisAlignment.center,
//          children: [
//           const Spacer(),
//            Text(
//                    weatherProvider.cityName!,
//            style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),),
//            Text('updated at : ${weatherData!.date.hour.toString()}:${weatherData!.date.minute.toString()}',
//                style: TextStyle(fontSize: 26,fontWeight: FontWeight.bold)),
//            Spacer(),
//            Row(
//              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//              children: [
//              Image.asset(
//                          WeatherUtils.getImage(weatherData!.weatherStateName)),
//              Text(weatherData!.temp.toInt().toString() ,style: TextStyle(fontSize: 32,fontWeight: FontWeight.bold),),
//              Column(children: [
//                Text('maxTemp :${weatherData!.maxTemp.toInt()}'),
//                Text('minTemp : ${weatherData!.minTemp.toInt()}'),
//              ],),
//
//            ],),
//            Spacer(),
//            Text(weatherData!.weatherStateName,style: TextStyle(fontSize: 32,fontWeight: FontWeight.bold),),
//            Spacer(flex: 3,)
//          ],
//        ),
//      ),
//
//    );
//  }
//}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/animations/clouds.dart';
import 'package:weather_app/animations/rain.dart';
import 'package:weather_app/animations/sun.dart';
import 'package:weather_app/provder/weather_proivder.dart';

import '../utils/weather_utils.dart';
import 'search_page.dart';

//class HomePage extends StatelessWidget {
//  @override
//  Widget build(BuildContext context) {
//    final weatherProvider = Provider.of<WeatherProvider>(context);
//    final weather = weatherProvider.weatherData;
//
//    if (weather == null) {
//      return Scaffold(
//        appBar: AppBar(title: const Text("Weather App")),
//        body: const Center(
//          child: Text(
//            "No weather yet 😔\nStart searching 🔍",
//            textAlign: TextAlign.center,
//            style: TextStyle(fontSize: 28),
//          ),
//        ),
//      );
//    }
//
//    final color = WeatherUtils.getThemeColor(weather.weatherStateName);
//
//    return Scaffold(
//      appBar: AppBar(
//        title: const Text("Weather App"),
//        actions: [
//          IconButton(
//            icon: const Icon(Icons.search),
//            onPressed: () {
//              Navigator.push(
//                context,
//                MaterialPageRoute(builder: (_) => SearchPage()),
//              );
//            },
//          )
//        ],
//      ),
//      body: Container(
//        decoration: BoxDecoration(
//          gradient: LinearGradient(
//            colors: [
//              color,
//              color[300]!,
//              color[100]!,
//            ],
//            begin: Alignment.topCenter,
//            end: Alignment.bottomCenter,
//          ),
//        ),
//        child: Column(
//          mainAxisAlignment: MainAxisAlignment.center,
//          children: [
//            Text(
//              weatherProvider.cityName ?? "",
//              style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
//            ),
//            Text(
//              "Updated: ${weather.date.hour}:${weather.date.minute}",
//              style: const TextStyle(fontSize: 20),
//            ),
//            const SizedBox(height: 20),
//            Image.asset(
//              WeatherUtils.getImage(weather.weatherStateName),
//            ),
//            Text(
//              "${weather.temp.toInt()}°",
//              style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
//            ),
//            Text(
//              weather.weatherStateName,
//              style: const TextStyle(fontSize: 24),
//            ),
//            Text(
//              "Max: ${weather.maxTemp.toInt()}  Min: ${weather.minTemp.toInt()}",
//            ),
//          ],
//        ),
//      ),
//    );
//  }
//}

//
//class HomePage extends StatelessWidget {
//  @override
//  Widget build(BuildContext context) {
//    final provider = Provider.of<WeatherProvider>(context);
//    final weather = provider.weatherData;
//
//    return Scaffold(
//      appBar: AppBar(
//        title: const Text("Weather App"),
//        actions: [
//          IconButton(
//            icon: const Icon(Icons.search),
//            onPressed: () {
//              Navigator.push(
//                context,
//                MaterialPageRoute(builder: (_) => SearchPage()),
//              );
//            },
//          )
//        ],
//      ),
//      body: weather == null
//          ? const Center(
//              child: Text(
//                "No Weather Data 😔\nSearch for a city 🔍",
//                textAlign: TextAlign.center,
//                style: TextStyle(fontSize: 24),
//              ),
//            )
//          : _buildWeatherUI(context, weather),
//    );
//  }
//
//  Widget _buildWeatherUI(BuildContext context, weather) {
//    final color = WeatherUtils.getThemeColor(weather.weatherStateName);
//
//    return Container(
//      decoration: BoxDecoration(
//        gradient: LinearGradient(
//          colors: [
//            color,
//            color[300]!,
//            color[100]!,
//          ],
//          begin: Alignment.topCenter,
//          end: Alignment.bottomCenter,
//        ),
//      ),
//      child: Center(
//        child: Column(
//          mainAxisAlignment: MainAxisAlignment.center,
//          children: [
//            Text(
//              weather.weatherStateName,
//              style: const TextStyle(fontSize: 28),
//            ),
//            const SizedBox(height: 10),
//            Text(
//              "${weather.temp.toInt()}°",
//              style: const TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
//            ),
//            const SizedBox(height: 10),
//            Text(
//              "Max: ${weather.maxTemp.toInt()}  Min: ${weather.minTemp.toInt()}",
//            ),
//            const SizedBox(height: 20),
//            Text(
//              Provider.of<WeatherProvider>(context).cityName ?? "",
//              style: const TextStyle(fontSize: 22),
//            ),
//          ],
//        ),
//      ),
//    );
//  }
//}






class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<WeatherProvider>(context);
    final weather = provider.weatherData;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Weather App"),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => SearchPage()),
              );
            },
          )
        ],
      ),
      body: weather == null
          ? const Center(child: Text("No weather yet 😔\nStart searching 🔍"))
          : Stack(
              children: [
                const MovingClouds(),

                if (weather.weatherStateName
                    .toLowerCase()
                    .contains("rain"))
                  const RainEffect(),

                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        WeatherUtils.getThemeColor(
                            weather.weatherStateName),
                        WeatherUtils.getThemeColor(
                            weather.weatherStateName)[300]!,
                      ],
                    ),
                  ),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                       
                        weather.weatherStateName
                                .toLowerCase()
                                .contains("sun")
                            ? const SunPulse()
                            : Image.asset(
                                WeatherUtils.getImage(
                                    weather.weatherStateName),
                                height: 120,
                              ),
                        const SizedBox(height: 20),
                         Text(
                          provider.cityName ?? "",
                          style: const TextStyle(
                              fontSize: 30, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          "${weather.temp.toInt()}°",
                          style: const TextStyle(
                              fontSize: 60,
                              fontWeight: FontWeight.bold),
                        ),
                        //Text(
                        //  "Max: ${weather.maxTemp.toInt()}  Min: ${weather.minTemp.toInt()}",
                        //),

                        Text(weather.weatherStateName),
                        
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}

//
//
//class HomePage extends StatefulWidget {
//  @override
//  State<HomePage> createState() => _HomePageState();
//}
//
//class _HomePageState extends State<HomePage>
//    with SingleTickerProviderStateMixin {
//  late AnimationController _controller;
//  late Animation<double> _fade;
//
//  @override
//  void initState() {
//    super.initState();
//
//    _controller =
//        AnimationController(vsync: this, duration: const Duration(seconds: 1));
//
//    _fade = Tween<double>(begin: 0, end: 1).animate(_controller);
//
//    _controller.forward();
//  }
//
//  @override
//  void didChangeDependencies() {
//    super.didChangeDependencies();
//    _controller.forward(from: 0);
//  }
//
//  @override
//  void dispose() {
//    _controller.dispose();
//    super.dispose();
//  }
//
//  @override
//  Widget build(BuildContext context) {
//    final provider = Provider.of<WeatherProvider>(context);
//    final weather = provider.weatherData;
//
//    return Scaffold(
//      appBar: AppBar(
//        title: const Text("Weather App"),
//        actions: [
//          IconButton(
//            icon: const Icon(Icons.search),
//            onPressed: () {
//              Navigator.push(
//                context,
//                MaterialPageRoute(builder: (_) => SearchPage()),
//              );
//            },
//          )
//        ],
//      ),
//      body: weather == null
//          ? const Center(
//              child: Text(
//                "Search for weather 🔍",
//                style: TextStyle(fontSize: 24),
//              ),
//            )
//          : AnimatedBuilder(
//              animation: _fade,
//              builder: (context, child) {
//                final color =
//                    WeatherUtils.getThemeColor(weather.weatherStateName);
//
//                return Opacity(
//                  opacity: _fade.value,
//                  child: Container(
//                    decoration: BoxDecoration(
//                      gradient: LinearGradient(
//                        colors: [
//                          color,
//                          color[300]!,
//                          color[100]!,
//                        ],
//                        begin: Alignment.topCenter,
//                        end: Alignment.bottomCenter,
//                      ),
//                    ),
//                    child: Center(
//                      child: Column(
//                        mainAxisAlignment: MainAxisAlignment.center,
//                        children: [
//                          // 🌤️ IMAGE ANIMATION
//                          AnimatedScale(
//                            scale: _fade.value,
//                            duration: const Duration(milliseconds: 500),
//                            child: Image.asset(
//                              WeatherUtils.getImage(weather.weatherStateName),
//                              height: 150,
//                            ),
//                          ),
//
//                          const SizedBox(height: 20),
//
//                          Text(
//                            provider.cityName ?? "",
//                            style: const TextStyle(
//                              fontSize: 30,
//                              fontWeight: FontWeight.bold,
//                            ),
//                          ),
//
//                          const SizedBox(height: 10),
//
//                          Text(
//                            weather.weatherStateName,
//                            style: const TextStyle(fontSize: 24),
//                          ),
//
//                          const SizedBox(height: 10),
//
//                          Text(
//                            "${weather.temp.toInt()}°",
//                            style: const TextStyle(
//                              fontSize: 60,
//                              fontWeight: FontWeight.bold,
//                            ),
//                          ),
//
//                          const SizedBox(height: 10),
//
//                          Text(
//                            "Max: ${weather.maxTemp.toInt()}  Min: ${weather.minTemp.toInt()}",
//                          ),
//                        ],
//                      ),
//                    ),
//                  ),
//                );
//              },
//            ),
//    );
//  }
//}
