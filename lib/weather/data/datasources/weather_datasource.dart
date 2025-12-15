import '../../domain/entities/weather.dart';

abstract class WeatherDataSource {
  Future<Weather> getCurrentWeather(String city);
  Future<List<Weather>> getWeekForecast(String city);
}