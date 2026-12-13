import 'package:flutter/foundation.dart';

enum WeatherCondition { sunny, partlyCloudy, cloudy, rainy, stormy }

extension WeatherConditionX on WeatherCondition {
  String get label {
    switch (this) {
      case WeatherCondition.sunny:
        return 'Sunny';
      case WeatherCondition.partlyCloudy:
        return 'Partly Cloudy';
      case WeatherCondition.cloudy:
        return 'Cloudy';
      case WeatherCondition.rainy:
        return 'Rainy';
      case WeatherCondition.stormy:
        return 'Stormy';
    }
  }
}

@immutable
class HourlyForecast {
  final String time;
  final WeatherCondition condition;
  final int temp;

  const HourlyForecast({
    required this.time,
    required this.condition,
    required this.temp,
  });
}

@immutable
class DailyForecast {
  final DateTime date;
  final WeatherCondition condition;
  final int high;
  final int low;

  const DailyForecast({
    required this.date,
    required this.condition,
    required this.high,
    required this.low,
  });
}

@immutable
class CityWeather {
  final String city;
  final String country;
  final String flag;
  final double lat;
  final double lon;
  final int temp;
  final int feelsLike;
  final int high;
  final int low;
  final int humidity; // %
  final int windKmh;
  final int visibilityKm;
  final int pressureHpa;
  final String sunrise;
  final String sunset;
  final WeatherCondition condition;
  final List<HourlyForecast> hourlyForecast;
  final List<DailyForecast> forecast;

  const CityWeather({
    required this.city,
    required this.country,
    required this.flag,
    required this.lat,
    required this.lon,
    required this.temp,
    required this.feelsLike,
    required this.high,
    required this.low,
    required this.humidity,
    required this.windKmh,
    required this.visibilityKm,
    required this.pressureHpa,
    required this.sunrise,
    required this.sunset,
    required this.condition,
    this.hourlyForecast = const [],
    required this.forecast,
  });

  String get title => '$city, $country';
}
