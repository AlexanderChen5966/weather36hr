/// Placeholder DTOs mapping the CWA 今明36小時 forecast response structure.
///
/// These classes intentionally omit parsing logic; conversion from raw JSON
/// will be implemented in a later task.
class ForecastResponseDto {
  const ForecastResponseDto({
    required this.success,
    this.result,
    this.records,
  });

  /// String flag that reads `"true"` when the API request succeeds.
  final String success;

  /// Metadata describing the dataset when available.
  final ForecastResultDto? result;

  /// Forecast payload containing location-based entries.
  final ForecastRecordsDto? records;
}

class ForecastResultDto {
  const ForecastResultDto({
    required this.resourceId,
    required this.fields,
  });

  /// API resource identifier (e.g. `F-C0032-001`).
  final String resourceId;

  /// Descriptions of the fields included in the dataset.
  final List<ForecastFieldDto> fields;
}

class ForecastFieldDto {
  const ForecastFieldDto({
    required this.id,
    required this.type,
    this.info,
  });

  /// Field identifier supplied by the API metadata.
  final String id;

  /// Data type descriptor supplied by the API (e.g. `String`, `Array`).
  final String type;

  /// Additional field information or description when provided.
  final String? info;
}

class ForecastRecordsDto {
  const ForecastRecordsDto({
    required this.datasetDescription,
    required this.locations,
  });

  /// Human-readable dataset description (e.g. 今明 36 小時天氣預報).
  final String datasetDescription;

  /// Forecast entries per location.
  final List<ForecastLocationDto> locations;
}

class ForecastLocationDto {
  const ForecastLocationDto({
    required this.locationName,
    this.geocode,
    this.latitude,
    this.longitude,
    required this.weatherElements,
  });

  /// City or county name returned by the API.
  final String locationName;

  /// Government-provided geocode identifier when present.
  final String? geocode;

  /// Latitude of the location; string-based per the API contract.
  final String? latitude;

  /// Longitude of the location; string-based per the API contract.
  final String? longitude;

  /// Collection of weather elements (Wx, PoP, MinT, MaxT, CI, etc.).
  final List<ForecastWeatherElementDto> weatherElements;
}

class ForecastWeatherElementDto {
  const ForecastWeatherElementDto({
    required this.elementName,
    this.description,
    required this.timeRanges,
  });

  /// Element identifier (e.g. `Wx`, `PoP`, `MinT`, `MaxT`, `CI`).
  final String elementName;

  /// Optional textual description of the element.
  final String? description;

  /// Time-segmented readings for this element.
  final List<ForecastTimeRangeDto> timeRanges;
}

class ForecastTimeRangeDto {
  const ForecastTimeRangeDto({
    required this.startTime,
    required this.endTime,
    required this.parameter,
  });

  /// Forecast window start time in ISO-8601 string format.
  final String startTime;

  /// Forecast window end time in ISO-8601 string format.
  final String endTime;

  /// Raw parameter payload describing the value for this window.
  final ForecastParameterDto parameter;
}

class ForecastParameterDto {
  const ForecastParameterDto({
    required this.parameterName,
    this.parameterValue,
    this.parameterUnit,
  });

  /// Primary textual representation (e.g. `多雲時晴` or `30`).
  final String parameterName;

  /// Optional numeric/category value provided for some elements.
  final String? parameterValue;

  /// Optional unit (e.g. `%`, `℃`); often omitted for qualitative data.
  final String? parameterUnit;
}
