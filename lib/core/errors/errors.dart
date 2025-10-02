/// 橫跨 data 與 domain 層使用的錯誤型別。
sealed class WeatherError {
  const WeatherError();
}

/// 使用者或呼叫端提供的輸入無效或不支援。
class InvalidInputError extends WeatherError {
  const InvalidInputError({this.message});

  /// 描述輸入為何無效的補充說明。
  final String? message;
}

/// 網路傳輸問題，例如無連線或逾時。
class NetworkError extends WeatherError {
  const NetworkError({this.message});

  /// 可用於紀錄或提示使用者的補充訊息。
  final String? message;
}

/// 回傳結構異常或解析失敗。
class ParseError extends WeatherError {
  const ParseError({this.message});

  /// 解析失敗的補充說明。
  final String? message;
}

/// 查詢條件下找不到預報資料。
class NotFoundError extends WeatherError {
  const NotFoundError({this.message});

  /// 說明為何查無資料的訊息。
  final String? message;
}

/// 未分類錯誤的總稱。
class UnknownError extends WeatherError {
  const UnknownError({this.message});

  /// 協助診斷的補充訊息。
  final String? message;
}
