import 'weather_period.dart';

/// 單一地點的今明 36 小時預報彙總。
class WeatherForecast {
  const WeatherForecast({
    required this.locationName,
    this.locationCode,
    this.latitude,
    this.longitude,
    this.description,
    required this.periods,
    required this.originalQuery,
    required this.aliasApplied,
  });

  /// API 回傳的縣市名稱，供畫面顯示。
  final String locationName;

  /// 可選的行政區代碼（`geocode`）。
  final String? locationCode;

  /// 由 DTO 轉換得到的緯度。
  final double? latitude;

  /// 由 DTO 轉換得到的經度。
  final double? longitude;

  /// API 提供的資料集描述（例如「今明 36 小時天氣預報」）。
  final String? description;

  /// 依時間區段排序的天氣資料集合。
  final List<WeatherPeriod> periods;

  /// 使用者經整理後的查詢字串。
  final String originalQuery;

  /// 查詢過程是否套用了台／臺別名。
  final bool aliasApplied;
}
