/// 天氣畫面的四種 UI 狀態定義。
sealed class WeatherViewState {
  const WeatherViewState();
}

/// 初始或重置後的靜止狀態。
class WeatherIdleState extends WeatherViewState {
  const WeatherIdleState();
}

/// 正在載入或重新整理資料。
class WeatherLoadingState extends WeatherViewState {
  const WeatherLoadingState();
}

/// 成功取得預報，準備顯示內容。
class WeatherLoadedState extends WeatherViewState {
  const WeatherLoadedState(this.model);

  /// 提供給 UI 顯示的資料模型。
  final WeatherViewModelData model;
}

/// 代表 UI 所顯示的錯誤類型。
class WeatherErrorState extends WeatherViewState {
  const WeatherErrorState(this.type);

  /// 與 Domain 錯誤對應的分類。
  final WeatherViewErrorType type;
}

/// Widget 所使用的正規化資料容器。
class WeatherViewModelData {
  const WeatherViewModelData({
    this.locationDisplayName,
    this.periodSummaries = const [],
    this.periodDetails = const [],
    this.datasetDescription,
    this.originalQuery,
    this.aliasApplied = false,
  });

  /// 正規化後的地名。
  final String? locationDisplayName;

  /// 各預報區間的文字摘要。
  final List<String> periodSummaries;

  /// 每個時段的詳細資料，供 UI 呈現。
  final List<WeatherPeriodDetailViewModel> periodDetails;

  /// API 提供的資料描述（可為空）。
  final String? datasetDescription;

  /// 發送請求時的整理後輸入。
  final String? originalQuery;

  /// 是否有套用台／臺別名。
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

/// 對應到 Domain 錯誤的 UI 分類。
enum WeatherViewErrorType {
  invalidInput,
  network,
  parse,
  notFound,
  unknown,
}
