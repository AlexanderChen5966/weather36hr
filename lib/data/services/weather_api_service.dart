import 'package:weather36hr/data/dto/forecast_response.dart';

/// Defines the contract for retrieving forecast data from the CWA API.
abstract class WeatherApiService {
  /// Fetch the 36-hour forecast for a given [locationName].
  ///
  /// Implementations will configure Dio requests, attach authentication, and
  /// return a hydrated [ForecastResponseDto] without throwing transport errors
  /// directly. Failures should surface through typed error handling in higher
  /// layers.
  Future<ForecastResponseDto> fetchForecast({
    required String locationName,
  });
}
