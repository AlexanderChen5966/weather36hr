/// Discriminated union of the four UI states rendered by the weather screen.
sealed class WeatherViewState {
  const WeatherViewState();
}

/// Idle before the user requests data or after a reset.
class WeatherIdleState extends WeatherViewState {
  const WeatherIdleState();
}

/// In-progress fetch or refresh.
class WeatherLoadingState extends WeatherViewState {
  const WeatherLoadingState();
}

/// Successfully loaded forecast data ready for presentation.
class WeatherLoadedState extends WeatherViewState {
  const WeatherLoadedState(this.model);

  /// UI-facing payload for the currently selected location.
  final WeatherViewModelData model;
}

/// Captures categorized failures surfaced in the UI.
class WeatherErrorState extends WeatherViewState {
  const WeatherErrorState(this.type);

  /// Error category aligned with domain-level failures.
  final WeatherViewErrorType type;
}

/// Placeholder for the normalized data consumed by widgets.
class WeatherViewModelData {
  const WeatherViewModelData({
    this.locationDisplayName,
    this.periodSummaries = const [],
    this.periodDetails = const [],
    this.datasetDescription,
    this.originalQuery,
    this.aliasApplied = false,
  });

  /// Resolved location name after alias normalization.
  final String? locationDisplayName;

  /// Human-readable summaries for each forecast window.
  final List<String> periodSummaries;

  /// Structured detail per period for UI rendering.
  final List<WeatherPeriodDetailViewModel> periodDetails;

  /// Optional dataset description supplied by the API.
  final String? datasetDescription;

  /// The sanitized input used for fetching data.
  final String? originalQuery;

  /// Whether a 台／臺 alias was applied.
  final bool aliasApplied;
}

class WeatherPeriodDetailViewModel {
  const WeatherPeriodDetailViewModel({
    required this.timeRange,
    required this.weather,
    required this.temperature,
    required this.pop,
    required this.comfort,
  });

  final String timeRange;
  final String weather;
  final String temperature;
  final String pop;
  final String comfort;
}

/// UI error categories that map to domain errors.
enum WeatherViewErrorType {
  invalidInput,
  network,
  parse,
  notFound,
  unknown,
}
