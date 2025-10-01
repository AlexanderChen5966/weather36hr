/// Top-level error representations used across data and domain layers.
sealed class WeatherError {
  const WeatherError();
}

/// Input provided by the user or caller is malformed or unsupported.
class InvalidInputError extends WeatherError {
  const InvalidInputError({this.message});

  /// Optional contextual description of what made the input invalid.
  final String? message;
}

/// Network transport issue such as no connectivity or request timeout.
class NetworkError extends WeatherError {
  const NetworkError({this.message});

  /// Optional details for logging or user feedback.
  final String? message;
}

/// Response structure was unexpected or failed to parse.
class ParseError extends WeatherError {
  const ParseError({this.message});

  /// Optional description of the parse failure.
  final String? message;
}

/// Requested forecast data was not found for the given criteria.
class NotFoundError extends WeatherError {
  const NotFoundError({this.message});

  /// Optional reason describing why the forecast was missing.
  final String? message;
}

/// Catch-all error for uncategorized failures.
class UnknownError extends WeatherError {
  const UnknownError({this.message});

  /// Optional message to help with diagnostics.
  final String? message;
}
