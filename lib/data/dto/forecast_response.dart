/// 此處定義中央氣象局今明 36 小時預報的回傳結構。
///
/// 這些類別僅描述欄位，原本預計後續才加入 JSON 解析邏輯。
class ForecastResponseDto {
  const ForecastResponseDto({
    required this.success,
    this.result,
    this.records,
  });

  /// API 成功時會回傳字串 `"true"`。
  final String success;

  /// 若存在會描述資料集的中繼資訊。
  final ForecastResultDto? result;

  /// 真正的預報內容，依地點聚合。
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

  /// 資料集識別碼（例如 `F-C0032-001`）。
  final String resourceId;

  /// 包含欄位的描述清單。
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

  /// API 中對應的欄位識別碼。
  final String id;

  /// API 所標示的資料型別（如 `String`、`Array`）。
  final String type;

  /// 額外說明或備註，可能為空。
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

  /// 資料集描述文字（例如「今明 36 小時天氣預報」）。
  final String datasetDescription;

  /// 各地點的預報清單。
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

  /// API 回傳的縣市名稱。
  final String locationName;

  /// 政府資料中的地理代碼。
  final String? geocode;

  /// 緯度，API 以字串提供。
  final String? latitude;

  /// 經度，API 以字串提供。
  final String? longitude;

  /// 天氣元素集合（Wx、PoP、MinT、MaxT、CI…）。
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

  /// 元素名稱（如 `Wx`、`PoP`、`MinT` 等）。
  final String elementName;

  /// 元素的補充說明，可能為空。
  final String? description;

  /// 依時間區段拆分的觀測或預報資料。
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

  /// 預報區間的開始時間（ISO8601 字串）。
  final String startTime;

  /// 預報區間的結束時間（ISO8601 字串）。
  final String endTime;

  /// 對應的參數值，描述該時段的實際內容。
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

  /// 主要顯示值（例如「多雲時晴」或 `30`）。
  final String parameterName;

  /// 某些元素附帶的數值或分類值。
  final String? parameterValue;

  /// 單位（如 `%`、`℃`），質性資料可能缺省。
  final String? parameterUnit;

  factory ForecastParameterDto.fromJson(Map<String, dynamic> json) {
    return ForecastParameterDto(
      parameterName: json['parameterName']?.toString() ?? '',
      parameterValue: json['parameterValue']?.toString(),
      parameterUnit: json['parameterUnit']?.toString(),
    );
  }
}
