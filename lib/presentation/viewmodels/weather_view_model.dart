import '../states/weather_view_state.dart';

/// Contract exposed to UI widgets for orchestrating weather data requests.
abstract class WeatherViewModel {
  /// Latest emitted state for synchronous reads.
  WeatherViewState get currentState;

  /// Stream of state updates for reactive listeners.
  Stream<WeatherViewState> get states;

  /// Load the forecast for the provided [locationAlias].
  Future<void> loadWeather(String locationAlias);

  /// Reset to the idle state and clear any cached forecast.
  Future<void> reset();

  /// Dispose resources such as controllers or subscriptions.
  Future<void> dispose();
}
