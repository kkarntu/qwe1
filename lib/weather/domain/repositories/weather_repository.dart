import '../entities/weather.dart';

abstract class WeatherRepository {
  Future<Weather> getCurrentWeather(String city);
  Future<List<Weather>> getWeekForecast(String city);
}