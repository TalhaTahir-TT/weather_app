import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/weather_model.dart';
import 'api_config.dart';

class WeatherService {
  /// Fetches live weather data from Open-Meteo API using configured project headers.
  static Future<CityWeather> fetchLiveWeather(CityWeather base) async {
    final url = Uri.parse(
      'https://api.open-meteo.com/v1/forecast?'
      'latitude=${base.lat}&longitude=${base.lon}&'
      'current=temperature_2m,relative_humidity_2m,apparent_temperature,weather_code,surface_pressure,wind_speed_10m&'
      'hourly=temperature_2m,weather_code&'
      'daily=weather_code,temperature_2m_max,temperature_2m_min,sunrise,sunset&'
      'timezone=auto',
    );

    try {
      final res = await http.get(url, headers: ApiConfig.headers).timeout(const Duration(seconds: 6));
      if (res.statusCode == 200) {
        final data = json.decode(res.body) as Map<String, dynamic>;
        return _parseData(base, data);
      }
    } catch (_) {
      // Fallback to base mock data on network error
    }
    return base;
  }

  /// Searches for any city globally using geocoding API.
  static Future<CityWeather?> searchCityLive(String query) async {
    final geoUrl = Uri.parse(
      'https://geocoding-api.open-meteo.com/v1/search?name=${Uri.encodeComponent(query)}&count=1&language=en&format=json',
    );
    try {
      final res = await http.get(geoUrl, headers: ApiConfig.headers).timeout(const Duration(seconds: 5));
      if (res.statusCode == 200) {
        final data = json.decode(res.body) as Map<String, dynamic>;
        final results = data['results'] as List?;
        if (results != null && results.isNotEmpty) {
          final item = results.first as Map<String, dynamic>;
          final name = item['name'] as String? ?? query;
          final country = item['country'] as String? ?? 'Pakistan';
          final lat = (item['latitude'] as num).toDouble();
          final lon = (item['longitude'] as num).toDouble();
          final flag = country.toLowerCase() == 'pakistan' ? '🇵🇰' : '🌍';

          final tempBase = CityWeather(
            city: name,
            country: country,
            flag: flag,
            lat: lat,
            lon: lon,
            temp: 25,
            feelsLike: 26,
            high: 28,
            low: 18,
            humidity: 50,
            windKmh: 10,
            visibilityKm: 10,
            pressureHpa: 1013,
            sunrise: '6:00 AM',
            sunset: '6:00 PM',
            condition: WeatherCondition.partlyCloudy,
            forecast: const [],
          );
          return await fetchLiveWeather(tempBase);
        }
      }
    } catch (_) {}
    return null;
  }

  static CityWeather _parseData(CityWeather base, Map<String, dynamic> data) {
    final current = data['current'] as Map<String, dynamic>? ?? {};
    final daily = data['daily'] as Map<String, dynamic>? ?? {};
    final hourly = data['hourly'] as Map<String, dynamic>? ?? {};

    final temp = (current['temperature_2m'] as num?)?.round() ?? base.temp;
    final feelsLike = (current['apparent_temperature'] as num?)?.round() ?? base.feelsLike;
    final humidity = (current['relative_humidity_2m'] as num?)?.round() ?? base.humidity;
    final windKmh = (current['wind_speed_10m'] as num?)?.round() ?? base.windKmh;
    final pressureHpa = (current['surface_pressure'] as num?)?.round() ?? base.pressureHpa;
    final wCode = (current['weather_code'] as num?)?.toInt() ?? 0;

    final condition = _mapCodeToCondition(wCode);

    final maxList = (daily['temperature_2m_max'] as List?)?.cast<num>() ?? [];
    final minList = (daily['temperature_2m_min'] as List?)?.cast<num>() ?? [];
    final codeList = (daily['weather_code'] as List?)?.cast<num>() ?? [];
    final sunriseList = (daily['sunrise'] as List?)?.cast<String>() ?? [];
    final sunsetList = (daily['sunset'] as List?)?.cast<String>() ?? [];
    final timeList = (daily['time'] as List?)?.cast<String>() ?? [];

    final high = maxList.isNotEmpty ? maxList.first.round() : base.high;
    final low = minList.isNotEmpty ? minList.first.round() : base.low;

    String formatTime(String? isoStr, String fallback) {
      if (isoStr == null) return fallback;
      try {
        final dt = DateTime.parse(isoStr).toLocal();
        final hour = dt.hour == 0 ? 12 : (dt.hour > 12 ? dt.hour - 12 : dt.hour);
        final min = dt.minute.toString().padLeft(2, '0');
        final ampm = dt.hour >= 12 ? 'PM' : 'AM';
        return '$hour:$min $ampm';
      } catch (_) {
        return fallback;
      }
    }

    final sunrise = sunriseList.isNotEmpty ? formatTime(sunriseList.first, base.sunrise) : base.sunrise;
    final sunset = sunsetList.isNotEmpty ? formatTime(sunsetList.first, base.sunset) : base.sunset;

    // Parse Hourly Forecast (1-hour gap intervals)
    final hTimes = (hourly['time'] as List?)?.cast<String>() ?? [];
    final hTemps = (hourly['temperature_2m'] as List?)?.cast<num>() ?? [];
    final hCodes = (hourly['weather_code'] as List?)?.cast<num>() ?? [];

    final hourlyList = <HourlyForecast>[];
    final now = DateTime.now();
    for (var i = 0; i < hTimes.length; i++) {
      final dt = DateTime.tryParse(hTimes[i])?.toLocal();
      if (dt != null && dt.isAfter(now.subtract(const Duration(minutes: 30)))) {
        final hour24 = dt.hour;
        final h12 = hour24 == 0 ? 12 : (hour24 > 12 ? hour24 - 12 : hour24);
        final ampm = hour24 >= 12 ? 'PM' : 'AM';
        final timeLabel = '$h12:00 $ampm';
        final hTemp = i < hTemps.length ? hTemps[i].round() : temp;
        final hCond = i < hCodes.length ? _mapCodeToCondition(hCodes[i].toInt()) : condition;

        if (!hourlyList.any((item) => item.time == timeLabel)) {
          hourlyList.add(HourlyForecast(time: timeLabel, condition: hCond, temp: hTemp));
        }
        if (hourlyList.length >= 16) break;
      }
    }

    // Parse Daily Forecast
    final forecast = <DailyForecast>[];
    final count = timeList.length < 5 ? timeList.length : 5;
    for (var i = 0; i < count; i++) {
      final date = DateTime.tryParse(timeList[i]) ?? DateTime.now().add(Duration(days: i));
      final h = i < maxList.length ? maxList[i].round() : high;
      final l = i < minList.length ? minList[i].round() : low;
      final c = i < codeList.length ? _mapCodeToCondition(codeList[i].toInt()) : condition;
      forecast.add(DailyForecast(date: date, condition: c, high: h, low: l));
    }

    return CityWeather(
      city: base.city,
      country: base.country,
      flag: base.flag,
      lat: base.lat,
      lon: base.lon,
      temp: temp,
      feelsLike: feelsLike,
      high: high,
      low: low,
      humidity: humidity,
      windKmh: windKmh,
      visibilityKm: base.visibilityKm,
      pressureHpa: pressureHpa,
      sunrise: sunrise,
      sunset: sunset,
      condition: condition,
      hourlyForecast: hourlyList,
      forecast: forecast.isEmpty ? base.forecast : forecast,
    );
  }

  static WeatherCondition _mapCodeToCondition(int code) {
    if (code == 0) return WeatherCondition.sunny;
    if (code >= 1 && code <= 3) return WeatherCondition.partlyCloudy;
    if (code >= 45 && code <= 48) return WeatherCondition.cloudy;
    if (code >= 51 && code <= 67) return WeatherCondition.rainy;
    if (code >= 80 && code <= 82) return WeatherCondition.rainy;
    if (code >= 95) return WeatherCondition.stormy;
    return WeatherCondition.partlyCloudy;
  }
}
