import 'package:flutter/material.dart';
import '../services/bmkg_service.dart';
import '../models/weather_model.dart';

class WeatherHeader extends StatefulWidget {
  const WeatherHeader({super.key});

  @override
  State<WeatherHeader> createState() => _WeatherHeaderState();
}

class _WeatherHeaderState extends State<WeatherHeader> {
  WeatherModel? weather;

  @override
  void initState() {
    super.initState();
    _loadWeather();
  }

  Future<void> _loadWeather() async {
    final result =
        await BMKGService.getCurrentWeather("32.04.01.1001"); // Bandung
    setState(() {
      weather = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius:
            const BorderRadius.vertical(bottom: Radius.circular(24)),
        image: const DecorationImage(
          image: AssetImage("Image/weather_bg.jpg"),
          fit: BoxFit.cover,
        ),
      ),
      child: weather == null
          ? const Center(
              child: CircularProgressIndicator(color: Colors.white),
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${weather!.tempC}°C",
                  style: const TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Bandung",
                      style: TextStyle(color: Colors.white),
                    ),
                    Text(
                      weather!.weatherDesc.toUpperCase(),
                      style: const TextStyle(color: Colors.white),
                    ),
                  ],
                ),
                const Spacer(),
                const Icon(Icons.wb_sunny, color: Colors.white),
              ],
            ),
    );
  }
}
