import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';

class BMKGService {
  static const String _baseUrl =
      "https://api.bmkg.go.id/publik/prakiraan-cuaca";

  static Future<WeatherModel?> getCurrentWeather(String adm4) async {
    try {
      final response = await http.get(
        Uri.parse("$_baseUrl?adm4=$adm4"),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        /// ambil prakiraan pertama (sekarang)
        final cuaca =
            data['data'][0]['cuaca'][0][0];

        return WeatherModel.fromJson(cuaca);
      }
    } catch (e) {
      print("BMKG ERROR: $e");
    }
    return null;
  }
}
