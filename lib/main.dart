import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'data/services/weather_api_service.dart';
import 'domain/repositories/weather_repository.dart';
import 'presentation/viewmodels/weather_view_model.dart';
import 'presentation/views/weather_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');

  final apiKey = dotenv.env['CWA_API_KEY'];
  if (apiKey == null || apiKey.isEmpty) {
    throw Exception('CWA_API_KEY is missing from .env');
  }

  final baseUrl = dotenv.env['CWA_API_BASE'];
  final apiService = DioWeatherApiService(baseUrl: baseUrl);
  final repository = WeatherRepositoryImpl(
    apiService: apiService,
    apiKey: apiKey,
  );
  final viewModel = WeatherViewModelImpl(repository: repository);

  runApp(WeatherApp(viewModel: viewModel));
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({
    super.key,
    required this.viewModel,
  });

  final WeatherViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Weather 36Hr',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: WeatherPage(viewModel: viewModel),
    );
  }
}
