import '../models/weather_model.dart';

abstract class WeatherDataSource {
  Future<WeatherModel> getCurrentWeather(String city);
  Future<List<WeatherModel>> getWeekForecast(String city);
}
