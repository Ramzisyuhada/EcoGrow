class WeatherModel {
  final String time;
  final String weatherDesc;
  final String tempC;
  final String humidity;

  WeatherModel({
    required this.time,
    required this.weatherDesc,
    required this.tempC,
    required this.humidity,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      time: json['local_datetime'] ?? '',
      weatherDesc: json['weather_desc'] ?? '',
      tempC: json['t'] ?? '',
      humidity: json['hu'] ?? '',
    );
  }
}
