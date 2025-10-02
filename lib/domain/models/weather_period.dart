/// 描述單一時間區段的預報資料，整合各種氣象元素。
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

  /// 預報區間的開始時間（ISO8601 格式）。
  final DateTime startTime;

  /// 預報區間的結束時間，與 [startTime] 成對定義時段。
  final DateTime endTime;

  /// 來源於 `Wx` 元素的文字敘述。
  final String summary;

  /// `PoP` 元素提供的降雨機率（0-100）。
  final int? precipitationProbability;

  /// `MinT` 元素提供的最低溫（攝氏）。
  final int? minTemperatureCelsius;

  /// `MaxT` 元素提供的最高溫（攝氏）。
  final int? maxTemperatureCelsius;

  /// `CI` 元素提供的舒適度描述。
  final String? comfortLevel;
}
