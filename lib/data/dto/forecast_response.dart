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

  factory ForecastResponseDto.fromJson(Map<String, dynamic> json) {
    return ForecastResponseDto(
      success: json['success']?.toString() ?? '',
      result: json['result'] is Map<String, dynamic>
          ? ForecastResultDto.fromJson(json['result'] as Map<String, dynamic>)
          : null,
      records: json['records'] is Map<String, dynamic>
          ? ForecastRecordsDto.fromJson(json['records'] as Map<String, dynamic>)
          : null,
    );
  }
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

  factory ForecastResultDto.fromJson(Map<String, dynamic> json) {
    final fields = (json['fields'] as List?)
            ?.whereType<Map<String, dynamic>>()
            .map(ForecastFieldDto.fromJson)
            .toList() ??
        const [];
    return ForecastResultDto(
      resourceId: json['resource_id']?.toString() ?? '',
      fields: fields,
    );
  }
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

  factory ForecastFieldDto.fromJson(Map<String, dynamic> json) {
    return ForecastFieldDto(
      id: json['id']?.toString() ?? '',
      type: json['type']?.toString() ?? '',
      info: json['info']?.toString(),
    );
  }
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

  factory ForecastRecordsDto.fromJson(Map<String, dynamic> json) {
    final locations = (json['location'] as List?)
            ?.whereType<Map<String, dynamic>>()
            .map(ForecastLocationDto.fromJson)
            .toList() ??
        const [];
    return ForecastRecordsDto(
      datasetDescription: json['datasetDescription']?.toString() ?? '',
      locations: locations,
    );
  }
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

  factory ForecastLocationDto.fromJson(Map<String, dynamic> json) {
    final elements = (json['weatherElement'] as List?)
            ?.whereType<Map<String, dynamic>>()
            .map(ForecastWeatherElementDto.fromJson)
            .toList() ??
        const [];
    return ForecastLocationDto(
      locationName: json['locationName']?.toString() ?? '',
      geocode: json['geocode']?.toString(),
      latitude: json['lat']?.toString(),
      longitude: json['lon']?.toString(),
      weatherElements: elements,
    );
  }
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

  factory ForecastWeatherElementDto.fromJson(Map<String, dynamic> json) {
    final times = (json['time'] as List?)
            ?.whereType<Map<String, dynamic>>()
            .map(ForecastTimeRangeDto.fromJson)
            .toList() ??
        const [];
    return ForecastWeatherElementDto(
      elementName: json['elementName']?.toString() ?? '',
      description: json['description']?.toString(),
      timeRanges: times,
    );
  }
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

  factory ForecastTimeRangeDto.fromJson(Map<String, dynamic> json) {
    final parameterJson = json['parameter'] as Map<String, dynamic>?;
    return ForecastTimeRangeDto(
      startTime: json['startTime']?.toString() ?? '',
      endTime: json['endTime']?.toString() ?? '',
      parameter: ForecastParameterDto.fromJson(
        parameterJson ?? const <String, dynamic>{},
      ),
    );
  }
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

  factory ForecastParameterDto.fromJson(Map<String, dynamic> json) {
    return ForecastParameterDto(
      parameterName: json['parameterName']?.toString() ?? '',
      parameterValue: json['parameterValue']?.toString(),
      parameterUnit: json['parameterUnit']?.toString(),
    );
  }
}
