
import '../../domain/entities/weather.dart';
import '../../domain/repositories/weather_repository.dart';
import '../datasources/weather_datasource.dart';

class WeatherRepositoryImpl implements WeatherRepository {
  final WeatherDataSource dataSource;

  WeatherRepositoryImpl(this.dataSource);

  @override
  Future<Weather> getCurrentWeather(String city) {
    return dataSource.getCurrentWeather(city);
  }

  @override
  Future<List<Weather>> getWeekForecast(String city) {
    return dataSource.getWeekForecast(city);
  }
}
