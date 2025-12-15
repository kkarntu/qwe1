import '../domain/entities/weather.dart';

class WeatherState {
  final Weather? weather;
  final List<Weather>? forecast;
  final bool isLoading;
  final String? error;

  WeatherState({
    this.weather,
    this.forecast,
    this.isLoading = false,
    this.error,
  });

  WeatherState copyWith({
    Weather? weather,
    List<Weather>? forecast,
    bool? isLoading,
    String? error,
  }) {
    return WeatherState(
      weather: weather ?? this.weather,
      forecast: forecast ?? this.forecast,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}
