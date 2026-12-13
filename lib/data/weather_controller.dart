import 'package:flutter/foundation.dart';

import '../models/weather_model.dart';
import 'mock_data.dart';
import 'weather_service.dart';

/// Holds the currently selected city, unit state (°C/°F), and live weather updates.
class WeatherController extends ChangeNotifier {
  CityWeather _current = MockData.defaultCity;
  CityWeather _pending = MockData.defaultCity;
  bool _isCelsius = true;
  bool _isLoading = false;
  bool _isLive = false;

  WeatherController() {
    // Auto fetch live weather for default city on init
    loadLiveWeather(_current);
  }

  CityWeather get current => _current;
  CityWeather get pending => _pending;
  bool get isCelsius => _isCelsius;
  bool get isLoading => _isLoading;
  bool get isLive => _isLive;

  String get unitLabel => _isCelsius ? '°C' : '°F';

  int displayTemp(int celsius) {
    if (_isCelsius) return celsius;
    return ((celsius * 9 / 5) + 32).round();
  }

  String formatTemp(int celsius) {
    return '${displayTemp(celsius)}$unitLabel';
  }

  void toggleUnit() {
    _isCelsius = !_isCelsius;
    notifyListeners();
  }

  void setPending(CityWeather city) {
    _pending = city;
    notifyListeners();
  }

  Future<void> applyPending() async {
    _current = _pending;
    notifyListeners();
    await loadLiveWeather(_current);
  }

  Future<void> select(CityWeather city) async {
    _current = city;
    _pending = city;
    notifyListeners();
    await loadLiveWeather(city);
  }

  Future<void> refresh() async {
    await loadLiveWeather(_current);
  }

  Future<void> loadLiveWeather(CityWeather city) async {
    _isLoading = true;
    notifyListeners();

    final live = await WeatherService.fetchLiveWeather(city);
    _current = live;
    _isLive = true;
    _isLoading = false;
    notifyListeners();
  }

  /// Searches for matching city locally or via live geocoding API.
  Future<bool> search(String query) async {
    final local = MockData.find(query);
    if (local != null) {
      await select(local);
      return true;
    }

    _isLoading = true;
    notifyListeners();

    final liveMatch = await WeatherService.searchCityLive(query);
    _isLoading = false;

    if (liveMatch != null) {
      _current = liveMatch;
      _pending = liveMatch;
      _isLive = true;
      notifyListeners();
      return true;
    }

    notifyListeners();
    return false;
  }
}
