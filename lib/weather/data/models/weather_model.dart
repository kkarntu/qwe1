import '../../domain/entities/weather.dart';

class WeatherModel extends Weather {
  WeatherModel({
    required super.city,
    required super.temperature,
    required super.description,
    required super.date,
  });

  factory WeatherModel.mockCurrent(String city) {
    return WeatherModel(
      city: city,
      temperature: 22.5,
      description: 'Sunny',
      date: DateTime.now(),
    );
  }

  factory WeatherModel.mockForecastDay(String city, DateTime date) {
    return WeatherModel(
      city: city,
      temperature: 20 + (date.day % 5), // різниця температур для різних днів
      description: 'Cloudy',
      date: date,
    );
  }
}