import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:myapp/model/weather_model.dart';

class WeatherController extends ChangeNotifier {
  final dio = Dio();
  WeatherModel? weatherModel;

  Future<void> fetchWeather() async {
    try {
      final response = await dio.get(
        'https://api.open-meteo.com/v1/forecast?latitude=52.52&longitude=13.41&current=temperature_2m,wind_speed_10m&hourly=temperature_2m,relative_humidity_2m,wind_speed_10m',
      );

      if (response.statusCode == 200) {
        weatherModel = WeatherModel.fromJson(response.data);
        notifyListeners();
      } else {
        debugPrint('Error: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('Error fetching weather: $e');
    }
  }

  String get currentTemperature {
    if (weatherModel != null &&
        weatherModel!.current != null &&
        weatherModel!.current!.temperature2M != null &&
        weatherModel!.currentUnits != null &&
        weatherModel!.currentUnits!.temperature2M != null) {
      return '${weatherModel!.current!.temperature2M}${weatherModel!.currentUnits!.temperature2M}';
    }
    return '';
  }

  String get currentWindSpeed {
    if (weatherModel != null &&
        weatherModel!.current != null &&
        weatherModel!.current!.windSpeed10M != null &&
        weatherModel!.currentUnits != null &&
        weatherModel!.currentUnits!.windSpeed10M != null) {
      return '${weatherModel!.current!.windSpeed10M}${weatherModel!.currentUnits!.windSpeed10M}';
    }
    return '';
  }

  List<double> get hourlyTemperatures {
    if (weatherModel != null &&
        weatherModel!.hourly != null &&
        weatherModel!.hourly!.temperature2M != null) {
      return weatherModel!.hourly!.temperature2M!;
    }
    return [];
  }

  List<int> get hourlyRelativeHumidities {
    if (weatherModel != null &&
        weatherModel!.hourly != null &&
        weatherModel!.hourly!.relativeHumidity2M != null) {
      return weatherModel!.hourly!.relativeHumidity2M!;
    }
    return [];
  }

  List<double> get hourlyWindSpeeds {
    if (weatherModel != null &&
        weatherModel!.hourly != null &&
        weatherModel!.hourly!.windSpeed10M != null) {
      return weatherModel!.hourly!.windSpeed10M!;
    }
    return [];
  }

  List<DateTime> get hourlyTimes {
    if (weatherModel != null &&
        weatherModel!.hourly != null &&
        weatherModel!.hourly!.time != null) {
      return weatherModel!.hourly!.time!
          .map((time) => DateTime.parse(time))
          .toList();
    }
    return [];
  }
}
