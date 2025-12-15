import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'weather_notifier.dart';
import '../../auth/presentation/auth_notifier.dart';
import '../../auth/presentation/login_page.dart';

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  final _cityController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final authNotifier = context.watch<AuthNotifier>();
    final weatherNotifier = context.watch<WeatherNotifier>();
    final state = weatherNotifier.state;

    if (!authNotifier.state.isAuthenticated) {
      return const LoginPage();
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather Forecast'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              authNotifier.logout();
            },
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _cityController,
                    decoration: const InputDecoration(labelText: 'City'),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () {
                    weatherNotifier.loadWeather(_cityController.text);
                  },
                ),
              ],
            ),
            const SizedBox(height: 20),
            if (state.isLoading)
              const CircularProgressIndicator()
            else if (state.error != null)
              Text(state.error!, style: const TextStyle(color: Colors.red))
            else if (state.weather != null)
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${state.weather!.city} — ${state.weather!.temperature}°C, ${state.weather!.description}',
                      style: const TextStyle(fontSize: 20),
                    ),
                    const SizedBox(height: 10),
                    const Text('Weekly Forecast:'),
                    const SizedBox(height: 5),
                    Expanded(
                      child: ListView.builder(
                        itemCount: state.forecast?.length ?? 0,
                        itemBuilder: (context, index) {
                          final day = state.forecast![index];
                          return ListTile(
                            title: Text(
                                '${day.date.day}/${day.date.month} — ${day.temperature}°C, ${day.description}'),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
