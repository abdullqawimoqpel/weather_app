//import 'package:flutter/material.dart';
//import 'package:provider/provider.dart';
//
//import '../provder/weather_proivder.dart';
//
//class SearchPage extends StatefulWidget {
//  const SearchPage({super.key});
//
//  @override
//  State<SearchPage> createState() => _SearchPageState();
//}
//
//class _SearchPageState extends State<SearchPage> {
//  final TextEditingController _cityController = TextEditingController();
//
//  Future<void> _searchCity() async {
//    final weatherProvider = context.read<WeatherProvider>();
//    final isSuccess = await weatherProvider.fetchWeather(_cityController.text);
//
//    if (!mounted) return;
//    if (isSuccess) {
//      Navigator.pop(context);
//      return;
//    }
//
//    final message = weatherProvider.errorMessage;
//    if (message != null && message.isNotEmpty) {
//      _showMessage(message);
//    }
//  }
//
//  void _showMessage(String message) {
//    ScaffoldMessenger.of(context).showSnackBar(
//      SnackBar(content: Text(message)),
//    );
//  }
//
//  @override
//  void dispose() {
//    _cityController.dispose();
//    super.dispose();
//  }
//
//  @override
//  Widget build(BuildContext context) {
//    final isLoading = context.watch<WeatherProvider>().isLoading;
//
//    return Scaffold(
//      appBar: AppBar(title: const Text("Search a City Name")),
//      body: Center(
//        child: Padding(
//          padding: const EdgeInsets.symmetric(horizontal: 16),
//          child: TextField(
//            controller: _cityController,
//            textInputAction: TextInputAction.search,
//            onSubmitted: (_) {
//              if (!isLoading) {
//                _searchCity();
//              }
//            },
//            decoration: InputDecoration(
//              contentPadding:
//                  const EdgeInsets.symmetric(vertical: 32, horizontal: 24),
//              label: const Text("Search"),
//              suffixIcon: IconButton(
//                onPressed: isLoading ? null : _searchCity,
//                icon: isLoading
//                    ? const SizedBox(
//                        width: 20,
//                        height: 20,
//                        child: CircularProgressIndicator(strokeWidth: 2),
//                      )
//                    : const Icon(Icons.search),
//              ),
//              border: const OutlineInputBorder(),
//              hintText: "Enter a city",
//            ),
//          ),
//        ),
//      ),
//    );
//  }
//}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/provder/weather_proivder.dart';

import '../services/weather_service.dart';
//
//class SearchPage extends StatelessWidget {
//  String? cityName;
//
//  Future<void> getWeather(BuildContext context) async {
//    if (cityName == null || cityName!.isEmpty) return;
//
//    try {
//      final service = WeatherService();
//      final weather = await service.getWeather(cityName!);
//
//      Provider.of<WeatherProvider>(context, listen: false)
//          .updateWeather(weather, cityName!);
//
//      Navigator.pop(context);
//    } catch (e) {
//      ScaffoldMessenger.of(context).showSnackBar(
//        SnackBar(content: Text(e.toString())),
//      );
//    }
//  }
//
//  @override
//  Widget build(BuildContext context) {
//    return Scaffold(
//      appBar: AppBar(title: const Text("Search City")),
//      body: Padding(
//        padding: const EdgeInsets.all(16),
//        child: TextField(
//          onChanged: (value) => cityName = value,
//          onSubmitted: (_) => getWeather(context),
//          decoration: InputDecoration(
//            hintText: "Enter city",
//            suffixIcon: IconButton(
//              icon: const Icon(Icons.search),
//              onPressed: () => getWeather(context),
//            ),
//            border: const OutlineInputBorder(),
//          ),
//        ),
//      ),
//    );
//  }
//}



class SearchPage extends StatefulWidget {
  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  String? cityName;
  bool isLoading = false;

  Future<void> searchWeather(BuildContext context) async {
    if (cityName == null || cityName!.isEmpty) return;

    setState(() => isLoading = true);

    try {
      final service = WeatherService();
      final weather = await service.getWeather(cityName!);

      Provider.of<WeatherProvider>(context, listen: false)
          .updateWeather(weather, cityName!);

      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }

    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Search City")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              onChanged: (val) => cityName = val,
              onSubmitted: (_) => searchWeather(context),
              decoration: const InputDecoration(
                hintText: "Enter city",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            isLoading
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: () => searchWeather(context),
                    child: const Text("Search"),
                  )
          ],
        ),
      ),
    );
  }
}
