import '../entities/weather.dart';
import '../repositories/weather_repository.dart';

class GetWeekForecast {
  final WeatherRepository repository;

  GetWeekForecast(this.repository);

  Future<List<Weather>> call(String city) {
    return repository.getWeekForecast(city);
  }
}