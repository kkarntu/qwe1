import 'weather_remote_datasource.dart';
import '../models/weather_model.dart';

class WeatherDataSourceMock implements WeatherDataSource {
  @override
  Future<WeatherModel> getCurrentWeather(String city) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return WeatherModel.mockCurrent(city);
  }

  @override
  Future<List<WeatherModel>> getWeekForecast(String city) async {
    await Future.delayed(const Duration(milliseconds: 500));

    final today = DateTime.now();
    return List.generate(7, (index) {
      final date = today.add(Duration(days: index));
      return WeatherModel.mockForecastDay(city, date);
    });
  }
}