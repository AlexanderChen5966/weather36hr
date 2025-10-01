/// Domain representation of a single forecast timeslot aggregated across
/// weather elements.
class WeatherPeriod {
  const WeatherPeriod({
    required this.startTime,
    required this.endTime,
    required this.summary,
    this.precipitationProbability,
    this.minTemperatureCelsius,
    this.maxTemperatureCelsius,
    this.comfortLevel,
  });

  /// Forecast window start time in local ISO-8601 semantics.
  final DateTime startTime;

  /// Forecast window end time; pairs with [startTime] to define the timeslot.
  final DateTime endTime;

  /// Human-readable weather description derived from the `Wx` element.
  final String summary;

  /// Probability of precipitation (0-100) parsed from the `PoP` element when present.
  final int? precipitationProbability;

  /// Minimum temperature in Celsius from the `MinT` element.
  final int? minTemperatureCelsius;

  /// Maximum temperature in Celsius from the `MaxT` element.
  final int? maxTemperatureCelsius;

  /// Comfort index label sourced from the `CI` element.
  final String? comfortLevel;
}
