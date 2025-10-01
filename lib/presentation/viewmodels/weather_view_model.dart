import 'dart:async';

import 'package:weather36hr/core/errors/errors.dart';
import 'package:weather36hr/domain/models/weather_forecast.dart';
import 'package:weather36hr/domain/models/weather_period.dart';
import 'package:weather36hr/domain/repositories/weather_repository.dart';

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

class WeatherViewModelImpl implements WeatherViewModel {
  WeatherViewModelImpl({
    required WeatherRepository repository,
  }) : _repository = repository {
    _controller.add(_state);
  }

  final WeatherRepository _repository;
  final StreamController<WeatherViewState> _controller =
      StreamController<WeatherViewState>.broadcast();
  WeatherViewState _state = const WeatherIdleState();
  bool _isDisposed = false;

  @override
  WeatherViewState get currentState => _state;

  @override
  Stream<WeatherViewState> get states => _controller.stream;

  @override
  Future<void> loadWeather(String locationAlias) async {
    if (_isDisposed) {
      return;
    }

    final trimmed = locationAlias.trim();
    if (trimmed.isEmpty) {
      _emit(const WeatherErrorState(WeatherViewErrorType.invalidInput));
      return;
    }

    if (_state is WeatherLoadingState) {
      return;
    }

    _emit(const WeatherLoadingState());

    try {
      final forecast = await _repository.getForecast(locationName: trimmed);
      final data = _buildViewData(forecast);
      _emit(WeatherLoadedState(data));
    } on InvalidInputError {
      _emit(const WeatherErrorState(WeatherViewErrorType.invalidInput));
    } on NetworkError {
      _emit(const WeatherErrorState(WeatherViewErrorType.network));
    } on ParseError {
      _emit(const WeatherErrorState(WeatherViewErrorType.parse));
    } on NotFoundError {
      _emit(const WeatherErrorState(WeatherViewErrorType.notFound));
    } on UnknownError {
      _emit(const WeatherErrorState(WeatherViewErrorType.unknown));
    } catch (_) {
      _emit(const WeatherErrorState(WeatherViewErrorType.unknown));
    }
  }

  @override
  Future<void> reset() async {
    if (_isDisposed) {
      return;
    }
    _emit(const WeatherIdleState());
  }

  @override
  Future<void> dispose() async {
    if (_isDisposed) {
      return;
    }
    _isDisposed = true;
    await _controller.close();
  }

  void _emit(WeatherViewState next) {
    if (_isDisposed) {
      return;
    }
    _state = next;
    _controller.add(next);
  }

  WeatherViewModelData _buildViewData(WeatherForecast forecast) {
    return WeatherViewModelData(
      locationDisplayName: forecast.locationName,
      datasetDescription: forecast.description,
      periodSummaries:
          forecast.periods.map(_summarizePeriod).whereType<String>().toList(),
      periodDetails: forecast.periods.map(_toDetail).toList(),
      originalQuery: forecast.originalQuery,
      aliasApplied: forecast.aliasApplied,
    );
  }

  String? _summarizePeriod(WeatherPeriod period) {
    final start = _formatTime(period.startTime);
    final end = _formatTime(period.endTime);
    final precip = period.precipitationProbability != null
        ? '${period.precipitationProbability}%'
        : '--';
    final minT = period.minTemperatureCelsius;
    final maxT = period.maxTemperatureCelsius;
    final temp =
        (minT != null && maxT != null) ? '$minT°C / $maxT°C' : '溫度資料待定';
    final comfort = period.comfortLevel;
    final comfortSegment =
        (comfort != null && comfort.isNotEmpty) ? ' • $comfort' : '';

    return '$start – $end ${period.summary} • $temp • 降雨 $precip$comfortSegment';
  }

  String _formatTime(DateTime time) {
    return '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
  }

  WeatherPeriodDetailViewModel _toDetail(WeatherPeriod period) {
    final timeRange =
        '${_formatTime(period.startTime)}~${_formatTime(period.endTime)}';
    final weather = period.summary;
    final temperature = _formatTemperature(
      period.minTemperatureCelsius,
      period.maxTemperatureCelsius,
    );
    final pop = period.precipitationProbability != null
        ? '${period.precipitationProbability}%'
        : '—';
    final comfort =
        period.comfortLevel?.isNotEmpty == true ? period.comfortLevel! : '—';
    return WeatherPeriodDetailViewModel(
      timeRange: timeRange,
      weather: weather,
      temperature: temperature,
      pop: pop,
      comfort: comfort,
    );
  }

  String _formatTemperature(int? min, int? max) {
    if (min == null && max == null) {
      return '—';
    }
    final minStr = min != null ? '$min°C' : '—';
    final maxStr = max != null ? '$max°C' : '—';
    return '$minStr / $maxStr';
  }
}
