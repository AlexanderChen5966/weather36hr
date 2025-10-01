import 'package:weather36hr/core/errors/errors.dart';
import 'package:weather36hr/domain/models/weather_forecast.dart';

/// Repository abstraction for retrieving normalized weather forecasts.
abstract class WeatherRepository {
  /// Load the 36-hour forecast for the given [locationName].
  ///
  /// Implementations should normalize aliases (e.g. 台/臺), coordinate calls to
  /// [WeatherApiService], map DTOs to domain models, and translate failures into
  /// [WeatherError] instances.
  Future<WeatherForecast> getForecast({
    required String locationName,
  });
}
