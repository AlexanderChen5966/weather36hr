import 'weather_period.dart';

/// Domain aggregate for a location's 36-hour forecast.
class WeatherForecast {
  const WeatherForecast({
    required this.locationName,
    this.locationCode,
    this.latitude,
    this.longitude,
    this.description,
    required this.periods,
  });

  /// Display name of the city or county returned by the API.
  final String locationName;

  /// Optional administrative identifier (`geocode`) supplied by the service.
  final String? locationCode;

  /// Latitude for the location once converted from the DTO payload.
  final double? latitude;

  /// Longitude for the location once converted from the DTO payload.
  final double? longitude;

  /// Dataset description supplied by the API (e.g. 今明 36 小時天氣預報).
  final String? description;

  /// Ordered collection of weather periods matched by their time windows.
  final List<WeatherPeriod> periods;
}
