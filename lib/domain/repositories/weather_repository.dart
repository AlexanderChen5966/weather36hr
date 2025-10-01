import 'package:dio/dio.dart';

import 'package:weather36hr/core/errors/errors.dart';
import 'package:weather36hr/core/utils/location_normalizer.dart';
import 'package:weather36hr/data/dto/forecast_response.dart';
import 'package:weather36hr/data/services/weather_api_service.dart';
import 'package:weather36hr/domain/models/weather_forecast.dart';
import 'package:weather36hr/domain/models/weather_period.dart';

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

class WeatherRepositoryImpl implements WeatherRepository {
  WeatherRepositoryImpl({
    required WeatherApiService apiService,
    required this.apiKey,
  }) : _apiService = apiService;

  final WeatherApiService _apiService;
  final String apiKey;

  @override
  Future<WeatherForecast> getForecast({
    required String locationName,
  }) async {
    final normalized = normalizeLocationInput(locationName);
    if (normalized == null) {
      throw const InvalidInputError(message: '請輸入有效的城市或縣市名稱');
    }

    try {
      final primary = await _fetchAndMap(
        query: normalized.canonical,
        original: normalized.trimmed,
        aliasApplied: normalized.aliasApplied,
      );

      if (primary != null) {
        return primary;
      }

      if (normalized.aliasApplied) {
        final fallback = await _fetchAndMap(
          query: normalized.trimmed,
          original: normalized.trimmed,
          aliasApplied: false,
        );
        if (fallback != null) {
          return fallback;
        }
      }

      throw const NotFoundError(message: '查無對應的預報資料。');
    } on WeatherError {
      rethrow;
    } on DioException catch (error) {
      throw _mapDioError(error);
    } catch (error) {
      throw UnknownError(message: error.toString());
    }
  }

  Future<WeatherForecast?> _fetchAndMap({
    required String query,
    required String original,
    required bool aliasApplied,
  }) async {
    final dto = await _apiService.fetchForecast(
      locationName: query,
      authorization: apiKey,
    );

    if (dto.success.toLowerCase() != 'true') {
      // Treat responses with success != true as empty results when no payload.
      if (dto.records == null) {
        return null;
      }
    }

    final records = dto.records;
    if (records == null || records.locations.isEmpty) {
      return null;
    }

    final location = records.locations.first;
    final periods = _mapPeriods(location);
    if (periods.isEmpty) {
      return null;
    }

    return WeatherForecast(
      locationName:
          location.locationName.isNotEmpty ? location.locationName : query,
      locationCode: location.geocode,
      latitude: double.tryParse(location.latitude ?? ''),
      longitude: double.tryParse(location.longitude ?? ''),
      description: records.datasetDescription,
      periods: periods,
      originalQuery: original,
      aliasApplied: aliasApplied,
    );
  }

  List<WeatherPeriod> _mapPeriods(ForecastLocationDto location) {
    if (location.weatherElements.isEmpty) {
      return const [];
    }

    final elementByName = {
      for (final element in location.weatherElements)
        element.elementName: element,
    };

    final timeline = elementByName['Wx'] ?? location.weatherElements.first;

    final popMap = _timeRangeMap(elementByName['PoP']);
    final minMap = _timeRangeMap(elementByName['MinT']);
    final maxMap = _timeRangeMap(elementByName['MaxT']);
    final ciMap = _timeRangeMap(elementByName['CI']);

    final List<WeatherPeriod> periods = [];

    for (final range in timeline.timeRanges) {
      final start = _parseDateTime(range.startTime);
      final end = _parseDateTime(range.endTime);
      if (start == null || end == null) {
        continue;
      }

      final pop = _parseIntParameter(popMap[range.startTime]?.parameter);
      final minT = _parseIntParameter(minMap[range.startTime]?.parameter);
      final maxT = _parseIntParameter(maxMap[range.startTime]?.parameter);
      final comfort = ciMap[range.startTime]?.parameter.parameterName;

      periods.add(
        WeatherPeriod(
          startTime: start,
          endTime: end,
          summary: range.parameter.parameterName,
          precipitationProbability: pop,
          minTemperatureCelsius: minT,
          maxTemperatureCelsius: maxT,
          comfortLevel: comfort?.isEmpty == true ? null : comfort,
        ),
      );
    }

    return periods;
  }

  Map<String, ForecastTimeRangeDto> _timeRangeMap(
    ForecastWeatherElementDto? element,
  ) {
    if (element == null) {
      return const {};
    }
    return {
      for (final range in element.timeRanges) range.startTime: range,
    };
  }

  int? _parseIntParameter(ForecastParameterDto? parameter) {
    if (parameter == null) {
      return null;
    }
    final candidates = [
      parameter.parameterValue,
      parameter.parameterName,
    ];
    for (final candidate in candidates) {
      if (candidate == null || candidate.isEmpty) {
        continue;
      }
      final parsed = int.tryParse(candidate);
      if (parsed != null) {
        return parsed;
      }
    }
    return null;
  }

  DateTime? _parseDateTime(String value) {
    if (value.isEmpty) {
      return null;
    }
    final normalized = value.replaceAll(' ', 'T');
    try {
      return DateTime.parse(normalized);
    } catch (_) {
      return null;
    }
  }

  WeatherError _mapDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.connectionError:
        return NetworkError(message: error.message);
      case DioExceptionType.badResponse:
        if (error.response?.statusCode == 404) {
          return const NotFoundError(message: '查無對應的預報資料。');
        }
        return ParseError(message: error.message);
      case DioExceptionType.badCertificate:
      case DioExceptionType.cancel:
      case DioExceptionType.unknown:
        return NetworkError(message: error.message);
    }
  }
}
