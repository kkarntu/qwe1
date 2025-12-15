import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'auth/presentation/auth_notifier.dart';
import 'auth/data/datasources/auth_datasource_mock.dart';
import 'auth/data/auth_repository_impl.dart';
import 'auth/domain/usecases/login.dart';
import 'auth/domain/usecases/register.dart';
import 'auth/domain/usecases/logout.dart';
import 'auth/domain/usecases/get_current_user.dart';
import 'auth/domain/usecases/is_logged_in.dart';

import 'weather/presentation/weather_notifier.dart';
import 'weather/presentation/weather_page.dart';
import 'weather/data/datasources/weather_datasource.dart';
import 'weather/data/datasources/weather_datasource_mock.dart';
import 'weather/data/repositories/weather_repository_impl.dart';
import 'weather/domain/usecases/get_current_weather.dart';
import 'weather/domain/usecases/get_week_forecast.dart';

void main() {
  // Auth
  final authDataSource = AuthDataSourceMock();
  final authRepository = AuthRepositoryImpl(authDataSource);

  final authNotifier = AuthNotifier(
    loginUseCase: Login(authRepository),
    registerUseCase: Register(authRepository),
    logoutUseCase: Logout(authRepository),
    getCurrentUserUseCase: GetCurrentUser(authRepository),
    isLoggedInUseCase: IsLoggedIn(authRepository)
  )..checkAuthStatus();

  // Weather
  final weatherDataSource = WeatherDataSourceMock();
  final weatherRepository = WeatherRepositoryImpl(weatherDataSource);

  final weatherNotifier = WeatherNotifier(
    getCurrentWeatherUseCase: GetCurrentWeather(weatherRepository),
    getWeekForecastUseCase: GetWeekForecast(weatherRepository),
  );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => authNotifier),
        ChangeNotifierProvider(create: (_) => weatherNotifier),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: WeatherPage(),
    );
  }
}