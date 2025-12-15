import 'package:flutter/material.dart';
import '../domain/usecases/get_current_weather.dart';
import '../domain/usecases/get_week_forecast.dart';
import 'weather_state.dart';

class WeatherNotifier extends ChangeNotifier {
  final GetCurrentWeather getCurrentWeatherUseCase;
  final GetWeekForecast getWeekForecastUseCase;

  WeatherState _state = WeatherState();
  WeatherState get state => _state;

  WeatherNotifier({
    required this.getCurrentWeatherUseCase,
    required this.getWeekForecastUseCase,
  });

  Future<void> loadWeather(String city) async {
    _state = _state.copyWith(isLoading: true, error: null);
    notifyListeners();

    try {
      final current = await getCurrentWeatherUseCase(city);
      final week = await getWeekForecastUseCase(city);

      _state = _state.copyWith(
        isLoading: false,
        weather: current,
        forecast: week,
      );
    } catch (e) {
      _state = _state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }

    notifyListeners();
  }
}
